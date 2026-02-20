#FROM instruction defines the base image
FROM ubuntu:24.04
#LABEL instruction used to provide metadata
LABEL org.opencontainers.image.author="Indreshwar"
LABEL org.opencontainers.image.project="Petclinic"
#RUN instruction excutes the command during the image building
RUN apt update &&\
    apt install openjdk-17-jdk -y
#ADD instruction is used to copy files from local orweb into dockerimage
ADD https://spc-reference.s3.ap-south-1.amazonaws.com/spring-petclinic-3.3.0-SNAPSHOT.jar /spring-petclinic-3.3.0-SNAPSHOT.jar
#EXPOSE instruction publishes the port on whihc the application can be accessed
EXPOSE 8080
#CMD excutes the command while creating the container
CMD ["java","-jar","spring-petclinic-3.3.0-SNAPSHOT.jar"]
