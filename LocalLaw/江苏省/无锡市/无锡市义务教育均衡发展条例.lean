import Std

/- 《无锡市义务教育均衡发展条例》
无锡市人民代表大会常务委员会 · 索引公布日 2014-01-16，施行日 2014-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市义务教育均衡发展条例»

/- 原文
第十一条　市、县级市、区人民政府应当根据残疾适龄儿童、少年的数量和分布状况，按照国家和省有关规定设置特殊教育学校（班），保障残疾适龄儿童、少年接受并完成义务教育。
具有接受普通教育能力的残疾适龄儿童、少年可以就读特殊教育学校（班），或者在普通学校随班就读；学校不得拒收。
-/

/- 第二款关于就读选择及不得拒收的规定。具有接受普通教育能力的残疾适龄儿童、少年可就读特殊教育学校（班）或在普通学校随班就读 -/
inductive SchoolingOption where
  | specialEducation
  | ordinaryClass

def schoolingOptionProtected
    (isSchoolAge hasDisability canReceiveOrdinaryEducation : Bool) :
    SchoolingOption → Bool
  | .specialEducation => isSchoolAge && hasDisability && canReceiveOrdinaryEducation
  | .ordinaryClass => isSchoolAge && hasDisability && canReceiveOrdinaryEducation

theorem bothSchoolingOptionsProtected :
    schoolingOptionProtected true true true .specialEducation = true ∧
    schoolingOptionProtected true true true .ordinaryClass = true := by decide

example : schoolingOptionProtected true true true .ordinaryClass = true := by decide
example : schoolingOptionProtected false true true .ordinaryClass = false := by decide
example : schoolingOptionProtected true true false .specialEducation = false := by decide

/- 原文
第十二条　县级市、区人民政府应当保障来锡人员随行子女平等接受义务教育的权利。
符合条件的来锡人员随行子女在居住地接受义务教育，由其父母或者其他监护人按照规定向居住地县级市、区教育行政部门申请就读，县级市、区教育行政部门应当统筹安排，以公办学校为主接收入学。
-/

/- 第二款的入学申请路径。符合条件的来锡人员随行子女由父母或其他监护人按规定向居住地县级市、区教育行政部门申请就读，由该部门统筹安排 -/
inductive ApplicantRole where
  | parent
  | otherGuardian
  | otherPerson

def applicationRoute (eligibleAccompanyingChild followsProcedure
    isEducationDepartmentForResidence : Bool) : ApplicantRole → Bool
  | .parent | .otherGuardian =>
      eligibleAccompanyingChild && followsProcedure && isEducationDepartmentForResidence
  | .otherPerson => false

theorem otherGuardianMayUseLocalApplicationRoute :
    applicationRoute true true true .otherGuardian = true := by decide

example : applicationRoute true true true .parent = true := by decide
example : applicationRoute true true false .parent = false := by decide
example : applicationRoute true true true .otherPerson = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市义务教育均衡发展条例»
