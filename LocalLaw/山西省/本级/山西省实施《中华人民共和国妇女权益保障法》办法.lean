import Std

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2025-09-24，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国妇女权益保障法》办法»

/- 原文
第七条　发展和改革、教育、公安、民政、司法、财政、人力资源和社会保障、农业农村、卫生健康、市场监督管理、医疗保障、统计、网信等有关部门，应当在各自职责范围内做好妇女权益保障工作。
-/

/- 有关部门的职责范围。有关部门应在各自职责范围内做好妇女权益保障工作，以部门适用性和事项职责归属界定本条义务。 -/
def departmentalProtectionDuty (isRelevantDepartment withinCompetence : Bool) : Bool :=
  isRelevantDepartment && withinCompetence

theorem departmentDutyRequiresCompetence (relevant : Bool) :
    departmentalProtectionDuty relevant false = false := by
  cases relevant <;> rfl

example : departmentalProtectionDuty true true = true := by decide
example : departmentalProtectionDuty true false = false := by decide
example : departmentalProtectionDuty false true = false := by decide

/- 原文
第二十一条　禁止诋毁、侮辱大龄未婚女性，禁止歧视、虐待生育女婴或者残疾婴儿的妇女以及不育妇女。
-/

/- 禁止针对规定对象的侵害。对大龄未婚女性禁止诋毁、侮辱，对生育女婴或残疾婴儿的妇女及不育妇女禁止歧视、虐待。 -/
def prohibitedTreatment (olderUnmarried gaveBirthToGirl gaveBirthToDisabledInfant
    infertile defames insults discriminates abuses : Bool) : Bool :=
  (olderUnmarried && (defames || insults)) ||
    ((gaveBirthToGirl || gaveBirthToDisabledInfant || infertile) &&
      (discriminates || abuses))

theorem discriminationAgainstInfertileWomanProhibited (older girl disabled : Bool) :
    prohibitedTreatment older girl disabled true false false true false = true := by
  cases older <;> cases girl <;> cases disabled <;> rfl

example : prohibitedTreatment true false false false false true false false = true := by decide
example : prohibitedTreatment false true false false false false false true = true := by decide
example : prohibitedTreatment true false false false false false true false = false := by decide
example : prohibitedTreatment false true false false true false false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国妇女权益保障法》办法»
