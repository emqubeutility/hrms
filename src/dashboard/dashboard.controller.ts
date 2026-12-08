import { Controller, Get, Query, UseGuards } from '@nestjs/common';
import { ApiBearerAuth, ApiTags } from '@nestjs/swagger';
import { JwtAuthGuard } from '../common/guards/jwt-auth.guard';
import { CurrentUser, CurrentUserPayload } from '../common/decorators/current-user.decorator';
import { DashboardService } from './dashboard.service';

const ok = (data: unknown, text: string) => ({ data, message: { code: 'OK', text } });

@ApiTags('Dashboard')
@ApiBearerAuth()
@UseGuards(JwtAuthGuard)
@Controller('dashboard')
export class DashboardController {
  constructor(private readonly service: DashboardService) {}

  @Get()
  async summary(@CurrentUser() u: CurrentUserPayload) {
    return ok(await this.service.summary(u), 'Dashboard retrieved');
  }

  @Get('attendance-trend')
  async trend(@Query('days') days: string | undefined, @CurrentUser() u: CurrentUserPayload) {
    return ok(await this.service.trend(u, days ? Number(days) : 7), 'Attendance trend retrieved');
  }

  @Get('insights')
  async insights(@CurrentUser() u: CurrentUserPayload) {
    return ok(await this.service.insights(u), 'Insights retrieved');
  }

  @Get('notifications')
  async notifications(@CurrentUser() u: CurrentUserPayload) {
    return ok(await this.service.notifications(u), 'Notifications retrieved');
  }
}
