import { Injectable, OnModuleDestroy, Logger } from "@nestjs/common";
import { PrismaPg } from "@prisma/adapter-pg";
import { PrismaClient } from "generated/prisma/client";

const logger = new Logger("PrismaService");

if (!process.env.DATABASE_URL || typeof process.env.DATABASE_URL !== "string") {
  logger.error(
    "Environment variable DATABASE_URL is not set or not a string. Set DATABASE_URL to a valid Postgres connection string.",
  );
  throw new Error("DATABASE_URL is not set or not a string");
}

const adapter = new PrismaPg({ connectionString: process.env.DATABASE_URL });

@Injectable()
export class PrismaService extends PrismaClient implements OnModuleDestroy {
  constructor() {
    super({ adapter });
  }

  async onModuleDestroy() {
    await this.$disconnect();
  }
}
