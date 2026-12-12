import Std

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
湖州市人民代表大会常务委员会 · 索引公布日 2022-06-06，施行日 2022-06-20
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市太湖溇港世界灌溉工程遗产保护条例»

/- 原文
第十四条　市、区县人民政府应当根据太湖溇港遗产保护利用专项规划组织修复受损的太湖溇港遗产，维护太湖溇港遗产的灌、排、引、降、蓄、泄、调、分、运等功能。
-/

/- 规划与修复职责。市、区县政府应根据专项规划组织修复受损遗产。 -/
def repairDuty (damage covered : Bool) : Bool := damage && covered

theorem repairDutyRequiresDamage (covered : Bool) : repairDuty false covered = false := by
  rfl

example : repairDuty true true = true := rfl
example : repairDuty true false = false := rfl

/- 原文
第二十条　市、区县人民政府应当对保护太湖溇港遗产做出突出贡献的单位和个人给予褒扬激励。
-/

/- 政府褒扬激励。单位或个人保护遗产并作出突出贡献时，适用政府褒扬激励。 -/
inductive RecognitionRecipient where
  | organization | individual

def recognitionDue (_ : RecognitionRecipient) (contributionToProtection outstanding : Bool) : Bool :=
  contributionToProtection && outstanding

theorem recognitionForBothRecipients (recipient : RecognitionRecipient) :
    recognitionDue recipient true true = true := rfl

example : recognitionDue .organization true true = true := rfl
example : recognitionDue .individual true false = false := rfl

end LocalLaw.«浙江省».«湖州市».«湖州市太湖溇港世界灌溉工程遗产保护条例»
