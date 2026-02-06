library(dplyr)
library(openxlsx)

d2023<-read.xlsx("./2023_V2_population_1_year_lgaSZ_nigeria.xlsx")
d2024<-read.xlsx("./2024_V2_population_1_year_lgaSZ_nigeria.xlsx")


d2023<-d2023 %>% select(-mtotal,-ftotal,-ttotal) %>% 
  mutate(
  mtot=rowSums(select(.,starts_with("m"))),
  ftot=rowSums(select(.,starts_with("f"))),
  ttot=mtot+ftot,
  t0=m0+f0
) %>% select(statename,ttot,t0) %>% group_by(statename) %>% reframe(ttot=sum(ttot),t0=sum(t0))

d2024$m11<-as.numeric(d2024$m11)
d2024$m14<-as.numeric(d2024$m14)
d2024<-d2024  %>% select(-mtotal,-ftotal,-ttotal,-m6_11,-f6_11,-m12_14,-f12_14) %>% 
  mutate(
    mtot=rowSums(select(.,starts_with("m"))),
    ftot=rowSums(select(.,starts_with("f"))),
    ttot=mtot+ftot,
    t0=m0+f0
  ) %>% select(statename,ttot,t0) %>% group_by(statename) %>% reframe(ttot=sum(ttot),t0=sum(t0))




d2023 %>% group_by(statename) %>% reframe(m0=sum(m0),f0=sum(f0)) %>% mutate(t0=m0+f0)
d2024 %>% group_by(statename) %>% reframe(m0=sum(m0),f0=sum(f0)) %>% mutate(t0=m0+f0)
