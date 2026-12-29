FROM alpine:3.25.1

RUN apk add --no-cache curl jq bash

COPY run.sh /
COPY display_state.jq /
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
