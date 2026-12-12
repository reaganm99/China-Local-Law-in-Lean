import Std

/- 《河北省公安机关警务辅助人员管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
-/

namespace LocalLaw.«河北省».«本级».«河北省公安机关警务辅助人员管理条例»

/- 原文
第二十一条　人民警察的配偶、直系血亲、三代以内旁系血亲以及近姻亲，除另有规定外，不得被招聘到该人民警察同一部门，或者有直接管理、直接利害关系的岗位。
-/

/- 辅警招聘回避。以法定亲属、同一部门或直接管理或直接利害关系、另有规定与否判断本条招聘限制。 -/
def restrictedAuxiliaryHiring
    (listedRelative sameDepartment directManagement directInterest exceptionApplies : Bool) : Bool :=
  listedRelative && (sameDepartment || directManagement || directInterest) && !exceptionApplies

theorem relativeInSameDepartmentRestricted (directManagement directInterest : Bool) :
    restrictedAuxiliaryHiring true true directManagement directInterest false = true := rfl

example : restrictedAuxiliaryHiring true false true false false = true := by decide
example : restrictedAuxiliaryHiring true true false false true = false := by decide

/- 原文
第二十二条　招聘辅警时，同等条件下优先聘用公安烈士和因公牺牲公安机关人民警察的配偶子女、退役军人、退出国家综合性消防救援队伍的救援人员、见义勇为英雄模范和先进个人、警察类或者政法类院校毕业生、具有岗位所需专业资质或者专门技能的人员以及国家规定的其他应当优先聘用人员。
-/

/- 同等条件下优先聘用。编码退役军人或具备岗位所需专业资质或专门技能的优先聘用条件。 -/
def priorityForListedQualifications (equalConditions veteran jobQualification specialSkill : Bool) : Bool :=
  equalConditions && (veteran || jobQualification || specialSkill)

theorem priorityRequiresEqualConditions (veteran jobQualification specialSkill : Bool) :
    priorityForListedQualifications false veteran jobQualification specialSkill = false := rfl

example : priorityForListedQualifications true false true false = true := by decide
example : priorityForListedQualifications true false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省公安机关警务辅助人员管理条例»
