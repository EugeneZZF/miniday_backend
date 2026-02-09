import { PrismaClient } from "../generated/prisma/client";
import { morningQuestions } from "./seed/index";
import { PrismaPg } from "@prisma/adapter-pg";

// type Opts = ConstructorParameters<typeof PrismaClient>[0];

// const PrismaClientClass = PrismaClient as unknown as new (options: any) => any;

// const prisma = new PrismaClientClass({});

const adapter = new PrismaPg({ connectionString: process.env.DATABASE_URL });
const prisma = new PrismaClient({ adapter });

async function main() {
  for (const question of morningQuestions) {
    await prisma.question.upsert({
      where: { key: question.key },
      update: {
        text: question.text,
        type: question.type,
        meta: question.meta,
        block: question.block,
      },
      create: question,
    });
  }
}

main().finally(async () => {
  await prisma.$disconnect();
});
