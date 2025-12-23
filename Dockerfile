FROM apache/nifi:2.7.2

USER root

# Copy NARs into extensions folder
# COPY nifi-snowflake-services-api-nar-2.7.2.nar /opt/nifi/nifi-current/extensions/
# COPY nifi-snowflake-services-nar-2.7.2.nar /opt/nifi/nifi-current/extensions/
# COPY nifi-snowflake-processors-nar-2.7.2.nar /opt/nifi/nifi-current/extensions/
# COPY snowflake-jdbc-3.28.0.jar /opt/nifi/nifi-current/extensions/

COPY nifi-snowflake-services-api-nar-2.7.2.nar /opt/nifi/nifi-current/lib/
COPY nifi-snowflake-services-nar-2.7.2.nar /opt/nifi/nifi-current/lib/
COPY nifi-snowflake-processors-nar-2.7.2.nar /opt/nifi/nifi-current/lib/
COPY snowflake-jdbc-3.28.0.jar /opt/nifi/nifi-current/lib/

#snowflake privatekey
COPY rsa_key.p8 /opt/nifi/nifi-current/conf/rsa_key.p8

RUN chown -R nifi:nifi /opt/nifi/nifi-current/extensions/
RUN chown -R nifi:nifi /opt/nifi/nifi-current/conf/


USER nifi

EXPOSE 8443
