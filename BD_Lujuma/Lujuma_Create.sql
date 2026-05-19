rem NAME
rem   Lujuma_Create.sql - Creates schema objects for Lujuma.
rem DESCRIPTION
rem   This script creates tables, associated constraints and indexes.
rem SCHEMA VERSION
rem   1
rem
rem RELEASE DATE
rem   18-MAY-2026

rem ***************************************************************
rem Create the relation between ALIMENTO and RECETA_CREADA. 

CREATE TABLE ALI_RECCRE 
    ( 
     ALIMENTO_IdAlimento    INT  NOT NULL , 
     RECETA_CREADA_IdReceta INT  NOT NULL 
    ) 
;

ALTER TABLE ALI_RECCRE 
    ADD CONSTRAINT Contenerv2_PK PRIMARY KEY ( ALIMENTO_IdAlimento, RECETA_CREADA_IdReceta ) ;

rem ***************************************************************
rem Create the ALIMENTO table, that holds the information about the foodstuf. 

CREATE TABLE ALIMENTO 
    ( 
     IdAlimento        BIGINT AUTO_INCREMENT NOT NULL , 
     Nombre            VARCHAR (20)  NOT NULL , 
     EsLiquido         CHAR (1)  NOT NULL , 
     Porcion           INT  NOT NULL , 
     Proteina          DECIMAL (7,2)  NOT NULL , 
     Carbohidrato      DECIMAL (7,2)  NOT NULL , 
     Grasa             DECIMAL (7,2)  NOT NULL , 
     Caloria           DECIMAL (7,2)  NOT NULL , 
     Azucar            DECIMAL (7,2)  NOT NULL , 
     USUARIO_IdUsuario BIGINT  NOT NULL 
    ) 
;

ALTER TABLE ALIMENTO 
    ADD CONSTRAINT ALIMENTO_PK PRIMARY KEY ( IdAlimento ) ;

rem ***************************************************************
rem Create the CALENDARIO table, that holds the information about the ALIMENTO
rem that has been created along the day.

CREATE TABLE CALENDARIO 
    ( 
     IdCalendario      BIGINT AUTO_INCREMENT NOT NULL , 
     Fecha             DATE  NOT NULL , 
     Proteina          DECIMAL (7,2)  NOT NULL , 
     Carbohidrato      DECIMAL (7,2)  NOT NULL , 
     Grasa             DECIMAL (7,2)  NOT NULL , 
     Caloria           DECIMAL (7,2)  NOT NULL , 
     Azucar            DECIMAL (7,2)  NOT NULL , 
     USUARIO_IdUsuario BIGINT  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX CALENDARIO__IDX ON CALENDARIO 
    ( 
     USUARIO_IdUsuario ASC 
    ) 
;

ALTER TABLE CALENDARIO 
    ADD CONSTRAINT CALENDARIO_PK PRIMARY KEY ( IdCalendario ) ;

rem ***************************************************************
rem Create the COMIDA table, that holds the information about the created
rem recipies (RECETA_CREADA) that has been clasified as a COMIDA.

CREATE TABLE COMIDA 
    ( 
     IdComida                BIGINT AUTO_INCREMENT NOT NULL , 
     Tipo                    VARCHAR (20) , 
     Proteina                DECIMAL (7,2)  NOT NULL , 
     Carbohidrato            DECIMAL (7,2)  NOT NULL , 
     Grasa                   DECIMAL (7,2)  NOT NULL , 
     Caloria                 DECIMAL (7,2)  NOT NULL , 
     Azucar                  DECIMAL (7,2)  NOT NULL , 
     REPORTE_IdReporte       BIGINT  NOT , 
     USUARIO_IdUsuario       BIGINT  NOT NULL , 
     CALENDARIO_IdCalendario BIGINT  NOT NULL 
    ) 
;

ALTER TABLE COMIDA 
    ADD CONSTRAINT COMIDA_PK PRIMARY KEY ( IdComida ) ;

rem ***************************************************************
rem Create the CONSENTIMIENTO table, that holds the information about a 
rem conscent has been accepted or not.

CREATE TABLE CONSENTIMIENTO 
    ( 
     IdConsentimiento  BIGINT AUTO_INCREMENT NOT NULL , 
     Fecha             DATE  NOT NULL , 
     esAceptado        CHAR (1)  NOT NULL , 
     USUARIO_IdUsuario BIGINT  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX CONSENTIMIENTO__IDX ON CONSENTIMIENTO 
    ( 
     USUARIO_IdUsuario ASC 
    ) 
;

ALTER TABLE CONSENTIMIENTO 
    ADD CONSTRAINT CONSENTIMIENTO_PK PRIMARY KEY ( IdConsentimiento ) ;

rem ***************************************************************
rem Create the CORREO_ELECTRONICO table, that holds the informAtion about the emails
rem a person have.

CREATE TABLE CORREO_ELECTRONICO 
    ( 
     CorreoElectronico VARCHAR2 (30)  NOT NULL , 
     USUARIO_IdUsuario BIGINT  NOT NULL 
    ) 
;

rem ***************************************************************
rem Create the ETIQUETA table, that holds the labels a predeterminate recipie
rem (RECETA_PREDETERMINADA) has.

CREATE TABLE ETIQUETA 
    ( 
     IdEtiqueta BIGINT AUTO_INCREMENT NOT NULL , 
     Nombre     VARCHAR (25)  NOT NULL 
    ) 
;

ALTER TABLE ETIQUETA 
    ADD CONSTRAINT ETIQUETA_PK PRIMARY KEY ( IdEtiqueta ) ;

rem ***************************************************************
rem Create the HABITO table, that holds the information about the habits an
rem user has.

CREATE TABLE HABITO 
    ( 
     IdHabito            BIGINT AUTO_INCREMENT NOT NULL , 
     HoraSuenio          INT  NOT NULL , 
     AguaDiaria          INT  NOT NULL , 
     HoraActividadDiaria INT  NOT NULL , 
     PasoDiario          INT  NOT NULL , 
     USUARIO_IdUsuario   BIGINT  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX HABITO__IDX ON HABITO 
    ( 
     USUARIO_IdUsuario ASC 
    ) 
;

ALTER TABLE HABITO 
    ADD CONSTRAINT HABITO_PK PRIMARY KEY ( IdHabito ) ;

rem ***************************************************************
rem Create the INGREDIENTE table, that holds the information about the ingredients 
rem predeterminate recipie (RECETA_PREDETERMINADA) has.

CREATE TABLE INGREDIENTE 
    ( 
     IdIngrediente BIGINT AUTO_INCREMENT NOT NULL , 
     Nombre        VARCHAR (30)  NOT NULL 
    ) 
;

ALTER TABLE INGREDIENTE 
    ADD CONSTRAINT INGREDIENTE_PK PRIMARY KEY ( IdIngrediente ) ;

rem ***************************************************************
rem Create the LIBRO_RECETA table, that holds the predeterminate recpies existing in the system.

CREATE TABLE LIBRO_RECETA 
    ( 
     IdLibro           BIGINT AUTO_INCREMENT NOT NULL , 
     Nombre            VARCHAR (20)  NOT NULL , 
    ) 
;
CREATE UNIQUE INDEX LIBRO_RECETA__IDX ON LIBRO_RECETA 
    ( 
     USUARIO_IdUsuario ASC 
    ) 
;

ALTER TABLE LIBRO_RECETA 
    ADD CONSTRAINT LIBRO_RECETA_PK PRIMARY KEY ( IdLibro ) ;

rem ***************************************************************
rem Create the RECCRE_COM table, that holds the relation between RECETA_CREADA and COMIDA.

CREATE TABLE RECCRE_COM 
    ( 
     RECETA_CREADA_IdReceta BIGINT  NOT NULL , 
     COMIDA_IdComida        BIGINT  NOT NULL 
    ) 
;

ALTER TABLE RECCRE_COM 
    ADD CONSTRAINT Pertenecerv1_PK PRIMARY KEY ( RECETA_CREADA_IdReceta, COMIDA_IdComida ) ;

rem ***************************************************************
rem Create the RECETA_CREADA table, that holds the information about those recpies that
rem are created by the user.

CREATE TABLE RECETA_CREADA 
    ( 
     IdReceta          BIGINT AUTO_INCREMENT NOT NULL , 
     Nombre            VARCHAR (20)  NOT NULL , 
     Proteina          DECIMAL (7,2)  NOT NULL , 
     Carbohidrato      DECIMAL (7,2)  NOT NULL , 
     Grasa             DECIMAL (7,2)  NOT NULL , 
     Caloria           DECIMAL (7,2)  NOT NULL , 
     Azucar            DECIMAL (7,2)  NOT NULL , 
     Fecha             DATE  NOT NULL , 
     USUARIO_IdUsuario BIGINT  NOT NULL 
    ) 
;

ALTER TABLE RECETA_CREADA 
    ADD CONSTRAINT RECETA_CREADA_PK PRIMARY KEY ( IdReceta ) ;

rem ***************************************************************
rem Create the RECETA_PREDETERMINADA table, that holds the information about those recpies that
rem are created by the system.

CREATE TABLE RECETA_PREDETERMINADA 
    ( 
     IdReceta             BIGINT AUTO_INCREMENT NOT NULL , 
     Nombre               VARCHAR (60)  NOT NULL , 
     Proteina             DECIMAL (7,2)  NOT NULL , 
     Carbohidrato         DECIMAL (7,2)  NOT NULL , 
     Grasa                DECIMAL (7,2)  NOT NULL , 
     Caloria              DECIMAL (7,2)  NOT NULL , 
     Azucar               DECIMAL (7,2)  NOT NULL , 
     Preparacion          VARCHAR (3000)  NOT NULL , 
     MinutoPreparacion    INT  NOT NULL , 
     LIBRO_RECETA_IdLibro BIGINT  NOT NULL 
    ) 
;

ALTER TABLE RECETA_PREDETERMINADA 
    ADD CONSTRAINT RECETA_PREDETERMINADA_PK PRIMARY KEY ( IdReceta ) ;

rem ***************************************************************
rem Create the RECPRE_ETI table, that holds the relation between RECETA_PREDETERMINADA
rem and ETIQUETA.

CREATE TABLE RECPRE_ETI 
    ( 
     RECETA_PREDETERMINADA_IdReceta BIGINT  NOT NULL , 
     ETIQUETA_IdEtiqueta            BIGINT  NOT NULL 
    ) 
;

ALTER TABLE RECPRE_ETI 
    ADD CONSTRAINT Poseer_PK PRIMARY KEY ( RECETA_PREDETERMINADA_IdReceta, ETIQUETA_IdEtiqueta ) ;

rem ***************************************************************
rem Create the RECPRE_ING table, that holds the relation between RECETA_PREDETERMINADA
rem and INGREDIENTE.


CREATE TABLE RECPRE_ING 
    ( 
     RECETA_PREDETERMINADA_IdReceta BIGINT  NOT NULL , 
     INGREDIENTE_IdIngrediente      BIGINT  NOT NULL , 
     PorcionIngrediente             VARCHAR (15) 
    ) 
;

ALTER TABLE RECPRE_ING 
    ADD CONSTRAINT Contener_PK PRIMARY KEY ( RECETA_PREDETERMINADA_IdReceta, INGREDIENTE_IdIngrediente ) ;

rem ***************************************************************
rem Create the REPORTE table, that holds the information about the foodstuf that the user
rem wants to know.

CREATE TABLE REPORTE 
    ( 
     IdReporte         BIGINT AUTO_INCREMENT NOT NULL , 
     Fecha             DATE  NOT NULL , 
     Informacion       VARCHAR (300)  NOT NULL , 
     USUARIO_IdUsuario BIGINT  NOT NULL 
    ) 
;

ALTER TABLE REPORTE 
    ADD CONSTRAINT REPORTE_PK PRIMARY KEY ( IdReporte ) ;

rem ***************************************************************
rem Create the USUARIO table, that holds all the information about an user.

CREATE TABLE USUARIO 
    ( 
     IdUsuario                       BIGINT AUTO_INCREMENT NOT NULL , 
     NumeroDocumento                 VARCHAR (20)  NOT NULL , 
     TipoDocumento                   VARCHAR (2)  NOT NULL , 
     PrimerNombre                    VARCHAR (15)  NOT NULL , 
     SegundoNombre                   VARCHAR (15) , 
     PrimerApellido                  VARCHAR (15)  NOT NULL , 
     SegundoApellido                 VARCHAR (15) , 
     FechaNacimiento                 DATE  NOT NULL , 
     NumeroTelefono                  VARCHAR (16)  NOT NULL , 
     NivelActividadFisica            VARCHAR (9)  NOT NULL , 
     Peso                            DECIMAL (5,2)  NOT NULL , 
     Altura                          DECIMAL (5,2)  NOT NULL , 
     Proteina                        DECIMAL (7,2)  NOT NULL , 
     Carbohidrato                    DECIMAL (7,2)  NOT NULL , 
     Grasa                           DECIMAL (7,2)  NOT NULL , 
     Caloria                         DECIMAL (7,2)  NOT NULL , 
     Azucar                          DECIMAL (7,2)  NOT NULL , 
     HABITO_IdHabito                 BIGINT , 
     CONSENTIMIENTO_IdConsent        BIGINT , 
     LIBRO_RECETA_IdLibro            BIGINT , 
     CALENDARIO_IdCalendario         BIGINT , 
    ) 
;
CREATE UNIQUE INDEX USUARIO__IDX ON USUARIO 
    ( 
     CONSENTIMIENTO_IdConsent ASC 
    ) 
;
CREATE UNIQUE INDEX USUARIO__IDXv1 ON USUARIO 
    ( 
     LIBRO_RECETA_IdLibro ASC 
    ) 
;
CREATE UNIQUE INDEX USUARIO__IDXv2 ON USUARIO 
    ( 
     HABITO_IdHabito ASC 
    ) 
;
CREATE UNIQUE INDEX USUARIO__IDXv3 ON USUARIO 
    ( 
     CALENDARIO_IdCalendario ASC 
    ) 
;

ALTER TABLE USUARIO 
    ADD CONSTRAINT USUARIO_PK PRIMARY KEY ( IdUsuario ) ;

rem ***************************************************************
rem These are the constraints created for the FK of all the tables.

ALTER TABLE ALIMENTO 
    ADD CONSTRAINT ALIMENTO_USUARIO_FK FOREIGN KEY 
    ( 
     USUARIO_IdUsuario
    ) 
    REFERENCES USUARIO 
    ( 
     IdUsuario
    ) 
;

ALTER TABLE COMIDA 
    ADD CONSTRAINT COMIDA_CALENDARIO_FK FOREIGN KEY 
    ( 
     CALENDARIO_IdCalendario
    ) 
    REFERENCES CALENDARIO 
    ( 
     IdCalendario
    ) 
;

ALTER TABLE COMIDA 
    ADD CONSTRAINT COMIDA_REPORTE_FK FOREIGN KEY 
    ( 
     REPORTE_IdReporte
    ) 
    REFERENCES REPORTE 
    ( 
     IdReporte
    ) 
;

ALTER TABLE COMIDA 
    ADD CONSTRAINT COMIDA_USUARIO_FK FOREIGN KEY 
    ( 
     USUARIO_IdUsuario
    ) 
    REFERENCES USUARIO 
    ( 
     IdUsuario
    ) 
;

ALTER TABLE RECPRE_ING 
    ADD CONSTRAINT Contener_INGREDIENTE_FK FOREIGN KEY 
    ( 
     INGREDIENTE_IdIngrediente
    ) 
    REFERENCES INGREDIENTE 
    ( 
     IdIngrediente
    ) 
;

ALTER TABLE RECPRE_ING 
    ADD CONSTRAINT RECETA_PREDETERMINADA_FK FOREIGN KEY 
    ( 
     RECETA_PREDETERMINADA_IdReceta
    ) 
    REFERENCES RECETA_PREDETERMINADA 
    ( 
     IdReceta
    ) 
;

ALTER TABLE ALI_RECCRE 
    ADD CONSTRAINT Contenerv2_ALIMENTO_FK FOREIGN KEY 
    ( 
     ALIMENTO_IdAlimento
    ) 
    REFERENCES ALIMENTO 
    ( 
     IdAlimento
    ) 
;

ALTER TABLE ALI_RECCRE 
    ADD CONSTRAINT Contenerv2_RECETA_CREADA_FK FOREIGN KEY 
    ( 
     RECETA_CREADA_IdReceta
    ) 
    REFERENCES RECETA_CREADA 
    ( 
     IdReceta
    ) 
;

ALTER TABLE CORREO_ELECTRONICO 
    ADD CONSTRAINT CORREO_ELECTRONICO_USUARIO_FK FOREIGN KEY 
    ( 
     USUARIO_IdUsuario
    ) 
    REFERENCES USUARIO 
    ( 
     IdUsuario
    ) 
;

ALTER TABLE LIBRO_RECETA 
    ADD CONSTRAINT LIBRO_RECETA_USUARIO_FK FOREIGN KEY 
    ( 
     USUARIO_IdUsuario
    ) 
    REFERENCES USUARIO 
    ( 
     IdUsuario
    ) 
;

ALTER TABLE RECCRE_COM 
    ADD CONSTRAINT Pertenecerv1_COMIDA_FK FOREIGN KEY 
    ( 
     COMIDA_IdComida
    ) 
    REFERENCES COMIDA 
    ( 
     IdComida
    ) 
;

ALTER TABLE RECCRE_COM 
    ADD CONSTRAINT Pertenecerv1_RECETA_CREADA_FK FOREIGN KEY 
    ( 
     RECETA_CREADA_IdReceta
    ) 
    REFERENCES RECETA_CREADA 
    ( 
     IdReceta
    ) 
;

ALTER TABLE RECPRE_ETI 
    ADD CONSTRAINT Poseer_ETIQUETA_FK FOREIGN KEY 
    ( 
     ETIQUETA_IdEtiqueta
    ) 
    REFERENCES ETIQUETA 
    ( 
     IdEtiqueta
    ) 
;

ALTER TABLE RECPRE_ETI 
    ADD CONSTRAINT RECETA_PREDETERMINADA_FK FOREIGN KEY 
    ( 
     RECETA_PREDETERMINADA_IdReceta
    ) 
    REFERENCES RECETA_PREDETERMINADA 
    ( 
     IdReceta
    ) 
;

ALTER TABLE RECETA_CREADA 
    ADD CONSTRAINT RECETA_CREADA_USUARIO_FK FOREIGN KEY 
    ( 
     USUARIO_IdUsuario
    ) 
    REFERENCES USUARIO 
    ( 
     IdUsuario
    ) 
;

ALTER TABLE RECETA_PREDETERMINADA 
    ADD CONSTRAINT RECPRE_LIBRO_RECETA_FK FOREIGN KEY 
    ( 
     LIBRO_RECETA_IdLibro
    ) 
    REFERENCES LIBRO_RECETA 
    ( 
     IdLibro
    ) 
;

ALTER TABLE REPORTE 
    ADD CONSTRAINT REPORTE_USUARIO_FK FOREIGN KEY 
    ( 
     USUARIO_IdUsuario
    ) 
    REFERENCES USUARIO 
    ( 
     IdUsuario
    ) 
;

ALTER TABLE USUARIO 
    ADD CONSTRAINT USUARIO_LIBRO_RECETA_FK FOREIGN KEY 
    ( 
     LIBRO_RECETA_IdLibro
    ) 
    REFERENCES LIBRO_RECETA 
    ( 
     IdLibro
    ) 
;
