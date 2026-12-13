import Std

/- 《昆明滇池国家旅游度假区条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127c799ab0873
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
-/

namespace LocalLaw.«云南省».«昆明市».«昆明滇池国家旅游度假区条例»

/- 原文
第二条　度假区是经国务院批准设立，以发展旅游、度假及其相关产业为主的特定区域。
-/

/- 度假区的设立和主要产业。度假区经国务院批准设立，以旅游、度假及相关产业为主。 -/
def designatedResort (stateCouncilApproval relevantIndustriesPredominate : Bool) : Bool :=
  stateCouncilApproval && relevantIndustriesPredominate

theorem stateCouncilApprovalRequired (industries : Bool) :
    designatedResort false industries = false := rfl

example : designatedResort true true = true := by decide
example : designatedResort true false = false := by decide

/- 原文
第三条　本条例适用于度假区内从事与本条例相关活动的单位和个人。
-/

/- 度假区条例的适用主体和活动。在度假区内从事与条例相关活动的单位和个人适用本条例。 -/
inductive Actor where
  | unit | individual

def resortOrdinanceApplies (actor : Actor) (inside relevantActivity : Bool) : Bool :=
  match actor with
  | .unit => inside && relevantActivity
  | .individual => inside && relevantActivity

theorem activityOutsideResortExcluded (actor : Actor) (relevant : Bool) :
    resortOrdinanceApplies actor false relevant = false := by cases actor <;> rfl

example : resortOrdinanceApplies .unit true true = true := by decide
example : resortOrdinanceApplies .individual true true = true := by decide
example : resortOrdinanceApplies .individual true false = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明滇池国家旅游度假区条例»
