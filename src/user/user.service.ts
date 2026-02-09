import { Injectable, ConflictException } from "@nestjs/common";
import { User } from "generated/prisma/client";
import { SafeUser } from "./types/user_types";
import { PrismaService } from "src/prisma.service";
import * as bcrypt from "bcrypt";

@Injectable()
export class UserService {
  constructor(private prisma: PrismaService) {}

  async getUsers(): Promise<User[]> {
    return await this.prisma.user.findMany();
  }

  async createUser(
    name: string,
    email: string,
    password: string,
  ): Promise<SafeUser> {
    const existingUser = await this.prisma.user.findUnique({
      where: {
        email: email,
      },
    });

    if (existingUser) {
      throw new ConflictException("User already exists");
    }

    const hashedPassword = await bcrypt.hash(password, 10);
    const user = await this.prisma.user.create({
      data: {
        name: name,
        email: email,
        password: hashedPassword,
      },
    });
    const { password: _, ...safeUser } = user;
    return safeUser;
  }
}
