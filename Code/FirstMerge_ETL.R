
"""
Merging tour and lead volume into 
"""

library(tidyverse)
library(magrittr)

child <- read_csv("RawData/dim_child.csv")

## School info, Age ranges
school <- read_csv("RawData/dim_School.csv")


enroll <- read_csv("RawData/fact_BillableEnrollment.csv") %>% 
  filter(Source == "LCW")

leadMeet <- read_csv("RawData/MKTG_LeadsMeetings.csv")

## how many people that are leads take tours
## How many people that enorlled took tours vs. not


# Look into lag correlations

#---------------------#
#--- LeadsMeetings ---#
#---------------------#

with(leadMeet %>% group_by(LeadID) %>% summarize(activated = sum(LeadActivated)), table(activated))


#---------------------------#
#--- Billable Enrollment ---#
#---------------------------#




