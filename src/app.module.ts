import { Module } from "@nestjs/common";
import { ConfigModule } from "@nestjs/config";

import { FlowersModule } from "./flowers/flowers.module";
import { UserModule } from "./user/user.module";
import { PrismaModule } from "./prisma.module";

@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
    }),
    FlowersModule,
    UserModule,
    PrismaModule,
  ],
})
export class AppModule {}
