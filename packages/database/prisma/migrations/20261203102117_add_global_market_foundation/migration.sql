-- CreateEnum
CREATE TYPE "StoreOwnerType" AS ENUM ('PLATFORM', 'SELLER_ORGANIZATION');

-- CreateEnum
CREATE TYPE "CountryMarketStatus" AS ENUM ('DRAFT', 'ACTIVE', 'SUSPENDED', 'CLOSED');

-- AlterTable
ALTER TABLE "stores" ADD COLUMN     "ownerType" "StoreOwnerType" NOT NULL DEFAULT 'SELLER_ORGANIZATION',
ALTER COLUMN "sellerOrganizationId" DROP NOT NULL;

-- CreateTable
CREATE TABLE "Country" (
    "id" UUID NOT NULL,
    "code" VARCHAR(2) NOT NULL,
    "iso3" VARCHAR(3) NOT NULL,
    "phoneCode" VARCHAR(8),
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "isMarketEnabled" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "Country_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Currency" (
    "id" UUID NOT NULL,
    "code" VARCHAR(3) NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "symbol" VARCHAR(10) NOT NULL,
    "decimalPlaces" INTEGER NOT NULL DEFAULT 2,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "Currency_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CountryCurrency" (
    "id" UUID NOT NULL,
    "countryId" UUID NOT NULL,
    "currencyId" UUID NOT NULL,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "isEnabled" BOOLEAN NOT NULL DEFAULT true,
    "displayOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "CountryCurrency_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CountryMarket" (
    "id" UUID NOT NULL,
    "countryId" UUID NOT NULL,
    "status" "CountryMarketStatus" NOT NULL DEFAULT 'DRAFT',
    "timezone" VARCHAR(64) NOT NULL,
    "launchAt" TIMESTAMPTZ(6),
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "CountryMarket_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MarketLanguage" (
    "id" UUID NOT NULL,
    "countryMarketId" UUID NOT NULL,
    "languageCode" VARCHAR(35) NOT NULL,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "isEnabled" BOOLEAN NOT NULL DEFAULT true,
    "displayOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "MarketLanguage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CountryTranslation" (
    "id" UUID NOT NULL,
    "countryId" UUID NOT NULL,
    "languageCode" VARCHAR(35) NOT NULL,
    "name" VARCHAR(150) NOT NULL,
    "description" TEXT,
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "CountryTranslation_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Country_code_key" ON "Country"("code");

-- CreateIndex
CREATE UNIQUE INDEX "Country_iso3_key" ON "Country"("iso3");

-- CreateIndex
CREATE UNIQUE INDEX "Currency_code_key" ON "Currency"("code");

-- CreateIndex
CREATE INDEX "CountryCurrency_countryId_isEnabled_idx" ON "CountryCurrency"("countryId", "isEnabled");

-- CreateIndex
CREATE INDEX "CountryCurrency_currencyId_idx" ON "CountryCurrency"("currencyId");

-- CreateIndex
CREATE UNIQUE INDEX "CountryCurrency_countryId_currencyId_key" ON "CountryCurrency"("countryId", "currencyId");

-- CreateIndex
CREATE UNIQUE INDEX "CountryMarket_countryId_key" ON "CountryMarket"("countryId");

-- CreateIndex
CREATE INDEX "MarketLanguage_countryMarketId_isEnabled_idx" ON "MarketLanguage"("countryMarketId", "isEnabled");

-- CreateIndex
CREATE UNIQUE INDEX "MarketLanguage_countryMarketId_languageCode_key" ON "MarketLanguage"("countryMarketId", "languageCode");

-- CreateIndex
CREATE INDEX "CountryTranslation_languageCode_idx" ON "CountryTranslation"("languageCode");

-- CreateIndex
CREATE UNIQUE INDEX "CountryTranslation_countryId_languageCode_key" ON "CountryTranslation"("countryId", "languageCode");

-- AddForeignKey
ALTER TABLE "CountryCurrency" ADD CONSTRAINT "CountryCurrency_countryId_fkey" FOREIGN KEY ("countryId") REFERENCES "Country"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CountryCurrency" ADD CONSTRAINT "CountryCurrency_currencyId_fkey" FOREIGN KEY ("currencyId") REFERENCES "Currency"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CountryMarket" ADD CONSTRAINT "CountryMarket_countryId_fkey" FOREIGN KEY ("countryId") REFERENCES "Country"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MarketLanguage" ADD CONSTRAINT "MarketLanguage_countryMarketId_fkey" FOREIGN KEY ("countryMarketId") REFERENCES "CountryMarket"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CountryTranslation" ADD CONSTRAINT "CountryTranslation_countryId_fkey" FOREIGN KEY ("countryId") REFERENCES "Country"("id") ON DELETE CASCADE ON UPDATE CASCADE;
