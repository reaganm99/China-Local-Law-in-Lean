import Std

/- 《浙江省家庭教育促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
-/

namespace LocalLaw.«浙江省».«本级».«浙江省家庭教育促进条例»

/- 原文
第三十一条　父母或者其他监护人不履行家庭教育义务，放任未成年人有违纪、违法或者其他严重不良行为的，相关单位或者组织应当予以劝诫、批评教育。公安机关接到报案后应当依法及时处理。
-/

/- 第一句的劝诫和批评教育。监护人未履行家庭教育义务，并放任未成年人发生三类行为中的任一类时，相关单位或者组织负有劝诫和批评教育义务 -/
def mustAdmonishAndEducate (omittedDuty tolerated disciplinaryViolation unlawful seriousMisconduct : Bool) : Bool :=
  omittedDuty && tolerated && (disciplinaryViolation || unlawful || seriousMisconduct)

theorem admonitionRequiresBothGuardianConditions
    (omittedDuty tolerated disciplinaryViolation unlawful seriousMisconduct : Bool)
    (triggered : mustAdmonishAndEducate omittedDuty tolerated disciplinaryViolation unlawful seriousMisconduct = true) :
    omittedDuty = true ∧ tolerated = true := by
  unfold mustAdmonishAndEducate at triggered
  have conditions := (Bool.and_eq_true_iff.mp triggered).1
  exact Bool.and_eq_true_iff.mp conditions

example : mustAdmonishAndEducate true true false false true = true := by decide
example : mustAdmonishAndEducate true false false true false = false := by decide

/- 原文
第三十四条　负有家庭教育工作职责的各级人民政府及其相关部门、人民团体有以下情形之一的，其上级机关或者主管单位应当责令改正；情节严重的，对直接负责的主管人员和其他责任人员依法给予处分：
（一）不履行家庭教育工作职责；
（二）截留、挤占、挪用或者虚报家庭教育工作经费；
（三）其他滥用职权、玩忽职守或者徇私舞弊的行为。
-/

/- 责令改正与严重情节处分。对列明的责任主体，任一类违规触发责令改正；同时达到情节严重时依法处分直接负责人员和其他责任人员 -/
def mustOrderCorrection (coveredBody neglectedDuty mishandledFunds otherMisconduct : Bool) : Bool :=
  coveredBody && (neglectedDuty || mishandledFunds || otherMisconduct)

def mustDisciplineResponsiblePersonnel
    (coveredBody neglectedDuty mishandledFunds otherMisconduct serious : Bool) : Bool :=
  mustOrderCorrection coveredBody neglectedDuty mishandledFunds otherMisconduct && serious

theorem disciplineEntailsCorrection (coveredBody neglectedDuty mishandledFunds otherMisconduct serious : Bool)
    (triggered : mustDisciplineResponsiblePersonnel coveredBody neglectedDuty mishandledFunds otherMisconduct serious = true) :
    mustOrderCorrection coveredBody neglectedDuty mishandledFunds otherMisconduct = true := by
  exact (Bool.and_eq_true_iff.mp triggered).1

example : mustDisciplineResponsiblePersonnel true false true false true = true := by decide
example : mustDisciplineResponsiblePersonnel true false true false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省家庭教育促进条例»
