import Std

/- 《浙江省爱国卫生促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
-/

namespace LocalLaw.«浙江省».«本级».«浙江省爱国卫生促进条例»

/- 原文
第十一条　国家机关、社会组织、企业事业单位、居民委员会、村民委员会应当根据实际情况，设立爱国卫生工作组织或者确定工作人员，做好本单位、本区域的爱国卫生工作。
-/

/- 第十一条列明单位的爱国卫生工作组织和人员安排。国家机关、社会组织、企业事业单位、居民委员会和村民委员会根据实际情况，可以通过设立工作组织或者确定工作人员满足组织人员安排要求 -/
inductive HealthWorkUnit where
  | stateOrgan | socialOrganization | enterpriseOrPublicInstitution
  | residentsCommittee | villagersCommittee | other

def listedHealthWorkUnit : HealthWorkUnit → Bool
  | .other => false
  | _ => true

def healthStaffingCompliant (unit : HealthWorkUnit) (organization staff : Bool) : Bool :=
  !listedHealthWorkUnit unit || organization || staff

theorem patrioticHealthStaffingAlternatives {unit : HealthWorkUnit}
    (listed : listedHealthWorkUnit unit = true) (organization staff : Bool) :
    healthStaffingCompliant unit organization staff = true ↔
      organization = true ∨ staff = true := by
  simp [healthStaffingCompliant, listed, Bool.or_eq_true]

example : healthStaffingCompliant .residentsCommittee false true = true := by decide
example : healthStaffingCompliant .villagersCommittee true false = true := by decide
example : healthStaffingCompliant .stateOrgan false false = false := by decide

/- 原文
第三十三条　公民应当学习健康知识和技能，养成健康文明的生活方式，遵守卫生行为规范和公共环境卫生规定，不得在公共场所有随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、包装物，乱倒垃圾、粪便、污水等影响公共环境卫生的行为。
公民饲养宠物应当遵守有关管理规定，防止宠物伤害他人、影响他人生活、污染公共环境，并做好宠物的疫病防控。
-/

/- 第三十三条第一款列举的公共环境卫生禁止行为。公民在公共场所不得实施该款列举的随地吐痰或便溺、乱扔指定物品及乱倒指定废弃物等行为 -/
inductive PublicSanitationConduct where
  | spittingOrRelievingInappropriately
  | litteringListedItems
  | dumpingListedWaste
  | unclassified

def listedSanitationConduct : PublicSanitationConduct → Bool
  | .unclassified => false
  | _ => true

def fallsUnderListedPublicSanitationBan (publicPlace : Bool)
    (conduct : PublicSanitationConduct) : Bool :=
  publicPlace && listedSanitationConduct conduct

theorem listedPublicSanitationOffenseConditions (publicPlace : Bool)
    (conduct : PublicSanitationConduct) :
    fallsUnderListedPublicSanitationBan publicPlace conduct = true ↔
      publicPlace = true ∧ listedSanitationConduct conduct = true := by
  simp [fallsUnderListedPublicSanitationBan, Bool.and_eq_true]

example : fallsUnderListedPublicSanitationBan true .litteringListedItems = true := by decide
example : fallsUnderListedPublicSanitationBan false .dumpingListedWaste = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省爱国卫生促进条例»
