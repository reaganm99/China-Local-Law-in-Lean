import Std

/-
《北京市实施《中华人民共和国残疾人保障法》办法》 · 1994年7月22日通过，2011年11月18日修订，2019年5月30日修正
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
-/

namespace LocalLaw.«北京市».«残疾人保障»

/- 原文
第十一条  申请残疾评定的人员应当按照本市有关规定到户籍所在地居民委员会或者村民委员会领取残疾评定申请表，并到区卫生健康部门会同残疾人联合会确定的医疗机构进行医学诊断；区残疾评定委员会根据医学诊断结果作出残疾评定结论。申请残疾评定人员对区残疾评定委员会作出的残疾评定结论有异议的，可以向市残疾评定委员会申请复查。经评定符合国务院规定的残疾标准的人员，由区残疾人联合会核发残疾人证。

居民委员会、村民委员会、有关医疗机构及残疾人联合会应当为残疾人申请残疾评定提供便利和服务。

残疾人凭残疾人证享受国家和本市规定的相关福利待遇。
-/

-- 限于本市残疾评定申请人；仅判断复查申请和发证两个环节。
def assessmentOutcomes (objects meetsStandard : Bool) : Bool × Bool :=
  (objects, meetsStandard)

theorem objectionAndCertificationHaveSeparateConditions (meetsStandard : Bool) :
    assessmentOutcomes true meetsStandard = (true, meetsStandard) := rfl

example : assessmentOutcomes true true = (true, true) := by decide
example : assessmentOutcomes true false ≠ (true, true) := by decide
example : assessmentOutcomes false true ≠ (true, true) := by decide

/- 原文
第二十六条  普通高级中等学校、中等职业学校和高等院校应当按照国家和本市有关规定，允许符合条件的残疾人报考，对达到录取标准的，必须录取，不得拒收。

普通高级中等学校、中等职业学校和高等院校应当通过随班就读或者附设的特殊教育班，对残疾人实施文化教育和职业教育。

高级中等以上特殊教育机构应当根据残疾人特点开展职业教育。
-/

-- 限于原文列举的学校和残疾人报考，条件及录取标准依国家和本市规定认定。
def admissionOutcomes (eligibleToApply meetsAdmissionStandard : Bool) : Bool × Bool :=
  (eligibleToApply, eligibleToApply && meetsAdmissionStandard)

theorem qualifiedApplicantMustBeAdmitted (meetsAdmissionStandard : Bool) :
    admissionOutcomes true meetsAdmissionStandard = (true, meetsAdmissionStandard) := rfl

example : admissionOutcomes true true = (true, true) := by decide
example : admissionOutcomes true false = (true, false) := by decide
example : admissionOutcomes true false ≠ (true, true) := by decide

/- 原文
第四十三条  机关、团体、企业事业单位应当支持、鼓励、组织本单位残疾人参加文化、体育、娱乐活动。残疾人参加区级以上组织的文艺、体育活动，所在单位应当支持，保证其工资和福利待遇不受影响；无工作单位的，由组织单位给予适当补助。
-/

-- 仅判断第二句的活动保障；活动类型和组织层级由调用方认定。
inductive ActivitySupport where
  | outsideSpecificRule | preservePayAndBenefits | organizerSubsidy
  deriving DecidableEq

def activitySupport (organizedAtDistrictLevelOrAbove hasWorkUnit : Bool) : ActivitySupport :=
  if organizedAtDistrictLevelOrAbove then
    if hasWorkUnit then .preservePayAndBenefits else .organizerSubsidy
  else .outsideSpecificRule

theorem supportDependsOnWorkUnit (hasWorkUnit : Bool) :
    activitySupport true hasWorkUnit = .organizerSubsidy ↔ hasWorkUnit = false := by
  cases hasWorkUnit <;> decide

example : activitySupport true false = .organizerSubsidy := by decide
example : activitySupport true true ≠ .organizerSubsidy := by decide
example : activitySupport false false = .outsideSpecificRule := by decide

end LocalLaw.«北京市».«残疾人保障»
