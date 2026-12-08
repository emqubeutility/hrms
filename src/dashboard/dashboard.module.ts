import { Module } from '@nestjs/common';
import { DashboardController } from './dashboard.controller';
import { DashboardService } from './dashboard.service';
import { AttendanceModule } from '../attendance/attendance.module';
import { AttendanceSetupModule } from '../attendance-setup/attendance-setup.module';

@Module({ imports: [AttendanceModule, AttendanceSetupModule], controllers: [DashboardController], providers: [DashboardService] })
export class DashboardModule {}
