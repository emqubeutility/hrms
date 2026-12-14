import { IsOptional, IsInt, IsString, IsBoolean, IsIn } from 'class-validator';
import { Type, Transform } from 'class-transformer';

export class ListDocumentsQueryDto {
  @Type(() => Number)
  @IsOptional()
  @IsInt()
  profileId?: number;

  @Type(() => Number)
  @IsOptional()
  @IsInt()
  documentTypeId?: number;

  @IsOptional()
  @IsBoolean()
  @Transform(({ value }) => value === 'true' || value === true || value === 1 || value === '1')
  isActive?: boolean;

  @Type(() => Number)
  @IsOptional()
  @IsInt()
  expiringWithinDays?: number;

  /** 'expired': only documents whose expiry date has passed. (Expiring soon uses expiringWithinDays.) */
  @IsOptional()
  @IsIn(['expired'])
  expiry?: 'expired';

  @IsOptional()
  @IsString()
  search?: string;

  @Type(() => Number)
  @IsOptional()
  @IsInt()
  page?: number = 1;

  @Type(() => Number)
  @IsOptional()
  @IsInt()
  pageSize?: number = 25;

  @IsOptional()
  @IsString()
  sortBy?: string = 'createdAt';

  @IsOptional()
  @IsString()
  sortOrder?: 'asc' | 'desc' = 'desc';
}
