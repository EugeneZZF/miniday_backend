-- CreateEnum
CREATE TYPE "DayBlock" AS ENUM ('MORNING', 'AFTERNOON', 'NIGHT');

-- CreateEnum
CREATE TYPE "QuestionType" AS ENUM ('SCALE', 'NUMBER', 'SELECT', 'TEXT');

-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Day" (
    "id" TEXT NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,
    "userId" TEXT NOT NULL,

    CONSTRAINT "Day_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Morning" (
    "id" TEXT NOT NULL,
    "dayId" TEXT NOT NULL,

    CONSTRAINT "Morning_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MorningAnswer" (
    "id" TEXT NOT NULL,
    "morningId" TEXT NOT NULL,
    "questionKey" TEXT NOT NULL,
    "value" INTEGER NOT NULL,

    CONSTRAINT "MorningAnswer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Afternoon" (
    "id" TEXT NOT NULL,
    "dayId" TEXT NOT NULL,

    CONSTRAINT "Afternoon_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AfternoonAnswer" (
    "id" TEXT NOT NULL,
    "afternoonId" TEXT NOT NULL,
    "questionKey" TEXT NOT NULL,
    "value" INTEGER NOT NULL,

    CONSTRAINT "AfternoonAnswer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Night" (
    "id" TEXT NOT NULL,
    "dayId" TEXT NOT NULL,

    CONSTRAINT "Night_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "NightAnswer" (
    "id" TEXT NOT NULL,
    "nightId" TEXT NOT NULL,
    "questionKey" TEXT NOT NULL,
    "value" INTEGER NOT NULL,

    CONSTRAINT "NightAnswer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Question" (
    "id" TEXT NOT NULL,
    "key" TEXT NOT NULL,
    "block" "DayBlock" NOT NULL,
    "text" TEXT NOT NULL,
    "type" "QuestionType" NOT NULL,
    "meta" JSONB,

    CONSTRAINT "Question_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Morning_dayId_key" ON "Morning"("dayId");

-- CreateIndex
CREATE UNIQUE INDEX "Afternoon_dayId_key" ON "Afternoon"("dayId");

-- CreateIndex
CREATE UNIQUE INDEX "Night_dayId_key" ON "Night"("dayId");

-- CreateIndex
CREATE UNIQUE INDEX "Question_key_key" ON "Question"("key");

-- AddForeignKey
ALTER TABLE "Day" ADD CONSTRAINT "Day_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Morning" ADD CONSTRAINT "Morning_dayId_fkey" FOREIGN KEY ("dayId") REFERENCES "Day"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MorningAnswer" ADD CONSTRAINT "MorningAnswer_morningId_fkey" FOREIGN KEY ("morningId") REFERENCES "Morning"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Afternoon" ADD CONSTRAINT "Afternoon_dayId_fkey" FOREIGN KEY ("dayId") REFERENCES "Day"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AfternoonAnswer" ADD CONSTRAINT "AfternoonAnswer_afternoonId_fkey" FOREIGN KEY ("afternoonId") REFERENCES "Afternoon"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Night" ADD CONSTRAINT "Night_dayId_fkey" FOREIGN KEY ("dayId") REFERENCES "Day"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NightAnswer" ADD CONSTRAINT "NightAnswer_nightId_fkey" FOREIGN KEY ("nightId") REFERENCES "Night"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
