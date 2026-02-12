#Pull the base image
FROM node:24.13.0-alpine

#set the work directory
WORKDIR /usr/app

#Copy app dependencies
COPY ./package*.json ./

#Install app dependencies
RUN npm install

#Copy app source code from host to container
COPY . .

#Expose the port the app runs on
EXPOSE 5173

#Start the app
CMD ["npm", "run", "dev", "--", "--host"]  
