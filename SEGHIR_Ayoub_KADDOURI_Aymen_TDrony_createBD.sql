/*==============================================================*/
/* Nom de SGBD :  ORACLE Version 11g                            */
/* Date de création :  21/11/2024 20:09:16                      */
/*==============================================================*/


/*==============================================================*/
/* Table : CLIENT                                               */
/*==============================================================*/
create table CLIENT 
(
   CDCLIENT             INTEGER              not null,
   NOMCLI               VARCHAR2(30)         not null,
   PNOMCLI              VARCHAR2(30),
   ADMAILCLI            VARCHAR2(320)        not null,
   TELCLI               INTEGER              not null,
   constraint PK_CLIENT primary key (CDCLIENT)
);

/*==============================================================*/
/* Table : SPECTACLE                                            */
/*==============================================================*/
create table SPECTACLE 
(
   CDSPECT              INTEGER              not null,
   CDCLIENT             INTEGER,
   DUREESPECT           FLOAT                not null,
   DATESPECT            DATE                 not null,
   CATGSPECT            CHAR(1)              not null,
   ENVERGURE            FLOAT                not null,
   NOMSPECT             VARCHAR2(100)        not null,
   DESCRSPECT           VARCHAR2(2048)       not null,
   COUTSPEC             FLOAT                not null,
   DISTSECU             INTEGER              not null,
   ANNEECREAT           INTEGER              not null,
   NBMINDRONES          INTEGER              not null,
   constraint PK_SPECTACLE primary key (CDSPECT),
   constraint FK_SPECTACL_COMMANDIT_CLIENT foreign key (CDCLIENT)
         references CLIENT (CDCLIENT)
);

/*==============================================================*/
/* Table : FIGURE                                               */
/*==============================================================*/
create table FIGURE 
(
   CDFIGURE             INTEGER              not null,
   NOM                  VARCHAR2(100)        not null,
   VOL                  VARCHAR2(100)        not null,
   DESCR                VARCHAR2(2048)       not null,
   FACTECH              FLOAT                not null,
   RX                   INTEGER              not null,
   RY                   FLOAT                not null,
   RZ                   FLOAT                not null,
   NBPTS3D              INTEGER              not null,
   constraint PK_FIGURE primary key (CDFIGURE)
);

/*==============================================================*/
/* Table : ASSOCIATION_14                                       */
/*==============================================================*/
create table ASSOCIATION_14 
(
   CDSPECT              INTEGER              not null,
   CDFIGURE             INTEGER              not null,
   constraint PK_ASSOCIATION_14 primary key (CDSPECT, CDFIGURE),
   constraint FK_ASSOCIAT_ASSOCIATI_SPECTACL foreign key (CDSPECT)
         references SPECTACLE (CDSPECT),
   constraint FK_ASSOCIAT_ASSOCIATI_FIGURE2 foreign key (CDFIGURE)
         references FIGURE (CDFIGURE)
);

/*==============================================================*/
/* Table : MODELE                                               */
/*==============================================================*/
create table MODELE 
(
   CDMOD                VARCHAR2(500)        not null,
   NOM                  VARCHAR2(100)        not null,
   NBGRAM               INTEGER              not null,
   TPSBATTERIE          INTEGER              not null,
   VITESSE              INTEGER              not null,
   constraint PK_MODELE primary key (CDMOD)
);

/*==============================================================*/
/* Table : ASSOCIATION_16                                       */
/*==============================================================*/
create table ASSOCIATION_16 
(
   CDMOD                VARCHAR2(500)        not null,
   CDFIGURE             INTEGER              not null,
   constraint PK_ASSOCIATION_16 primary key (CDMOD, CDFIGURE),
   constraint FK_ASSOCIAT_ASSOCIATI_MODELE foreign key (CDMOD)
         references MODELE (CDMOD),
   constraint FK_ASSOCIAT_ASSOCIATI_FIGURE foreign key (CDFIGURE)
         references FIGURE (CDFIGURE)
);

/*==============================================================*/
/* Table : CONTRAT                                              */
/*==============================================================*/
create table CONTRAT 
(
   CDCONTRAT            INTEGER              not null,
   CDCLIENT             INTEGER              not null,
   DATESIGNATURE        DATE                 not null,
   MONTANT              INTEGER              not null,
   OBJECTIF             VARCHAR2(2048)       not null,
   EXCLUSIVITE          CHAR(1),
   DATERENDU            DATE                 not null,
   constraint PK_CONTRAT primary key (CDCONTRAT),
   constraint FK_CONTRAT_CONCERNER_CLIENT foreign key (CDCLIENT)
         references CLIENT (CDCLIENT)
);

/*==============================================================*/
/* Table : AVENANT                                              */
/*==============================================================*/
create table AVENANT 
(
   CDAVENANT            FLOAT                not null,
   CDCONTRAT            INTEGER              not null,
   DATEAVENANT          DATE                 not null,
   MONTANTAVENANT       FLOAT                not null,
   constraint PK_AVENANT primary key (CDAVENANT),
   constraint FK_AVENANT_COMPOSER_CONTRAT foreign key (CDCONTRAT)
         references CONTRAT (CDCONTRAT)
);

/*==============================================================*/
/* Table : THEME                                                */
/*==============================================================*/
create table THEME 
(
   CDTHEME              INTEGER              not null,
   NOMTHEME             VARCHAR2(20)         not null,
   constraint PK_THEME primary key (CDTHEME)
);

/*==============================================================*/
/* Table : AVOIR                                                */
/*==============================================================*/
create table AVOIR 
(
   CDSPECT              INTEGER              not null,
   CDTHEME              INTEGER              not null,
   constraint PK_AVOIR primary key (CDSPECT, CDTHEME),
   constraint FK_AVOIR_AVOIR_SPECTACL foreign key (CDSPECT)
         references SPECTACLE (CDSPECT),
   constraint FK_AVOIR_AVOIR2_THEME foreign key (CDTHEME)
         references THEME (CDTHEME)
);

/*==============================================================*/
/* Table : BANDESON                                             */
/*==============================================================*/
create table BANDESON 
(
   CDBDSON              INTEGER              not null,
   TITRE                VARCHAR2(100)        not null,
   COUTDROITAUT         FLOAT                not null,
   constraint PK_BANDESON primary key (CDBDSON)
);

/*==============================================================*/
/* Table : CAPTURE                                              */
/*==============================================================*/
create table CAPTURE 
(
   CDCAPTURE            INTEGER              not null,
   DATEHVIDEO           DATE                 not null,
   DATEHCAPTURE         DATE                 not null,
   DUREEVIDEO           FLOAT                not null,
   constraint PK_CAPTURE primary key (CDCAPTURE)
);

/*==============================================================*/
/* Table : ENTREPRISE                                           */
/*==============================================================*/
create table ENTREPRISE 
(
   N_ENTREPRISE         INTEGER              not null,
   NOMENT               VARCHAR2(100)        not null,
   ADMAIL               VARCHAR2(100)        not null,
   ADENT                VARCHAR2(100)        not null,
   CPENT                CHAR(5)              not null,
   VILLEENT             VARCHAR2(20)         not null,
   TELENT               VARCHAR2(50)         not null,
   constraint PK_ENTREPRISE primary key (N_ENTREPRISE)
);

/*==============================================================*/
/* Table : DRONE                                                */
/*==============================================================*/
create table DRONE 
(
   CDDRONE              INTEGER              not null,
   N_ENTREPRISE         INTEGER              not null,
   CDMOD                VARCHAR2(500)        not null,
   N_SERIE              VARCHAR2(14)         not null,
   N_DGAC               VARCHAR2(20)         not null,
   DATEACHAT            DATE                 not null,
   PRIXACHAT            INTEGER              not null,
   DUREEGARANT          INTEGER              not null,
   constraint PK_DRONE primary key (CDDRONE),
   constraint FK_DRONE_INCLURE_MODELE foreign key (CDMOD)
         references MODELE (CDMOD),
   constraint FK_DRONE_ASSOCIATI_ENTREPRI foreign key (N_ENTREPRISE)
         references ENTREPRISE (N_ENTREPRISE)
);

/*==============================================================*/
/* Table : ETAT                                                 */
/*==============================================================*/
create table ETAT 
(
   CDETAT               FLOAT                not null,
   NOMETAT              VARCHAR2(50)         not null,
   constraint PK_ETAT primary key (CDETAT)
);

/*==============================================================*/
/* Table : EXHIBITION                                           */
/*==============================================================*/
create table EXHIBITION 
(
   CDEXH                INTEGER              not null,
   DATEHEXH             DATE                 not null,
   LIEU                 VARCHAR2(1024)       not null,
   NBSPECTATEURS        INTEGER              not null,
   LONGITUDE            FLOAT                not null,
   LATTITUDE            FLOAT                not null,
   constraint PK_EXHIBITION primary key (CDEXH)
);

/*==============================================================*/
/* Table : POINT                                                */
/*==============================================================*/
create table POINT 
(
   N_PT3D               INTEGER              not null,
   CDFIGURE             INTEGER              not null,
   CDDRONE              INTEGER              not null,
   X                    FLOAT                not null,
   Y                    FLOAT                not null,
   Z                    FLOAT                not null,
   COULEUR              CHAR(7)              not null,
   constraint PK_POINT primary key (N_PT3D),
   constraint FK_POINT_ASSOCIATI_FIGURE foreign key (CDFIGURE)
         references FIGURE (CDFIGURE),
   constraint FK_POINT_ASSOCIATI_DRONE foreign key (CDDRONE)
         references DRONE (CDDRONE)
);

/*==============================================================*/
/* Table : POSSEDER                                             */
/*==============================================================*/
create table POSSEDER 
(
   CDETAT               FLOAT                not null,
   CDEXH                INTEGER              not null,
   constraint PK_POSSEDER primary key (CDETAT, CDEXH),
   constraint FK_POSSEDER_POSSEDER_ETAT foreign key (CDETAT)
         references ETAT (CDETAT),
   constraint FK_POSSEDER_POSSEDER2_EXHIBITI foreign key (CDEXH)
         references EXHIBITION (CDEXH)
);

/*==============================================================*/
/* Table : PROMOUVOIR                                           */
/*==============================================================*/
create table PROMOUVOIR 
(
   CDEXH                INTEGER              not null,
   CDCAPTURE            INTEGER              not null,
   constraint PK_PROMOUVOIR primary key (CDEXH, CDCAPTURE),
   constraint FK_PROMOUVO_PROMOUVOI_EXHIBITI foreign key (CDEXH)
         references EXHIBITION (CDEXH),
   constraint FK_PROMOUVO_PROMOUVOI_CAPTURE foreign key (CDCAPTURE)
         references CAPTURE (CDCAPTURE)
);

/*==============================================================*/
/* Table : SYCHRONISER                                          */
/*==============================================================*/
create table SYCHRONISER 
(
   CDBDSON              INTEGER              not null,
   CDFIGURE             INTEGER              not null,
   TPSDEB               FLOAT,
   TPSFIN               FLOAT,
   constraint PK_SYCHRONISER primary key (CDBDSON, CDFIGURE),
   constraint FK_SYCHRONI_SYCHRONIS_BANDESON foreign key (CDBDSON)
         references BANDESON (CDBDSON),
   constraint FK_SYCHRONI_SYCHRONIS_FIGURE foreign key (CDFIGURE)
         references FIGURE (CDFIGURE)
);

