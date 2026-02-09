import { NestFactory } from "@nestjs/core";
import { AppModule } from "./app.module";

async function bootstrap() {
  // console.log(process.env.DB_PASSWORD);0
  console.log(process.env.DATABASE_URL);
  const app = await NestFactory.create(AppModule);
  app.setGlobalPrefix("api");
  await app.listen(process.env.PORT ?? 4200);
}
bootstrap();
