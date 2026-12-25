FROM mcr.microsoft.com/dotnet/runtime-deps:8.0

VOLUME ["/var/lib/IoT Gateway"]
WORKDIR "/opt/IoTGateway/"

# HTTP
EXPOSE 80/tcp

ARG GATEWAY_SIMPLE_SETUP
ENV GATEWAY_SIMPLE_SETUP="false"
LABEL env.GATEWAY_SIMPLE_SETUP="true or 1 for simplified setup, false or 0 for detailed setup."

ARG GATEWAY_DB_PROVIDER
ENV GATEWAY_DB_PROVIDER="Waher.IoTGateway.Setup.Databases.InternalDatabase"
LABEL env.GATEWAY_DB_PROVIDER="Fully qualified name of the database provider to use."

ARG MONGO_DB_HOST
ENV MONGO_DB_HOST=""
LABEL env.MONGO_DB_HOST="Host name of MongoDB database service."

ARG MONGO_DB_NAME
ENV MONGO_DB_NAME=""
LABEL env.MONGO_DB_NAME="Name of database to connect to."

ARG MONGO_DB_DEFAULT
ENV MONGO_DB_DEFAULT="Default"
LABEL env.MONGO_DB_DEFAULT="Optional name of default collection. If not provided, the default collection name will be Default."

ARG MONGO_DB_USER
ENV MONGO_DB_USER=""
LABEL env.MONGO_DB_USER="User name to use when connecting to MongoDB database service."

ARG MONGO_DB_PASSWORD
ENV MONGO_DB_PASSWORD=""
LABEL env.MONGO_DB_PASSWORD="Password to authenticate user."

ARG MONGO_DB_PORT
ENV MONGO_DB_PORT="27017"
LABEL env.MONGO_DB_PORT="Optional port number used in connnection. If not provided, the library default port number will be used."

ARG FILES_DB_SALT
ENV FILES_DB_SALT=""
LABEL env.FILES_DB_SALT="Available on machines that do not have operating system support to secure cryptographic keys, to ensure encryption in each instance is done using a unique key."

ARG GATEWAY_PII_CONSENT
ENV GATEWAY_PII_CONSENT="true"
LABEL env.GATEWAY_PII_CONSENT="true or 1 to give consent for processing personal inforamtion, false or 0 otherwise."

ARG GATEWAY_RESTORE
ENV GATEWAY_RESTORE="false"
LABEL env.GATEWAY_RESTORE="true or 1 if a restore should be performed, false or 0 if no restore should be performed. (If not, the following variables can be skipped.)"

ARG GATEWAY_RESTORE_BAKFILE
ENV GATEWAY_RESTORE_BAKFILE=""
LABEL env.GATEWAY_RESTORE_BAKFILE="File name of backup file to restore."

ARG GATEWAY_RESTORE_KEYFILE
ENV GATEWAY_RESTORE_KEYFILE=""
LABEL env.GATEWAY_RESTORE_KEYFILE="Optional file name of key file corresponding to the backup file, if available."

ARG GATEWAY_RESTORE_OVERWRITE
ENV GATEWAY_RESTORE_OVERWRITE=""
LABEL env.GATEWAY_RESTORE_OVERWRITE="If restore should overwrite existing information."

ARG GATEWAY_RESTORE_COLLECTIONS
ENV GATEWAY_RESTORE_COLLECTIONS=""
LABEL env.GATEWAY_RESTORE_COLLECTIONS="Optional comma-separated list of collections to restore. Empty value represents all collections."

ARG GATEWAY_RESTORE_PARTS
ENV GATEWAY_RESTORE_PARTS=""
LABEL env.GATEWAY_RESTORE_PARTS="Optional comma-separated list of parts to restore. Empty value represents all parts. Available parts include Database, Ledger and Files."

ARG GATEWAY_BACKUP
ENV GATEWAY_BACKUP="true"
LABEL env.GATEWAY_BACKUP="true or 1 if automatic backups should be performed, false or 0 if no automatic backups should be performed. (If not, the following variables can be skipped.)"

ARG GATEWAY_BACKUP_TIME
ENV GATEWAY_BACKUP_TIME="05:00"
LABEL env.GATEWAY_BACKUP_TIME="A TimeSpan value representing a time of day, determining when automatic backups are performed."

ARG GATEWAY_BACKUP_DAYS
ENV GATEWAY_BACKUP_DAYS="3"
LABEL env.GATEWAY_BACKUP_DAYS="The number of days daily backups are kept."

ARG GATEWAY_BACKUP_MONTHS
ENV GATEWAY_BACKUP_MONTHS="3"
LABEL env.GATEWAY_BACKUP_MONTHS="The number of months monthly backups are kept."

ARG GATEWAY_BACKUP_YEARS
ENV GATEWAY_BACKUP_YEARS="3"
LABEL env.GATEWAY_BACKUP_YEARS="The number of years yearly backups are kept."

ARG GATEWAY_BACKUP_FOLDER
ENV GATEWAY_BACKUP_FOLDER="/var/lib/IoT Gateway/Backup"
LABEL env.GATEWAY_BACKUP_FOLDER="Optional variable determining the folder backup files are to be stored, if different from the default backup folder."

ARG GATEWAY_KEY_FOLDER
ENV GATEWAY_KEY_FOLDER="/var/lib/IoT Gateway/Backup"
LABEL env.GATEWAY_KEY_FOLDER="Optional variable determining the folder key files are to be stored, if different from the default key folder."

ARG GATEWAY_BACKUP_HOSTS
ENV GATEWAY_BACKUP_HOSTS=""
LABEL env.GATEWAY_BACKUP_HOSTS="A comma-separated list of secondary backup hosts for redundant storage of backup files."

ARG GATEWAY_KEY_HOSTS
ENV GATEWAY_KEY_HOSTS=""
LABEL env.GATEWAY_KEY_HOSTS="A comma-separated list of secondary key hosts for redundant storage of key files."

ARG GATEWAY_DOMAIN_USE
ENV GATEWAY_DOMAIN_USE="false"
LABEL env.GATEWAY_DOMAIN_USE="true or 1 if gateway uses a domain name, false or 0 if not."

ARG GATEWAY_HR_NAME
ENV GATEWAY_HR_NAME=""
LABEL env.GATEWAY_HR_NAME="Default Human-readable name for gateway."

ARG GATEWAY_HR_NAME_LANG
ENV GATEWAY_HR_NAME_LANG=""
LABEL env.GATEWAY_HR_NAME_LANG="Language code (ISO-639-1) of GATEWAY_HR_NAME."

ARG GATEWAY_HR_DESC
ENV GATEWAY_HR_DESC=""
LABEL env.GATEWAY_HR_DESC="Default Human-readable description of gateway."

ARG GATEWAY_HR_DESC_LANG
ENV GATEWAY_HR_DESC_LANG=""
LABEL env.GATEWAY_HR_DESC_LANG="Language code (ISO-639-1) of GATEWAY_HR_DESC."

ARG GATEWAY_HR_NAME_LOC
ENV GATEWAY_HR_NAME_LOC="en"
LABEL env.GATEWAY_HR_NAME_LOC="Comma-separated list of Language Codes (ISO-639-1) for available localizations of the human-readable name for the gateway."

ARG GATEWAY_HR_NAME_en
ENV GATEWAY_HR_NAME_en=""
LABEL env.GATEWAY_HR_NAME_en="Localized Human-readable name for the gateway, where [lang] is replaced by any of the ISO-639-1 language codes available in GATEWAY_HR_NAME_LOC."

ARG GATEWAY_HR_DESC_LOC
ENV GATEWAY_HR_DESC_LOC="en"
LABEL env.GATEWAY_HR_DESC_LOC="Comma-separated list of Language Codes (ISO-639-1) for available localizations of the human-readable description of the gateway."

ARG GATEWAY_HR_DESC_en
ENV GATEWAY_HR_DESC_en=""
LABEL env.GATEWAY_HR_DESC_en="Localized Human-readable description of the gateway, where [lang] is replaced by any of the ISO-639-1 language codes available in GATEWAY_HR_DESC_LOC."

ARG GATEWAY_DOMAIN_NAME
ENV GATEWAY_DOMAIN_NAME=""
LABEL env.GATEWAY_DOMAIN_NAME="Main Domain Name of the gateway."

ARG GATEWAY_DOMAIN_ALT_NAMES
ENV GATEWAY_DOMAIN_ALT_NAMES=""
LABEL env.GATEWAY_DOMAIN_ALT_NAMES="Comma-separated list of alternative domain names for the gateway, if defined."

ARG GATEWAY_DYNDNS
ENV GATEWAY_DYNDNS="false"
LABEL env.GATEWAY_DYNDNS="true or 1 if gateway should use a Dynamic DNS-service, false or 0 if IP-address of Gateway is static."

ARG GATEWAY_ENCRYPTION
ENV GATEWAY_ENCRYPTION="false"
LABEL env.GATEWAY_ENCRYPTION="true or 1 if gateway should use X.509-based encryption (for example TLS over HTTP, HTTPS), false or 0 if encryption is disabled."

ARG GATEWAY_CA_CUSTOM
ENV GATEWAY_CA_CUSTOM="false"
LABEL env.GATEWAY_CA_CUSTOM="true or 1 if gateway should use a custom Certificate Authority (must support ACME), false or 0 if Let’s Encrypt should be used to generate certificates for the gateway."

ARG GATEWAY_ACME_EMAIL
ENV GATEWAY_ACME_EMAIL=""
LABEL env.GATEWAY_ACME_EMAIL="E-mail address for contact person associated with generated certificates."

ARG GATEWAY_ACME_ACCEPT_TOS
ENV GATEWAY_ACME_ACCEPT_TOS="true"
LABEL env.GATEWAY_ACME_ACCEPT_TOS="If Certificate Authority Terms of Services are accepted."

ARG GATEWAY_ACME_KEY
ENV GATEWAY_ACME_KEY="P-384"
LABEL env.GATEWAY_ACME_KEY="Type of key to use in generated certificates: P-384 (default) or P-256 for ECDSA keys on the NIST P-384 or P-256 elliptic curves, or RSA for RSA keys of 4096 bits. ECDSA keys are recommended. Choose RSA only if certificates must also work with older clients."

ARG GATEWAY_DYNDNS_TEMPLATE
ENV GATEWAY_DYNDNS_TEMPLATE=""
LABEL env.GATEWAY_DYNDNS_TEMPLATE="Name of template to use for reporting IP address changes to the Dynamic DNS-service."

ARG GATEWAY_DYNDNS_CHECK
ENV GATEWAY_DYNDNS_CHECK=""
LABEL env.GATEWAY_DYNDNS_CHECK="Script to use to check the current public IP address of the gateway."

ARG GATEWAY_DYNDNS_UPDATE
ENV GATEWAY_DYNDNS_UPDATE=""
LABEL env.GATEWAY_DYNDNS_UPDATE="Script to use to update the current public IP address of the gateway in the Dynamic DNS service."

ARG GATEWAY_DYNDNS_ACCOUNT
ENV GATEWAY_DYNDNS_ACCOUNT=""
LABEL env.GATEWAY_DYNDNS_ACCOUNT="Account of the gateway in the Dynamic DNS service."

ARG GATEWAY_DYNDNS_PASSWORD
ENV GATEWAY_DYNDNS_PASSWORD=""
LABEL env.GATEWAY_DYNDNS_PASSWORD="Password of the Dynamic DNS service account."

ARG GATEWAY_DYNDNS_INTERVAL
ENV GATEWAY_DYNDNS_INTERVAL="300"
LABEL env.GATEWAY_DYNDNS_INTERVAL="Interval (in seconds) for checking if the IP address has changed."

ARG GATEWAY_ACME_DIRECTORY
ENV GATEWAY_ACME_DIRECTORY=""
LABEL env.GATEWAY_ACME_DIRECTORY="URL to the custom ACME directory to use to generate certificates for the gateway if a custom CA has been selected."

ARG GATEWAY_XMPP_HOST
ENV GATEWAY_XMPP_HOST=""
LABEL env.GATEWAY_XMPP_HOST="XMPP broker to connect to."

ARG GATEWAY_XMPP_TRANSPORT
ENV GATEWAY_XMPP_TRANSPORT="C2S"
LABEL env.GATEWAY_XMPP_TRANSPORT="XMPP transport method (a.k.a. binding). Can be C2S (default if variable not available), BOSH (Bidirectional HTTP) or WS (Web-socket)."

ARG GATEWAY_XMPP_PORT
ENV GATEWAY_XMPP_PORT="5222"
LABEL env.GATEWAY_XMPP_PORT="Optional Port number to use when connecting to host. (If C2S binding has been selected.) If not provided, the default port number will be used."

ARG GATEWAY_XMPP_BOSHURL
ENV GATEWAY_XMPP_BOSHURL=""
LABEL env.GATEWAY_XMPP_BOSHURL="URL to use when connecting to host. (If BOSH binding has been selected)."

ARG GATEWAY_XMPP_WSURL
ENV GATEWAY_XMPP_WSURL=""
LABEL env.GATEWAY_XMPP_WSURL="URL to use when connecting to host. (If WS binding has been selected)."

ARG GATEWAY_XMPP_CREATE
ENV GATEWAY_XMPP_CREATE=""
LABEL env.GATEWAY_XMPP_CREATE="If an account is to be created."

ARG GATEWAY_XMPP_CREATE_KEY
ENV GATEWAY_XMPP_CREATE_KEY=""
LABEL env.GATEWAY_XMPP_CREATE_KEY="API-Key to use when creating account, if host is not one of the featured hosts."

ARG GATEWAY_XMPP_CREATE_SECRET
ENV GATEWAY_XMPP_CREATE_SECRET=""
LABEL env.GATEWAY_XMPP_CREATE_SECRET="API-Key secret to use when creating account, if host is not one of the featured hosts."

ARG GATEWAY_XMPP_ACCOUNT
ENV GATEWAY_XMPP_ACCOUNT=""
LABEL env.GATEWAY_XMPP_ACCOUNT="Name of account."

ARG GATEWAY_XMPP_PASSWORD
ENV GATEWAY_XMPP_PASSWORD=""
LABEL env.GATEWAY_XMPP_PASSWORD="Password of account. If creating an account, this variable is optional. If not available, a secure password will be generated."

ARG GATEWAY_XMPP_ACCOUNT_NAME
ENV GATEWAY_XMPP_ACCOUNT_NAME=""
LABEL env.GATEWAY_XMPP_ACCOUNT_NAME="Optional Human-readable name of account."

ARG GATEWAY_XMPP_LOG
ENV GATEWAY_XMPP_LOG="true"
LABEL env.GATEWAY_XMPP_LOG="Optional. true or 1 if gateway should log communication to program data folder, false or 0 if communication should not be logged (default)."

ARG GATEWAY_XMPP_TRUST
ENV GATEWAY_XMPP_TRUST="false"
LABEL env.GATEWAY_XMPP_TRUST="Optional. true or 1 if gateway should trust server certificate, even if it does not validate, false or 0 if server should be distrusted (default)."

ARG GATEWAY_XMPP_OBS_AUTH
ENV GATEWAY_XMPP_OBS_AUTH="false"
LABEL env.GATEWAY_XMPP_OBS_AUTH="Optional. true or 1 if gateway should be allowed to use obsolete and insecure authentication mechanisms, false or 0 if only secure mechanisms should be allowed (default)."

ARG GATEWAY_XMPP_CLEAR_PWD
ENV GATEWAY_XMPP_CLEAR_PWD="false"
LABEL env.GATEWAY_XMPP_CLEAR_PWD="Optional. true or 1 if gateway should store password as-is in the database, false or 0 if only the password hash should be stored (default)."

ARG GATEWAY_ID_USE
ENV GATEWAY_ID_USE="false"
LABEL env.GATEWAY_ID_USE="If a legal identity is to be used by the gateway. If used, the folllowing optional variables can be used to provide information going into the application."

ARG GATEWAY_ID_FIRST
ENV GATEWAY_ID_FIRST=""
LABEL env.GATEWAY_ID_FIRST="First name of legal identity."

ARG GATEWAY_ID_MIDDLE
ENV GATEWAY_ID_MIDDLE=""
LABEL env.GATEWAY_ID_MIDDLE="Middle name of legal identity."

ARG GATEWAY_ID_LAST
ENV GATEWAY_ID_LAST=""
LABEL env.GATEWAY_ID_LAST="Last name of legal identity."

ARG GATEWAY_ID_PNR
ENV GATEWAY_ID_PNR=""
LABEL env.GATEWAY_ID_PNR="Personal number of legal identity."

ARG GATEWAY_ID_ADDR
ENV GATEWAY_ID_ADDR=""
LABEL env.GATEWAY_ID_ADDR="Address (line 1) of legal identity."

ARG GATEWAY_ID_ADDR2
ENV GATEWAY_ID_ADDR2=""
LABEL env.GATEWAY_ID_ADDR2="Address (line 2) of legal identity."

ARG GATEWAY_ID_ZIP
ENV GATEWAY_ID_ZIP=""
LABEL env.GATEWAY_ID_ZIP="Postal code of legal identity."

ARG GATEWAY_ID_AREA
ENV GATEWAY_ID_AREA=""
LABEL env.GATEWAY_ID_AREA="Area of legal identity."

ARG GATEWAY_ID_CITY
ENV GATEWAY_ID_CITY=""
LABEL env.GATEWAY_ID_CITY="City of legal identity."

ARG GATEWAY_ID_REGION
ENV GATEWAY_ID_REGION=""
LABEL env.GATEWAY_ID_REGION="Region of legal identity."

ARG GATEWAY_ID_COUNTRY
ENV GATEWAY_ID_COUNTRY=""
LABEL env.GATEWAY_ID_COUNTRY="Country of legal identity."

ARG GATEWAY_ID_NATIONALITY
ENV GATEWAY_ID_NATIONALITY=""
LABEL env.GATEWAY_ID_NATIONALITY="Nationality of legal identity."

ARG GATEWAY_ID_GENDER
ENV GATEWAY_ID_GENDER=""
LABEL env.GATEWAY_ID_GENDER="Gender of legal identity."

ARG GATEWAY_ID_BDATE
ENV GATEWAY_ID_BDATE=""
LABEL env.GATEWAY_ID_BDATE="Birth Date of legal identity."

ARG GATEWAY_ID_ORGNAME
ENV GATEWAY_ID_ORGNAME=""
LABEL env.GATEWAY_ID_ORGNAME="Organization name of legal identity."

ARG GATEWAY_ID_ORGDEPT
ENV GATEWAY_ID_ORGDEPT=""
LABEL env.GATEWAY_ID_ORGDEPT="Organization department of legal identity."

ARG GATEWAY_ID_ORGROLE
ENV GATEWAY_ID_ORGROLE=""
LABEL env.GATEWAY_ID_ORGROLE="Organization role of legal identity."

ARG GATEWAY_ID_ORGNR
ENV GATEWAY_ID_ORGNR=""
LABEL env.GATEWAY_ID_ORGNR="Organization number of legal identity."

ARG GATEWAY_ID_ORGADDR
ENV GATEWAY_ID_ORGADDR=""
LABEL env.GATEWAY_ID_ORGADDR="Organization address (line 1) of legal identity."

ARG GATEWAY_ID_ORGADDR2
ENV GATEWAY_ID_ORGADDR2=""
LABEL env.GATEWAY_ID_ORGADDR2="Organization address (line 2) of legal identity."

ARG GATEWAY_ID_ORGZIP
ENV GATEWAY_ID_ORGZIP=""
LABEL env.GATEWAY_ID_ORGZIP="Organization postal code of legal identity."

ARG GATEWAY_ID_ORGAREA
ENV GATEWAY_ID_ORGAREA=""
LABEL env.GATEWAY_ID_ORGAREA="Organization area of legal identity."

ARG GATEWAY_ID_ORGCITY
ENV GATEWAY_ID_ORGCITY=""
LABEL env.GATEWAY_ID_ORGCITY="Organization city of legal identity."

ARG GATEWAY_ID_ORGREGION
ENV GATEWAY_ID_ORGREGION=""
LABEL env.GATEWAY_ID_ORGREGION="Organization region of legal identity."

ARG GATEWAY_ID_ORGCOUNTRY
ENV GATEWAY_ID_ORGCOUNTRY=""
LABEL env.GATEWAY_ID_ORGCOUNTRY="Organization country of legal identity."

ARG GATEWAY_ID_ALT
ENV GATEWAY_ID_ALT=""
LABEL env.GATEWAY_ID_ALT="Comma-separated list of alternative fields to send in identity application. Add GATEWAY_ID_ALT_[field] for each."

ARG GATEWAY_ID_PASSWORD
ENV GATEWAY_ID_PASSWORD=""
LABEL env.GATEWAY_ID_PASSWORD="Protect legal identity with this password."

ARG GATEWAY_ROSTER_ADD
ENV GATEWAY_ROSTER_ADD=""
LABEL env.GATEWAY_ROSTER_ADD="Optional Comma-separated list of Bare JIDs to add to the roster."

ARG GATEWAY_ROSTER_SUBSCRIBE
ENV GATEWAY_ROSTER_SUBSCRIBE=""
LABEL env.GATEWAY_ROSTER_SUBSCRIBE="Optional Comma-separated list of Bare JIDs to send presence subscription requests to."

ARG GATEWAY_ROSTER_ACCEPT
ENV GATEWAY_ROSTER_ACCEPT=""
LABEL env.GATEWAY_ROSTER_ACCEPT="Optional Comma-separated list of Bare JIDs to accept presence subscription requests from."

ARG GATEWAY_ROSTER_GROUPS
ENV GATEWAY_ROSTER_GROUPS=""
LABEL env.GATEWAY_ROSTER_GROUPS="Optional Comma-separated list of groups to define."

ARG GATEWAY_THEME_ID
ENV GATEWAY_THEME_ID="WinterDawn"
LABEL env.GATEWAY_THEME_ID="ID of theme to use."

ARG GATEWAY_NOTIFICATION_JIDS
ENV GATEWAY_NOTIFICATION_JIDS=""
LABEL env.GATEWAY_NOTIFICATION_JIDS="JIDs (or e-mail addresses) of operators of gateway."

ARG GATEWAY_NOTIFICATION_URLS
ENV GATEWAY_NOTIFICATION_URLS=""
LABEL env.GATEWAY_NOTIFICATION_URLS="Webhook URLs of operators of gateway."

ARG DOTNET_EnableDiagnostics
ENV DOTNET_EnableDiagnostics="0"
LABEL env.DOTNET_EnableDiagnostics="If .NET diagnostics should be activated."

ARG NEURO_LEDGER_COLLECTION
ENV NEURO_LEDGER_COLLECTION="300"
LABEL env.NEURO_LEDGER_COLLECTION="Collection time in seconds. If not provided, the default value will be used."

ARG NEURO_LEDGER_MAXSIZE
ENV NEURO_LEDGER_MAXSIZE="1048576"
LABEL env.NEURO_LEDGER_MAXSIZE="Maximum size of blocks, in bytes. If not provided, the default value will be used."

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Svc.Linux.manifest", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/createdump", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libclrgc.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libclrjit.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libcoreclr.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libcoreclrtraceptprovider.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libhostfxr.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libhostpolicy.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libmscordaccore.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libmscordbi.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libSystem.Globalization.Native.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libSystem.IO.Compression.Native.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libSystem.Native.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libSystem.Net.Security.Native.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libSystem.Security.Cryptography.Native.OpenSsl.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Bcl.Cryptography.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.CodeAnalysis.CSharp.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.CodeAnalysis.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.CSharp.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Data.SqlClient.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Data.SqlClient.Extensions.Abstractions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Data.SqlClient.Internal.Logging.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Extensions.Caching.Abstractions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Extensions.Caching.Memory.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Extensions.DependencyInjection.Abstractions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Extensions.Logging.Abstractions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Extensions.Options.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Extensions.Primitives.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.IdentityModel.Abstractions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.IdentityModel.JsonWebTokens.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.IdentityModel.Logging.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.IdentityModel.Protocols.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.IdentityModel.Protocols.OpenIdConnect.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.IdentityModel.Tokens.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.SqlServer.Server.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.VisualBasic.Core.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.VisualBasic.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Win32.Primitives.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Microsoft.Win32.Registry.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/mscorlib.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/netstandard.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/WindowsBase.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/DnsClient.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/libSkiaSharp.so", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/MongoDB.Bson.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/MongoDB.Driver.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/MySqlConnector.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Npgsql.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/SharpCompress.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/SkiaSharp.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Snappier.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/ZstdSharp.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.AppContext.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Buffers.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Collections.Concurrent.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Collections.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Collections.Immutable.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Collections.NonGeneric.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Collections.Specialized.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ComponentModel.Annotations.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ComponentModel.DataAnnotations.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ComponentModel.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ComponentModel.EventBasedAsync.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ComponentModel.Primitives.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ComponentModel.TypeConverter.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Configuration.ConfigurationManager.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Configuration.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Console.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Core.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Data.Common.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Data.DataSetExtensions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Data.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Data.Odbc.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Data.OleDb.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.Contracts.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.Debug.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.DiagnosticSource.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.EventLog.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.FileVersionInfo.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.PerformanceCounter.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.Process.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.StackTrace.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.TextWriterTraceListener.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.Tools.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.TraceSource.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Diagnostics.Tracing.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Drawing.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Drawing.Primitives.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Dynamic.Runtime.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Formats.Asn1.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Formats.Tar.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Globalization.Calendars.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Globalization.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Globalization.Extensions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IdentityModel.Tokens.Jwt.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.Compression.Brotli.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.Compression.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.Compression.FileSystem.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.Compression.ZipFile.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.FileSystem.AccessControl.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.FileSystem.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.FileSystem.DriveInfo.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.FileSystem.Primitives.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.FileSystem.Watcher.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.IsolatedStorage.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.MemoryMappedFiles.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.Pipes.AccessControl.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.Pipes.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.IO.UnmanagedMemoryStream.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Linq.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Linq.Expressions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Linq.Parallel.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Linq.Queryable.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Memory.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.Http.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.Http.Json.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.HttpListener.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.Mail.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.NameResolution.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.NetworkInformation.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.Ping.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.Primitives.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.Quic.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.Requests.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.Security.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.ServicePoint.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.Sockets.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.WebClient.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.WebHeaderCollection.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.WebProxy.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.WebSockets.Client.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Net.WebSockets.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Numerics.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Numerics.Vectors.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ObjectModel.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Private.CoreLib.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Private.DataContractSerialization.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Private.Uri.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Private.Xml.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Private.Xml.Linq.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Reflection.DispatchProxy.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Reflection.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Reflection.Emit.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Reflection.Emit.ILGeneration.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Reflection.Emit.Lightweight.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Reflection.Extensions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Reflection.Metadata.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Reflection.Primitives.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Reflection.TypeExtensions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Resources.Reader.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Resources.ResourceManager.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Resources.Writer.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.CompilerServices.Unsafe.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.CompilerServices.VisualC.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.Extensions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.Handles.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.InteropServices.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.InteropServices.JavaScript.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.InteropServices.RuntimeInformation.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.Intrinsics.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.Loader.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.Numerics.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.Serialization.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.Serialization.Formatters.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.Serialization.Json.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.Serialization.Primitives.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Runtime.Serialization.Xml.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.AccessControl.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Claims.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.Algorithms.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.Cng.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.Csp.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.Encoding.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.OpenSsl.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.Pkcs.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.Primitives.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.ProtectedData.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.X509Certificates.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Cryptography.Xml.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Principal.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.Principal.Windows.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Security.SecureString.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ServiceModel.Web.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ServiceProcess.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ServiceProcess.ServiceController.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Text.Encoding.CodePages.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Text.Encoding.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Text.Encoding.Extensions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Text.Encodings.Web.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Text.Json.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Text.RegularExpressions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.AccessControl.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.Channels.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.Overlapped.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.Tasks.Dataflow.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.Tasks.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.Tasks.Extensions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.Tasks.Parallel.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.Thread.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.ThreadPool.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Threading.Timer.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Transactions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Transactions.Local.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.ValueTuple.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Web.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Web.HttpUtility.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Windows.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Xml.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Xml.Linq.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Xml.ReaderWriter.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Xml.Serialization.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Xml.XDocument.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Xml.XmlDocument.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Xml.XmlSerializer.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Xml.XPath.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Xml.XPath.XDocument.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/System.Xml.XPath.XmlDocument.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Asn1.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Asn1.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Asn1.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Dsn.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Dsn.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Dsn.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Emoji.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Emoji.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Emoji.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Emoji.Emoji1.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Emoji.Emoji1.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Emoji.Emoji1.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Html.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Html.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Html.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Images.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Images.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Images.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Consolidation.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Consolidation.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Consolidation.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Contracts.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Contracts.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Contracts.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.GraphViz.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.GraphViz.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.GraphViz.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.JavaScript.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.JavaScript.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.JavaScript.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Latex.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Latex.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Latex.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Layout2D.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Layout2D.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Layout2D.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.PlantUml.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.PlantUml.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.PlantUml.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Web.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Web.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Web.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Wpf.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Wpf.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Wpf.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Xamarin.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Xamarin.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Xamarin.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Xml.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Xml.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Markdown.Xml.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.QR.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.QR.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.QR.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Rss.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Rss.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Rss.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Semantic.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Semantic.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Semantic.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.SystemFiles.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.SystemFiles.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.SystemFiles.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Toon.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Toon.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Toon.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Xml.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Xml.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Xml.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Xsl.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Xsl.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Xsl.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Zip.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Zip.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Content.Zip.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Console.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Console.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Console.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Files.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Files.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Files.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Filter.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Filter.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Filter.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.MQTT.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.MQTT.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.MQTT.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Persistence.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Persistence.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Persistence.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Pipe.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Pipe.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Pipe.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Queue.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Queue.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Queue.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Socket.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Socket.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Socket.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Statistics.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Statistics.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Statistics.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Syslog.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Syslog.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.Syslog.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.WebHook.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.WebHook.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.WebHook.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.WindowsEventLog.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.WindowsEventLog.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.WindowsEventLog.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.XMPP.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.XMPP.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Events.XMPP.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Groups.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Groups.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Groups.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Groups.Metering.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Groups.Metering.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Groups.Metering.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.manifest", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Resources.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Resources.manifest", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Resources.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Resources.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Svc.deps.json", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Svc.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Svc", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Svc.manifest", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Svc.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Svc.runtimeconfig.json", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.IoTGateway.Svc.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Jobs.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Jobs.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Jobs.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Jobs.Metering.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Jobs.Metering.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Jobs.Metering.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Jobs.Script.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Jobs.Script.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Jobs.Script.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Layout.Layout2D.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Layout.Layout2D.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Layout.Layout2D.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Content.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Content.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Content.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Contract.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Contract.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Contract.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Events.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Events.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Events.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Feedback.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Feedback.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Feedback.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Files.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Files.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Files.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Identity.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Identity.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Identity.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Models.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Models.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Models.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Publish.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Publish.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Publish.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Script.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Script.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Script.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Xmpp.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Xmpp.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Mcp.Xmpp.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.Cluster.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.Cluster.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.Cluster.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.CoAP.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.CoAP.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.CoAP.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.DNS.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.DNS.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.DNS.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.E2ee.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.E2ee.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.E2ee.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.Brotli.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.Brotli.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.Brotli.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.JsonRpc.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.JsonRpc.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.JsonRpc.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.Mcp.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.Mcp.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.Mcp.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.OAuth.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.OAuth.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.HTTP.OAuth.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.Modbus.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.Modbus.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.Modbus.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.MQTT.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.MQTT.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.MQTT.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.PeerToPeer.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.PeerToPeer.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.PeerToPeer.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.SASL.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.SASL.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.SASL.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.SMTP.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.SMTP.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.SMTP.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.UPnP.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.UPnP.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.UPnP.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.WHOIS.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.WHOIS.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.WHOIS.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Avatar.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Avatar.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Avatar.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.BOSH.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.BOSH.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.BOSH.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Concentrator.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Concentrator.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Concentrator.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Contracts.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Contracts.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Contracts.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Control.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Control.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Control.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Geo.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Geo.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Geo.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.HTTPX.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.HTTPX.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.HTTPX.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Mail.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Mail.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Mail.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.MUC.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.MUC.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.MUC.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.P2P.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.P2P.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.P2P.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.PEP.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.PEP.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.PEP.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Provisioning.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Provisioning.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Provisioning.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.PubSub.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.PubSub.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.PubSub.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Sensor.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Sensor.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Sensor.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Software.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Software.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Software.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Synchronization.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Synchronization.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.Synchronization.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.WebSocket.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.WebSocket.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Networking.XMPP.WebSocket.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Output.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Output.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Output.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Output.Metering.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Output.Metering.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Output.Metering.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.Files.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.Files.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.Files.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.FullTextSearch.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.FullTextSearch.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.FullTextSearch.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.MongoDB.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.MongoDB.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.MongoDB.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.Queues.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.Queues.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.Queues.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.Serialization.Compiled.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.Serialization.Compiled.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.Serialization.Compiled.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.XmlLedger.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.XmlLedger.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Persistence.XmlLedger.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Processors.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Processors.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Processors.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Processors.Metering.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Processors.Metering.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Processors.Metering.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Reports.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Reports.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Reports.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Reports.Files.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Reports.Files.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Reports.Files.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Cache.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Cache.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Cache.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Collections.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Collections.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Collections.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Console.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Console.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Console.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Counters.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Counters.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Counters.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Geo.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Geo.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Geo.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.HashStore.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.HashStore.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.HashStore.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Inventory.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Inventory.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Inventory.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Inventory.Loader.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Inventory.Loader.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Inventory.Loader.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.IO.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.IO.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.IO.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Language.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Language.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Language.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Profiling.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Profiling.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Profiling.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Queue.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Queue.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Queue.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.ServiceRegistration.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.ServiceRegistration.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.ServiceRegistration.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Settings.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Settings.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Settings.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Statistics.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Statistics.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Statistics.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Temporary.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Temporary.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Temporary.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Text.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Text.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Text.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Threading.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Threading.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Threading.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Threading.Sync.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Threading.Sync.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Threading.Sync.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Timing.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Timing.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Timing.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Transactions.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Transactions.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Runtime.Transactions.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Content.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Content.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Content.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Cryptography.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Cryptography.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Cryptography.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Data.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Data.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Data.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Data.MySQL.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Data.MySQL.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Data.MySQL.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Data.PostgreSQL.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Data.PostgreSQL.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Data.PostgreSQL.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Fractals.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Fractals.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Fractals.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.FullTextSearch.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.FullTextSearch.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.FullTextSearch.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Graphs.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Graphs.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Graphs.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Graphs3D.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Graphs3D.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Graphs3D.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Networking.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Networking.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Networking.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Persistence.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Persistence.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Persistence.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Statistics.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Statistics.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Statistics.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.System.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.System.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.System.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Threading.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Threading.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Threading.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Xml.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Xml.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.Xml.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.XmlDSig.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.XmlDSig.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Script.XmlDSig.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.ACME.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.ACME.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.ACME.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.CallStack.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.CallStack.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.CallStack.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.ChaChaPoly.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.ChaChaPoly.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.ChaChaPoly.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.DTLS.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.DTLS.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.DTLS.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.E2ee.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.E2ee.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.E2ee.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.EllipticCurves.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.EllipticCurves.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.EllipticCurves.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.JWS.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.JWS.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.JWS.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.JWT.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.JWT.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.JWT.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.LoginMonitor.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.LoginMonitor.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.LoginMonitor.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.PKCS.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.PKCS.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.PKCS.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.PQC.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.PQC.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.PQC.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.SHA3.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.SHA3.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.SHA3.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.SPF.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.SPF.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.SPF.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.TOTP.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.TOTP.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.TOTP.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.Users.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.Users.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.Users.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.WAF.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.WAF.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Security.WAF.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.Base.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.Base.manifest", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.Base.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.Base.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.CactusRose.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.CactusRose.manifest", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.CactusRose.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.CactusRose.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.GothicPeacock.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.GothicPeacock.manifest", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.GothicPeacock.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.GothicPeacock.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.Retro64.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.Retro64.manifest", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.Retro64.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.Retro64.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.SpaceGravel.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.SpaceGravel.manifest", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.SpaceGravel.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.SpaceGravel.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.WinterDawn.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.WinterDawn.manifest", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.WinterDawn.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Theme.WinterDawn.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Files.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Files.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Files.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Ieee1451.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Ieee1451.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Ieee1451.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Http.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Http.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Http.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Ip.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Ip.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Ip.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Metering.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Metering.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Metering.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Modbus.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Modbus.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Modbus.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Mqtt.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Mqtt.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Mqtt.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Script.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Script.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Script.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Semantic.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Semantic.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Semantic.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Snmp.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Snmp.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Snmp.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Virtual.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Virtual.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Virtual.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Xmpp.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Xmpp.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.Things.Xmpp.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.WebService.Queue.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.WebService.Queue.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.WebService.Queue.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.WebService.Script.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.WebService.Script.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.WebService.Script.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.WebService.Sparql.dll", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.WebService.Sparql.pdb", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Waher.WebService.Sparql.xml", \
	"IoTGateway/Utilities/Waher.Utility.AnalyzeClock/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.AnalyzeClock", \
	"IoTGateway/Utilities/Waher.Utility.AnalyzeClock/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.AnalyzeClock.dll", \
	"IoTGateway/Utilities/Waher.Utility.AnalyzeClock/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.AnalyzeClock.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.AnalyzeClock/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.AnalyzeClock.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.AnalyzeDB/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.AnalyzeDB", \
	"IoTGateway/Utilities/Waher.Utility.AnalyzeDB/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.AnalyzeDB.dll", \
	"IoTGateway/Utilities/Waher.Utility.AnalyzeDB/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.AnalyzeDB.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.AnalyzeDB/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.AnalyzeDB.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.Asn1ToCSharp/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Asn1ToCSharp", \
	"IoTGateway/Utilities/Waher.Utility.Asn1ToCSharp/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Asn1ToCSharp.dll", \
	"IoTGateway/Utilities/Waher.Utility.Asn1ToCSharp/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Asn1ToCSharp.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.Asn1ToCSharp/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Asn1ToCSharp.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.CodeStat/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.CodeStat", \
	"IoTGateway/Utilities/Waher.Utility.CodeStat/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.CodeStat.dll", \
	"IoTGateway/Utilities/Waher.Utility.CodeStat/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.CodeStat.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.CodeStat/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.CodeStat.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.Csp/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Csp", \
	"IoTGateway/Utilities/Waher.Utility.Csp/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Csp.dll", \
	"IoTGateway/Utilities/Waher.Utility.Csp/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Csp.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.Csp/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Csp.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.DeleteDB/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.DeleteDB", \
	"IoTGateway/Utilities/Waher.Utility.DeleteDB/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.DeleteDB.dll", \
	"IoTGateway/Utilities/Waher.Utility.DeleteDB/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.DeleteDB.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.DeleteDB/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.DeleteDB.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.ExStat/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.ExStat", \
	"IoTGateway/Utilities/Waher.Utility.ExStat/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.ExStat.dll", \
	"IoTGateway/Utilities/Waher.Utility.ExStat/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.ExStat.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.ExStat/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.ExStat.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.Extract/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Extract", \
	"IoTGateway/Utilities/Waher.Utility.Extract/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Extract.dll", \
	"IoTGateway/Utilities/Waher.Utility.Extract/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Extract.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.Extract/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Extract.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.GenManifest/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.GenManifest", \
	"IoTGateway/Utilities/Waher.Utility.GenManifest/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.GenManifest.dll", \
	"IoTGateway/Utilities/Waher.Utility.GenManifest/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.GenManifest.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.GenManifest/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.GenManifest.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.Install/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Install", \
	"IoTGateway/Utilities/Waher.Utility.Install/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Install.dll", \
	"IoTGateway/Utilities/Waher.Utility.Install/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Install.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.Install/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Install.manifest", \
	"IoTGateway/Utilities/Waher.Utility.Install/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Install.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.Markdown/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Markdown", \
	"IoTGateway/Utilities/Waher.Utility.Markdown/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Markdown.dll", \
	"IoTGateway/Utilities/Waher.Utility.Markdown/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Markdown.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.Markdown/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Markdown.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.RegEx/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.RegEx", \
	"IoTGateway/Utilities/Waher.Utility.RegEx/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.RegEx.dll", \
	"IoTGateway/Utilities/Waher.Utility.RegEx/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.RegEx.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.RegEx/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.RegEx.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.RunScript/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.RunScript", \
	"IoTGateway/Utilities/Waher.Utility.RunScript/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.RunScript.dll", \
	"IoTGateway/Utilities/Waher.Utility.RunScript/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.RunScript.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.RunScript/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.RunScript.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.Sign/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Sign", \
	"IoTGateway/Utilities/Waher.Utility.Sign/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Sign.dll", \
	"IoTGateway/Utilities/Waher.Utility.Sign/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Sign.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.Sign/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Sign.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.TextDiff/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.TextDiff", \
	"IoTGateway/Utilities/Waher.Utility.TextDiff/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.TextDiff.dll", \
	"IoTGateway/Utilities/Waher.Utility.TextDiff/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.TextDiff.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.TextDiff/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.TextDiff.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.Transform/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Transform", \
	"IoTGateway/Utilities/Waher.Utility.Transform/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Transform.dll", \
	"IoTGateway/Utilities/Waher.Utility.Transform/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Transform.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.Transform/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Transform.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.Translate/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Translate", \
	"IoTGateway/Utilities/Waher.Utility.Translate/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Translate.dll", \
	"IoTGateway/Utilities/Waher.Utility.Translate/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Translate.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.Translate/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Translate.runtimeconfig.json", \
	"IoTGateway/Utilities/Waher.Utility.Upload/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Upload", \
	"IoTGateway/Utilities/Waher.Utility.Upload/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Upload.dll", \
	"IoTGateway/Utilities/Waher.Utility.Upload/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Upload.deps.json", \
	"IoTGateway/Utilities/Waher.Utility.Upload/bin/Release/PublishOutputLinux/linux-x64/Waher.Utility.Upload.runtimeconfig.json", \
	"IoTGateway/Waher.IoTGateway.Svc/Gateway.config", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Waher.Service.NeuroLedger.manifest", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Waher.Networking.XMPP.NeuroLedger.dll", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Waher.Persistence.NeuroLedger.dll", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Waher.Service.NeuroLedger.dll", \
	"/opt/IoTGateway/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/Gateway.config", \
	"/var/lib/temp/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/400.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/401.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/403.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/411.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/410.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/409.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/408.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/407.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/406.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/405.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/404.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/402.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/417.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/416.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/415.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/414.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/413.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/412.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/422.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/429.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/428.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/426.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/425.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/424.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/423.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/421.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/431.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/451.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/500.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/501.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/508.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/507.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/506.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/505.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/504.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/502.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/503.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/511.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/510.md", \
	"/var/lib/temp/Default/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/400.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/401.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/403.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/411.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/410.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/409.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/408.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/407.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/406.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/405.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/404.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/402.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/417.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/416.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/415.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/414.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/413.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/412.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/422.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/429.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/428.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/426.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/425.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/424.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/423.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/421.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/431.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/451.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/500.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/501.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/508.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/507.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/506.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/505.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/504.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/502.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/503.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/511.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Default/510.md", \
	"/opt/IoTGateway/Default/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Graphics/Emoji1.zip", \
	"/var/lib/temp/Graphics/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Graphics/Emoji1.zip", \
	"/opt/IoTGateway/Graphics/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/CHANGES.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/highlight.pack.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/LICENSE", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/README.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/README.ru.md", \
	"/var/lib/temp/Highlight/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/CHANGES.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/highlight.pack.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/LICENSE", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/README.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/README.ru.md", \
	"/opt/IoTGateway/Highlight/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/an-old-hope.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/arduino-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/arta.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/ascetic.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-cave-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-cave-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-dune-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-dune-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-estuary-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-estuary-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-forest-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-forest-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-heath-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-heath-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-lakeside-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-lakeside-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-plateau-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-plateau-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-savanna-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-savanna-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-seaside-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-seaside-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-sulphurpool-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-sulphurpool-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atom-one-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atom-one-dark-reasonable.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atom-one-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/brown-paper.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/brown-papersq.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/codepen-embed.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/color-brewer.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/darcula.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/default.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/docco.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/dracula.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/far.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/foundation.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/github.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/github-gist.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/gml.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/googlecode.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/gradient-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/grayscale.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/gruvbox-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/gruvbox-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/hopscotch.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/hybrid.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/idea.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/ir-black.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/isbl-editor-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/isbl-editor-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/kimbie.dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/kimbie.light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/lightfair.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/lioshi.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/magula.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/mono-blue.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/monokai.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/monokai-sublime.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/night-owl.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/nnfx.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/nnfx-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/nord.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/obsidian.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/ocean.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/paraiso-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/paraiso-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/pojoaque.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/pojoaque.jpg", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/purebasic.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/qtcreator_dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/qtcreator_light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/railscasts.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/rainbow.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/routeros.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/school-book.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/school-book.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/shades-of-purple.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/solarized-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/solarized-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/srcery.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/sunburst.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/tomorrow.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/tomorrow-night.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/tomorrow-night-blue.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/tomorrow-night-bright.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/tomorrow-night-eighties.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/vs.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/vs2015.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/xcode.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/xt256.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/zenburn.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/a11y-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/a11y-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/agate.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/androidstudio.css", \
	"/var/lib/temp/Highlight/styles/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/an-old-hope.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/arduino-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/arta.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/ascetic.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-cave-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-cave-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-dune-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-dune-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-estuary-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-estuary-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-forest-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-forest-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-heath-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-heath-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-lakeside-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-lakeside-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-plateau-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-plateau-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-savanna-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-savanna-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-seaside-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-seaside-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-sulphurpool-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atelier-sulphurpool-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atom-one-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atom-one-dark-reasonable.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/atom-one-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/brown-paper.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/brown-papersq.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/codepen-embed.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/color-brewer.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/darcula.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/default.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/docco.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/dracula.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/far.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/foundation.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/github.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/github-gist.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/gml.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/googlecode.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/gradient-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/grayscale.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/gruvbox-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/gruvbox-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/hopscotch.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/hybrid.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/idea.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/ir-black.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/isbl-editor-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/isbl-editor-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/kimbie.dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/kimbie.light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/lightfair.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/lioshi.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/magula.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/mono-blue.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/monokai.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/monokai-sublime.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/night-owl.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/nnfx.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/nnfx-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/nord.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/obsidian.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/ocean.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/paraiso-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/paraiso-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/pojoaque.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/pojoaque.jpg", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/purebasic.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/qtcreator_dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/qtcreator_light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/railscasts.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/rainbow.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/routeros.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/school-book.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/school-book.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/shades-of-purple.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/solarized-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/solarized-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/srcery.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/sunburst.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/tomorrow.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/tomorrow-night.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/tomorrow-night-blue.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/tomorrow-night-bright.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/tomorrow-night-eighties.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/vs.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/vs2015.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/xcode.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/xt256.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/zenburn.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/a11y-dark.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/a11y-light.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/agate.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Highlight/styles/androidstudio.css", \
	"/opt/IoTGateway/Highlight/styles/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Reports/Counters/BillableCounters.rpx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Reports/Counters/CompareCounters.rpx", \
	"/var/lib/temp/Reports/Counters/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Reports/Counters/BillableCounters.rpx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Reports/Counters/CompareCounters.rpx", \
	"/opt/IoTGateway/Reports/Counters/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Reports/Files/CompareFolders.rpx", \
	"/var/lib/temp/Reports/Files/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Reports/Files/CompareFolders.rpx", \
	"/opt/IoTGateway/Reports/Files/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Admin.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Admin.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/AdminDropdown.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/AdminDropdownComponent.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/AlertPopup.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/ConfirmPopup.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Copyright.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Emojis.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Entities.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Events.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/favicon.ico", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphStore.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphStore.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphStore.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/Index.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Login.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Login.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/LoginMethod.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Markdown.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownEditor.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownEditor.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownEditor.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GlobalComponents.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Master.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MasterOAuth.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Prompt.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Prompt.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PromptPopup.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/ProposeContract.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/ProposeContract.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/RemoteEndpoint.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/RemoteEndpoint.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/RemoteEndpointClear.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/RemoteEndpoints.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/robots.txt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Script.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/ScriptColors.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Security.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sha3.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/SignatureRequest.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/SignatureRequest.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Smileys.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sparql.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sparql.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sparql.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Starting.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/TargetBlank.js", \
	"/var/lib/temp/Root/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Admin.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Admin.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/AdminDropdown.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/AdminDropdownComponent.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/AlertPopup.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/ConfirmPopup.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Copyright.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Emojis.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Entities.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Events.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/favicon.ico", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphStore.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphStore.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphStore.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/Index.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Login.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Login.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/LoginMethod.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Markdown.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownEditor.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownEditor.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownEditor.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GlobalComponents.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Master.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MasterOAuth.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Prompt.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Prompt.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PromptPopup.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/ProposeContract.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/ProposeContract.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/RemoteEndpoint.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/RemoteEndpoint.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/RemoteEndpointClear.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/RemoteEndpoints.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/robots.txt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Script.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/ScriptColors.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Security.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sha3.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/SignatureRequest.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/SignatureRequest.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Smileys.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sparql.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sparql.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sparql.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Starting.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/TargetBlank.js", \
	"/opt/IoTGateway/Root/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Audio/glass_ping-Go445-1207030150.mp3", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Audio/glass_ping-Go445-1207030150.wav", \
	"/var/lib/temp/Root/Audio/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Audio/glass_ping-Go445-1207030150.mp3", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Audio/glass_ping-Go445-1207030150.wav", \
	"/opt/IoTGateway/Root/Audio/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Controls/SimpleTable.script", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Controls/SimpleTree.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Controls/SimpleTree.js", \
	"/var/lib/temp/Root/Controls/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Controls/SimpleTable.script", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Controls/SimpleTree.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Controls/SimpleTree.js", \
	"/opt/IoTGateway/Root/Controls/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphVizLab/GraphVizLab.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphVizLab/GraphVizLab.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphVizLab/GraphVizLabGraph.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphVizLab/GraphVizLab.css", \
	"/var/lib/temp/Root/GraphVizLab/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphVizLab/GraphVizLab.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphVizLab/GraphVizLab.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphVizLab/GraphVizLabGraph.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphVizLab/GraphVizLab.css", \
	"/opt/IoTGateway/Root/GraphVizLab/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphVizLab/Examples/Network.dot", \
	"/var/lib/temp/Root/GraphVizLab/Examples/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/GraphVizLab/Examples/Network.dot", \
	"/opt/IoTGateway/Root/GraphVizLab/Examples/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/ArrowUp.svg", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/GraphVizExample.gv", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/Layout2DExample.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/logo-WaherDataAB-200x39.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/logo-WaherDataAB-300x58.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/logo-WaherDataAB-400x77.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/logo-WaherDataAB-500x97.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/PlantUmlExample.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/quick-login-login-icon.svg", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/user-password-login-icon.svg", \
	"/var/lib/temp/Root/Images/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/ArrowUp.svg", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/GraphVizExample.gv", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/Layout2DExample.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/logo-WaherDataAB-200x39.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/logo-WaherDataAB-300x58.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/logo-WaherDataAB-400x77.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/logo-WaherDataAB-500x97.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/PlantUmlExample.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/quick-login-login-icon.svg", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Images/user-password-login-icon.svg", \
	"/opt/IoTGateway/Root/Images/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLab.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLab.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabHtml.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabJavaScript.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabLaTeXArticle.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabLaTeXBook.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabLaTeXReport.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabLaTeXStandalone.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabMarkdown.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabSmartContract.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabText.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabXamarinForms.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabXaml.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabXml.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLab.css", \
	"/var/lib/temp/Root/MarkdownLab/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLab.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLab.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabHtml.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabJavaScript.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabLaTeXArticle.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabLaTeXBook.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabLaTeXReport.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabLaTeXStandalone.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabMarkdown.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabSmartContract.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabText.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabXamarinForms.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabXaml.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLabXml.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/MarkdownLab/MarkdownLab.css", \
	"/opt/IoTGateway/Root/MarkdownLab/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/PlantUmlLab.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/PlantUmlLab.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/PlantUmlLabGraph.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/PlantUmlLab.css", \
	"/var/lib/temp/Root/PlantUmlLab/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/PlantUmlLab.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/PlantUmlLab.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/PlantUmlLabGraph.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/PlantUmlLab.css", \
	"/opt/IoTGateway/Root/PlantUmlLab/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Entity.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Gantt.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/JSON.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/MindMap.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Network.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Object.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Salt.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Sequence.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/State.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Timing.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Use Case.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Work.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/YAML.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Activity.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Archimate.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Class.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Component.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Deployment.uml", \
	"/var/lib/temp/Root/PlantUmlLab/Examples/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Entity.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Gantt.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/JSON.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/MindMap.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Network.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Object.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Salt.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Sequence.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/State.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Timing.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Use Case.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Work.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/YAML.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Activity.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Archimate.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Class.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Component.uml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/PlantUmlLab/Examples/Deployment.uml", \
	"/opt/IoTGateway/Root/PlantUmlLab/Examples/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/AttachId.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Backup.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Backup.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/ChangePassword.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Config.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Database.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Database.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Domain.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Domain.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/EditFavIcon.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/EditRobots.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/ExpandPrivilege.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Introduction.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/LegalIdentities.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/LegalIdentity.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/LegalIdentity.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Master.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Next.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Notification.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Notification.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Restore.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Restore.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Role.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Roles.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Roles.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Roles.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Roster.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Roster.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/RosterItems.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Theme.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Theme.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/User.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Users.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Users.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Users.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/XMPP.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/XMPP.md", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/Settings/Ledger.js", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/Settings/Ledger.md", \
	"/var/lib/temp/Root/Settings/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/AttachId.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Backup.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Backup.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/ChangePassword.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Config.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Database.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Database.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Domain.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Domain.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/EditFavIcon.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/EditRobots.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/ExpandPrivilege.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Introduction.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/LegalIdentities.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/LegalIdentity.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/LegalIdentity.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Master.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Next.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Notification.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Notification.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Restore.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Restore.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Role.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Roles.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Roles.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Roles.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Roster.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Roster.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/RosterItems.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Theme.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Theme.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/User.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Users.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Users.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Users.ws", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/XMPP.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/XMPP.md", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/Settings/Ledger.js", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/Settings/Ledger.md", \
	"/opt/IoTGateway/Root/Settings/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Database/MongoDB.md", \
	"/var/lib/temp/Root/Settings/Database/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/Database/MongoDB.md", \
	"/opt/IoTGateway/Root/Settings/Database/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/Backups.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/EventLogs.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/LocalDatabase.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/LocalSensorsAndDevices.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/NetworkIdentity.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/WebPages.md", \
	"/var/lib/temp/Root/Settings/PersonalData/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/Backups.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/EventLogs.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/LocalDatabase.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/LocalSensorsAndDevices.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/NetworkIdentity.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Settings/PersonalData/WebPages.md", \
	"/opt/IoTGateway/Root/Settings/PersonalData/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/Database.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/EventLog.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/EventLog.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/EventLog.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/Sniffer.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/Sniffer.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/Sniffer.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/XMPP.md", \
	"/var/lib/temp/Root/Sniffers/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/Database.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/EventLog.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/EventLog.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/EventLog.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/Sniffer.css", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/Sniffer.js", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/Sniffer.md", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Sniffers/XMPP.md", \
	"/opt/IoTGateway/Root/Sniffers/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Templates/Repeat.md", \
	"/var/lib/temp/Root/Templates/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Templates/Repeat.md", \
	"/opt/IoTGateway/Root/Templates/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/Base/Base.cssx", \
	"/var/lib/temp/Root/Themes/Base/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/Base/Base.cssx", \
	"/opt/IoTGateway/Root/Themes/Base/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRoseBanner1400x425.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRoseBanner1900x500.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRoseBanner2000x600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose800x800.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose800x800Dimmed.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose1600x1600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose1600x1600Dimmed.png", \
	"/var/lib/temp/Root/Themes/CactusRose/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRoseBanner1400x425.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRoseBanner1900x500.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRoseBanner2000x600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose800x800.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose800x800Dimmed.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose1600x1600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/CactusRose/CactusRose1600x1600Dimmed.png", \
	"/opt/IoTGateway/Root/Themes/CactusRose/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacockBanner1400x425.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacockBanner1900x500.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacockBanner2000x600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock800x800.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock800x800Dimmed.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock1600x1600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock1600x1600Dimmed.png", \
	"/var/lib/temp/Root/Themes/GothicPeacock/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacockBanner1400x425.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacockBanner1900x500.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacockBanner2000x600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock800x800.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock800x800Dimmed.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock1600x1600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/GothicPeacock/GothicPeacock1600x1600Dimmed.png", \
	"/opt/IoTGateway/Root/Themes/GothicPeacock/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/Retro64/Retro64.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/Retro64/Retro64.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/Retro64/Retro64.xml", \
	"/var/lib/temp/Root/Themes/Retro64/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/Retro64/Retro64.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/Retro64/Retro64.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/Retro64/Retro64.xml", \
	"/opt/IoTGateway/Root/Themes/Retro64/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/SpaceGravel/SpaceGravel.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/SpaceGravel/SpaceGravel.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/SpaceGravel/SpaceGravel.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/SpaceGravel/SpaceGravel800x800.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/SpaceGravel/SpaceGravel1600x1600.png", \
	"/var/lib/temp/Root/Themes/SpaceGravel/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/SpaceGravel/SpaceGravel.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/SpaceGravel/SpaceGravel.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/SpaceGravel/SpaceGravel.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/SpaceGravel/SpaceGravel800x800.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/SpaceGravel/SpaceGravel1600x1600.png", \
	"/opt/IoTGateway/Root/Themes/SpaceGravel/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawnBanner1400x425.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawnBanner1900x500.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawnBanner2000x600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn800x800.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn800x800Dimmed.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn1600x1600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn1600x1600Dimmed.png", \
	"/var/lib/temp/Root/Themes/WinterDawn/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn.cssx", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn.xml", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawnBanner1400x425.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawnBanner1900x500.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawnBanner2000x600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn800x800.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn800x800Dimmed.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn1600x1600.png", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Themes/WinterDawn/WinterDawn1600x1600Dimmed.png", \
	"/opt/IoTGateway/Root/Themes/WinterDawn/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Video/small.3gp", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Video/small.flv", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Video/small.mp4", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Video/small.ogv", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Video/small.webm", \
	"/var/lib/temp/Root/Video/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Video/small.3gp", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Video/small.flv", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Video/small.mp4", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Video/small.ogv", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Root/Video/small.webm", \
	"/opt/IoTGateway/Root/Video/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/ClockStatXmlToCsv.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/ClockStatXmlToHtml.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/ClockStatXmlToTsv.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/ContractToMarkdown.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/DbStatXmlToHtml.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/EventXmlToHtml.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/SnifferXmlToHtml.xslt", \
	"/var/lib/temp/Transforms/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/ClockStatXmlToCsv.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/ClockStatXmlToHtml.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/ClockStatXmlToTsv.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/ContractToMarkdown.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/DbStatXmlToHtml.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/EventXmlToHtml.xslt", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Transforms/SnifferXmlToHtml.xslt", \
	"/opt/IoTGateway/Transforms/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Groups.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Groups.Metering.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.IoTGateway.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.IoTGateway.es.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Jobs.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Jobs.Metering.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Jobs.Script.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Networking.XMPP.Concentrator.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Networking.XMPP.Contracts.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Output.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Output.Metering.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Processors.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Processors.Metering.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Reports.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Reports.Files.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Files.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Ieee1451.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Http.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.IP.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Metering.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Modbus.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Mqtt.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Script.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Semantic.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Snmp.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Virtual.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Xmpp.en.lng", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Language/Waher.Service.NeuroLedger.en.lng", \
	"/var/lib/temp/Language/"]

COPY [ \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Groups.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Groups.Metering.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.IoTGateway.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.IoTGateway.es.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Jobs.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Jobs.Metering.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Jobs.Script.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Networking.XMPP.Concentrator.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Networking.XMPP.Contracts.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Output.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Output.Metering.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Processors.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Processors.Metering.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Reports.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Reports.Files.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Files.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Ieee1451.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Http.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.IP.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Metering.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Modbus.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Mqtt.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Script.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Semantic.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Snmp.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Virtual.en.lng", \
	"IoTGateway/Waher.IoTGateway.Svc/bin/Release/PublishOutputLinux/Language/Waher.Things.Xmpp.en.lng", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Language/Waher.Service.NeuroLedger.en.lng", \
	"/opt/IoTGateway/Language/"]

COPY [ \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Contracts/BlockSubscription.xml", \
	"/var/lib/temp/Contracts/"]

COPY [ \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Contracts/BlockSubscription.xml", \
	"/opt/IoTGateway/Contracts/"]

COPY [ \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/Blocks.md", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/Contracts.xsd", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandCollection.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandCreator.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandYear.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandMonth.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandDay.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandHour.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/Statistics.md", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/Synchronize.js", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/Synchronize.md", \
	"/var/lib/temp/Root/NL/"]

COPY [ \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/Blocks.md", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/Contracts.xsd", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandCollection.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandCreator.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandYear.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandMonth.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandDay.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/ExpandHour.ws", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/Statistics.md", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/Synchronize.js", \
	"Neuro-Ledger/Waher.Service.NeuroLedger/bin/Release/netstandard2.1/Root/NL/Synchronize.md", \
	"/opt/IoTGateway/Root/NL/"]

RUN ["cp", "-ru", "/var/lib/temp/.", "/var/lib/IoT Gateway"]

RUN ["rm", "-rf", "/var/lib/temp/"]

RUN ["sh", "-c", "apt-get update && apt-get install -y --no-install-recommends libfontconfig1 fonts-dejavu-core && rm -rf /var/lib/apt/lists/*"]

RUN ["chmod", "+x", "/opt/IoTGateway/Waher.IoTGateway.Svc", "/opt/IoTGateway/Waher.Utility.AnalyzeClock", "/opt/IoTGateway/Waher.Utility.AnalyzeDB", "/opt/IoTGateway/Waher.Utility.Asn1ToCSharp", "/opt/IoTGateway/Waher.Utility.CodeStat", "/opt/IoTGateway/Waher.Utility.Csp", "/opt/IoTGateway/Waher.Utility.DeleteDB", "/opt/IoTGateway/Waher.Utility.ExStat", "/opt/IoTGateway/Waher.Utility.Extract", "/opt/IoTGateway/Waher.Utility.GenManifest", "/opt/IoTGateway/Waher.Utility.Install", "/opt/IoTGateway/Waher.Utility.Markdown", "/opt/IoTGateway/Waher.Utility.RegEx", "/opt/IoTGateway/Waher.Utility.RunScript", "/opt/IoTGateway/Waher.Utility.Sign", "/opt/IoTGateway/Waher.Utility.TextDiff", "/opt/IoTGateway/Waher.Utility.Transform", "/opt/IoTGateway/Waher.Utility.Translate", "/opt/IoTGateway/Waher.Utility.Upload"]

RUN ["/opt/IoTGateway/Waher.Utility.Install", "-m", "/opt/IoTGateway/Waher.Service.NeuroLedger.manifest", "-d", "/var/lib/IoT Gateway", "-s", "/opt/IoTGateway/Waher.IoTGateway.Svc", "-i"]

ENTRYPOINT ["/opt/IoTGateway/Waher.IoTGateway.Svc", "-console"]

