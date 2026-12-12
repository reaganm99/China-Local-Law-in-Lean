import Std

/-
《北京市实施《中华人民共和国国防教育法》办法》 · 2007年7月27日通过，2007年9月15日起施行
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
-/

namespace LocalLaw.«北京市».«国防教育实施»

/- 原文
第二十五条 市和区、县人民政府应当统筹国防教育基地的规划、建设和管理。

国防教育基地应当对有组织的中小学生免费开放，在全民国防教育日向社会免费开放。
-/

-- 只判断第二款的免费开放义务。organizedSchoolPupils 表示有组织的中小学生。
@[reducible]
def freeAdmissionRequired (organizedSchoolPupils educationDay : Bool) : Prop :=
  organizedSchoolPupils = true ∨ educationDay = true

theorem educationDayTriggersFreeAdmission (organizedSchoolPupils : Bool) :
    freeAdmissionRequired organizedSchoolPupils true := Or.inr rfl

example : freeAdmissionRequired true false := by decide
example : freeAdmissionRequired false true := by decide
example : ¬ freeAdmissionRequired false false := by decide

end LocalLaw.«北京市».«国防教育实施»
