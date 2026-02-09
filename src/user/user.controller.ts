import {
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Param,
  Delete,
} from "@nestjs/common";
import { UserService } from "./user.service";

@Controller("user")
export class UserController {
  constructor(private readonly userService: UserService) {}

  @Post()
  create(
    @Body("name") name: string,
    @Body("email") email: string,
    @Body("password") password: string,
  ) {
    return this.userService.createUser(name, email, password);
  }

  @Get()
  findAll() {
    return this.userService.getUsers();
  }
}
