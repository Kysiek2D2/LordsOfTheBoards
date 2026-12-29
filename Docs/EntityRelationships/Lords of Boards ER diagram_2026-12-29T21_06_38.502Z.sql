CREATE TABLE IF NOT EXISTS "notification" (
	"id" UUID,
	"user_id" UUID,
	"comment_id" UUID,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "board_user_permission" (
	"id" UUID,
	"board_user_id" UUID NOT NULL,
	"board_permission_id" UUID NOT NULL,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "board_user" (
	"id" UUID,
	"board_id" UUID NOT NULL,
	"user_id" UUID NOT NULL,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "card_card_relation" (
	"id" UUID NOT NULL,
	"primary_card_id" UUID NOT NULL,
	"related_card_id" UUID NOT NULL,
	"relation_type_id" UUID NOT NULL,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "card" (
	"id" UUID,
	"board_id" UUID NOT NULL,
	"card_status_id" UUID,
	"name" VARCHAR(255),
	"text" TEXT,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "comment" (
	"id" UUID,
	"text" TEXT,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "board_permission" (
	"id" UUID,
	"name" VARCHAR(255),
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "card_status" (
	"id" UUID,
	"name" VARCHAR(255),
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "user" (
	"id" UUID,
	"name" VARCHAR(255),
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "board" (
	"id" UUID NOT NULL,
	"name" VARCHAR(255) NOT NULL UNIQUE,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "repository" (
	"id" UUID NOT NULL,
	"name" VARCHAR(255) NOT NULL,
	"link" VARCHAR(255),
	"board_id" UUID,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "card_relation_type" (
	"id" UUID NOT NULL,
	"name" VARCHAR(255) NOT NULL,
	PRIMARY KEY("id")
);

ALTER TABLE "card"
ADD FOREIGN KEY("board_id") REFERENCES "board"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "card"
ADD FOREIGN KEY("card_status_id") REFERENCES "card_status"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "card_card_relation"
ADD FOREIGN KEY("primary_card_id") REFERENCES "card"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "card_card_relation"
ADD FOREIGN KEY("related_card_id") REFERENCES "card"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "board_user"
ADD FOREIGN KEY("board_id") REFERENCES "board"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "board_user"
ADD FOREIGN KEY("user_id") REFERENCES "user"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "board_user_permission"
ADD FOREIGN KEY("board_user_id") REFERENCES "board_user"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "board_user_permission"
ADD FOREIGN KEY("board_permission_id") REFERENCES "board_permission"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "notification"
ADD FOREIGN KEY("user_id") REFERENCES "user"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "notification"
ADD FOREIGN KEY("comment_id") REFERENCES "comment"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "repository"
ADD FOREIGN KEY("board_id") REFERENCES "board"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "card_card_relation"
ADD FOREIGN KEY("relation_type_id") REFERENCES "card_relation_type"("id")
ON UPDATE NO ACTION ON DELETE NO ACTION;