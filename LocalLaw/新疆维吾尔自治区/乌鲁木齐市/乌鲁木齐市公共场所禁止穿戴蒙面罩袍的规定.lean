import Std

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281f2bd86095
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定»

/- 原文
第七条　街道办事处（管委会）、乡镇人民政府应当以社区和村委会为单位，做好公共场所禁止穿戴蒙面罩袍的管理工作；社区居民委员会、村民委员会做好宣传和说服教育工作。
-/

/- 基层主体职责分工。街道办事处、管委会及乡镇人民政府以社区和村委会为单位做好管理，居民委员会和村民委员会负责宣传和说服教育。 -/
inductive Body where
  | subdistrict | managementCommittee | township | residentsCommittee | villageCommittee
inductive Duty where
  | localAdministration | publicityAndEducation
  deriving DecidableEq

def assignedDuty : Body → Duty
  | .subdistrict | .managementCommittee | .township => .localAdministration
  | .residentsCommittee | .villageCommittee => .publicityAndEducation

theorem townshipAndVillageRolesDiffer :
    assignedDuty .township ≠ assignedDuty .villageCommittee := by decide

example : assignedDuty .managementCommittee = .localAdministration := by decide
example : assignedDuty .residentsCommittee ≠ .localAdministration := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定»
