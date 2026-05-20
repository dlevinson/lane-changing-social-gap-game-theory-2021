setwd("E:/Rcode")
library(ggplot2)
library(readxl)
data_V <- read_excel("validation.xlsx")
attach(data_V)
model_Mobs <- glm(Mobs~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = "binomial")
model_Tobs <- glm(Tobs~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = "binomial")
model_Muo <- glm(Muo~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = "binomial")
model_Tuo <- glm(Tuo~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = "binomial")
model_Mso <- glm(Mso~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = "binomial")
model_Tso <- glm(Tso~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = "binomial")
#model_Mobs <- glm(Mobs~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = binomial(link = "probit"))
#model_Tobs <- glm(Tobs~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = binomial(link = "probit"))
#model_Muo <- glm(Muo~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = binomial(link = "probit"))
#model_Tuo <- glm(Tuo~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = binomial(link = "probit"))
#model_Mso <- glm(Mso~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = binomial(link = "probit"))
#model_Tso <- glm(Tso~ A11 + A12 + A21 + A22 + B11 + B12 + B21 + B22, data=data_V, family = binomial(link = "probit"))
p_Mobs <- predict(model_Mobs, type = 'response')
p_Muo <- predict(model_Muo, type = 'response')
p_Mso <- predict(model_Mso, type = 'response')
p_Tobs <-predict(model_Tobs, type = 'response')
p_Tuo <- predict(model_Tuo, type = 'response')
p_Tso <- predict(model_Tso, type = 'response')
Plot_pMobs <- as.data.frame(cbind("Observation",p_Mobs))
names(Plot_pMobs)[names(Plot_pMobs) == "p_Mobs"] <- "p"
Plot_pMuo <- as.data.frame(cbind("User_optimal",p_Muo))
names(Plot_pMuo)[names(Plot_pMuo) == "p_Muo"] <- "p"
Plot_pMso <- as.data.frame(cbind("Social_optimal",p_Mso))
names(Plot_pMso)[names(Plot_pMso) == "p_Mso"] <- "p"
Plot_pTobs <- as.data.frame(cbind("Observation",p_Tobs))
names(Plot_pTobs)[names(Plot_pTobs) == "p_Tobs"] <- "p"
Plot_pTuo <- as.data.frame(cbind("User_optimal",p_Tuo))
names(Plot_pTuo)[names(Plot_pTuo) == "p_Tuo"] <- "p"
Plot_pTso <- as.data.frame(cbind("Social_optimal",p_Tso))
names(Plot_pTso)[names(Plot_pTso) == "p_Tso"] <- "p"
#Plot_pM <- rbind(Plot_pMobs,Plot_pMuo, Plot_pMso)
#Plot_pT <- rbind(Plot_pTobs,Plot_pTuo, Plot_pTso)
Plot_pM <- rbind(Plot_pMobs,Plot_pMuo)
Plot_pT <- rbind(Plot_pTobs,Plot_pTuo)
Plot_pM$p <- as.numeric(as.character(Plot_pM$p))
Plot_pT$p <- as.numeric(as.character(Plot_pT$p))
names(Plot_pM)[names(Plot_pM) == "V1"] <- "Merging_cars"
names(Plot_pT)[names(Plot_pT) == "V1"] <- "Through_cars"

mu_M <- as.data.frame(cbind(unique(Plot_pM$Merging_cars), c(mean(Plot_pM$p[1:744]), mean(Plot_pM$p[745:1488]))))
names(mu_M)[names(mu_M) == "V1"] <- "Merging_cars"
names(mu_M)[names(mu_M) == "V2"] <- "p_mean"
mu_M$Merging_cars[mu_M$Merging_cars == 1] <- "Observation"
mu_M$Merging_cars[mu_M$Merging_cars == 2] <- "User_optimal"
#mu_M$Merging_cars[mu_M$Merging_cars == 3] <- "Social_optimal"
mu_M$Merging_cars <- factor(mu_M$Merging_cars)
mu_T <- as.data.frame(cbind(unique(Plot_pT$Through_cars), c(mean(Plot_pT$p[1:744]), mean(Plot_pT$p[745:1488]))))
names(mu_T)[names(mu_T) == "V1"] <- "Through_cars"
names(mu_T)[names(mu_T) == "V2"] <- "p_mean"
mu_T$Through_cars[mu_T$Through_cars == 1] <- "Observation"
mu_T$Through_cars[mu_T$Through_cars == 2] <- "User_optimal"
#mu_T$Through_cars[mu_T$Through_cars == 3] <- "Social_optimal"
mu_T$Through_cars <- factor(mu_T$Through_cars)


m <- ggplot(Plot_pM, aes(x=p, color=Merging_cars, fill=Merging_cars)) +
  geom_histogram(aes(y=..density../40), position="identity", alpha=0.5, binwidth=0.025)+
  geom_density(aes(y=..scaled..),alpha=0.6)+
  geom_vline(data=mu_M, aes(xintercept=p_mean, color=Merging_cars),
             linetype="dashed", size=1)+
  scale_color_manual(values=c("#999999", "#E69F00", "#56B4E9"))+
  scale_fill_manual(values=c("#999999", "#E69F00", "#56B4E9"))+
  labs(title="Probability distribution plot",x="Probability", y = "Density")+
  theme(text = element_text(size = 25),axis.line = element_line(colour = 'black', size = 0.5),
        axis.ticks = element_line(colour = "black", size = 0.5))



t <- ggplot(Plot_pT, aes(x=p, color=Through_cars, fill=Through_cars)) +
  geom_histogram(aes(y=..density../40), position="identity", alpha=0.5, binwidth=0.025)+
  geom_density(aes(y=..scaled..),alpha=0.6)+
  geom_vline(data=mu_T, aes(xintercept=p_mean, color=Through_cars),
             linetype="dashed", size=1)+
  scale_color_manual(values=c("#999999", "#E69F00", "#56B4E9"))+
  scale_fill_manual(values=c("#999999", "#E69F00", "#56B4E9"))+
  labs(title="Probability distribution plot",x="Probability", y = "Density")+
  theme(text = element_text(size = 25),axis.line = element_line(colour = 'black', size = 0.5),
        axis.ticks = element_line(colour = "black", size = 0.5))
m

ggsave(m, filename = "dist_mcars.pdf", device = cairo_pdf, 
       width = 11.69, height = 8.27)
ggsave(t, filename = "dist_tcars.pdf", device = cairo_pdf, 
       width = 11.69, height = 8.27)

