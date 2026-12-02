import { Injectable, Logger } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import {
  createWriteStream,
  createReadStream,
  promises as fsPromises,
  existsSync,
} from 'fs';
import { join } from 'path';
import { createHash, randomUUID } from 'crypto';
import { pipeline } from 'stream';
import { promisify } from 'util';
import { Readable } from 'stream';
import { v2 as cloudinary, UploadApiResponse } from 'cloudinary';

const pipelineAsync = promisify(pipeline);

/** Keys for files kept in Cloudinary start with this prefix; local-disk keys are plain UUIDs. */
const CLOUD_PREFIX = 'cld:';

export interface UploadedFileLike {
  buffer: Buffer;
  originalname: string;
  mimetype: string;
  size: number;
}

export interface StoredFileResult {
  storageKey: string;
  originalName: string;
  mimeType: string;
  sizeBytes: number;
  sha256: string;
}

/**
 * Stores uploaded files either on local disk (default) or in Cloudinary.
 * Choose with FILE_STORAGE_DRIVER=local | cloudinary. Cloudinary also needs CLOUDINARY_URL.
 * Existing files keep working whichever driver is set: the storage key says where a file lives.
 * Cloudinary files are uploaded as "authenticated" raw files, so they are not public URLs;
 * the app downloads them server side and streams them to the user.
 */
@Injectable()
export class FileStorageService {
  private readonly logger = new Logger(FileStorageService.name);
  private readonly basePath: string;
  private readonly driver: 'local' | 'cloudinary';

  constructor(config: ConfigService) {
    this.basePath = config.get<string>('app.storage.documentsPath') ?? './private-storage/documents';
    this.driver = config.get<string>('app.storage.driver') === 'cloudinary' ? 'cloudinary' : 'local';
    if (this.driver === 'local' && !existsSync(this.basePath)) {
      fsPromises.mkdir(this.basePath, { recursive: true }).catch(() => {
        // Ignore; runtime will fail clearly on write.
      });
    }
    if (this.driver === 'cloudinary') {
      this.logger.log('File storage: Cloudinary');
    }
  }

  private filePath(storageKey: string): string {
    return join(this.basePath, storageKey);
  }

  private isCloud(storageKey: string): boolean {
    return storageKey.startsWith(CLOUD_PREFIX);
  }

  async saveFile(file: UploadedFileLike): Promise<StoredFileResult> {
    const originalName = file.originalname;
    const mimeType = file.mimetype || 'application/octet-stream';
    const sha256 = createHash('sha256').update(file.buffer).digest('hex');

    if (this.driver === 'cloudinary') {
      const publicId = `hrms/${randomUUID()}`;
      await this.uploadToCloudinary(file.buffer, publicId, originalName);
      return { storageKey: `${CLOUD_PREFIX}${publicId}`, originalName, mimeType, sizeBytes: file.size, sha256 };
    }

    const storageKey = randomUUID();
    await fsPromises.writeFile(this.filePath(storageKey), file.buffer);
    return { storageKey, originalName, mimeType, sizeBytes: file.size, sha256 };
  }

  async saveStream(stream: Readable, originalName: string, mimeType: string): Promise<StoredFileResult> {
    const hash = createHash('sha256');
    const chunks: Buffer[] = [];
    stream.on('data', (chunk: Buffer) => {
      hash.update(chunk);
      chunks.push(chunk);
    });

    if (this.driver === 'cloudinary') {
      await new Promise<void>((resolve, reject) => {
        stream.on('end', () => resolve());
        stream.on('error', reject);
      });
      const buffer = Buffer.concat(chunks);
      const publicId = `hrms/${randomUUID()}`;
      await this.uploadToCloudinary(buffer, publicId, originalName);
      return {
        storageKey: `${CLOUD_PREFIX}${publicId}`,
        originalName,
        mimeType: mimeType || 'application/octet-stream',
        sizeBytes: buffer.length,
        sha256: hash.digest('hex'),
      };
    }

    const storageKey = randomUUID();
    const targetPath = this.filePath(storageKey);
    await fsPromises.mkdir(this.basePath, { recursive: true });
    await pipelineAsync(stream, createWriteStream(targetPath));
    const stats = await fsPromises.stat(targetPath);

    return {
      storageKey,
      originalName,
      mimeType: mimeType || 'application/octet-stream',
      sizeBytes: stats.size,
      sha256: hash.digest('hex'),
    };
  }

  /** Returns a readable stream of the file. Async because Cloudinary files are downloaded first. */
  async readFile(storageKey: string): Promise<Readable> {
    if (this.isCloud(storageKey)) {
      const url = this.signedDownloadUrl(storageKey.slice(CLOUD_PREFIX.length));
      const response = await fetch(url);
      if (!response.ok || !response.body) {
        throw new Error('File not found');
      }
      return Readable.fromWeb(response.body as any);
    }

    const path = this.filePath(storageKey);
    if (!existsSync(path)) {
      throw new Error('File not found');
    }
    return createReadStream(path);
  }

  async deleteFile(storageKey: string): Promise<void> {
    if (this.isCloud(storageKey)) {
      await cloudinary.uploader.destroy(storageKey.slice(CLOUD_PREFIX.length), { resource_type: 'raw', type: 'authenticated', invalidate: true });
      return;
    }
    const path = this.filePath(storageKey);
    if (existsSync(path)) {
      await fsPromises.unlink(path);
    }
  }

  async fileExists(storageKey: string): Promise<boolean> {
    if (this.isCloud(storageKey)) {
      try {
        await cloudinary.api.resource(storageKey.slice(CLOUD_PREFIX.length), { resource_type: 'raw', type: 'authenticated' });
        return true;
      } catch {
        return false;
      }
    }
    return existsSync(this.filePath(storageKey));
  }

  private uploadToCloudinary(buffer: Buffer, publicId: string, originalName: string): Promise<UploadApiResponse> {
    return new Promise((resolve, reject) => {
      const upload = cloudinary.uploader.upload_stream(
        {
          public_id: publicId,
          resource_type: 'raw',
          type: 'authenticated',
          // Keep the original name for the file's own metadata; the public id stays random.
          context: { originalName: originalName.slice(0, 200) },
        },
        (error, result) => {
          if (error || !result) return reject(error ?? new Error('Cloudinary upload failed'));
          resolve(result);
        },
      );
      Readable.from(buffer).pipe(upload);
    });
  }

  private signedDownloadUrl(publicId: string): string {
    return cloudinary.utils.private_download_url(publicId, '', {
      resource_type: 'raw',
      type: 'authenticated',
      expires_at: Math.floor(Date.now() / 1000) + 300,
    });
  }
}
