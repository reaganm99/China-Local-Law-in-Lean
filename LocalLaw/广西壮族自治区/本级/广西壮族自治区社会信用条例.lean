import Std

/- 《广西壮族自治区社会信用条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2023-03-28，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区社会信用条例»

/- 原文
第二十一条　下列信息除法律、法规明确规定外，不得纳入公共信用信息补充目录：
（一）涉及商业秘密、个人隐私的信息，以及涉及未成年人、不具备完全民事行为能力的自然人的信息；
（二）涉及信访、献血、退役军人管理等的个人信息；
（三）不存在情节严重或者主观恶意等情形的涉及拖欠物业服务费、不文明养犬等个人信息。
有关机关根据监察机关通报的情况，对行贿人作出行政处罚和资格资质限制等处理，拟纳入公共信用信息的，应当征求有关监察机关的意见。
-/

/- 补充目录禁入。明确法律法规例外之外，秘密隐私等、特定个人信息、以及无严重情节或主观恶意等情形的物业欠费及不文明养犬等个人信息不得纳入。 -/
def supplementaryDirectoryBar (expressException sensitiveOrProtectedPerson designatedPersonalInfo
    coveredMinorMisconduct seriousOrMaliciousOrSimilar : Bool) : Bool :=
  !expressException && (sensitiveOrProtectedPerson || designatedPersonalInfo ||
    (coveredMinorMisconduct && !seriousOrMaliciousOrSimilar))

theorem expressExceptionOverridesSupplementaryBar (sensitive designated misconduct aggravation : Bool) :
    supplementaryDirectoryBar true sensitive designated misconduct aggravation = false := rfl

example : supplementaryDirectoryBar false false false true false = true := by decide
example : supplementaryDirectoryBar false false false true true = false := by decide

/- 原文
第七十二条　信用服务机构及其从业人员违反本条例规定，对信用主体信用状况作出虚假评价的，由县级以上人民政府发展改革部门或者有关主管部门按照管理权限责令改正，对单位处五万元以上十万元以下罚款，情节严重的，处十万元以上二十万元以下罚款；对负有直接责任的工作人员处一万元以上三万元以下罚款，情节严重的，处三万元以上十万元以下罚款；有违法所得的，没收违法所得；损害信用主体合法权益的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
-/

/- 虚假评价罚款。区分单位与负有直接责任的工作人员，并按情节严重与否分别设置罚款区间，金额单位为元。 -/
inductive FalseEvaluationFineSubject where
  | institution
  | directlyResponsibleWorker

def falseEvaluationFineBounds (subject : FalseEvaluationFineSubject) (serious : Bool) : Nat × Nat :=
  match subject, serious with
  | .institution, false => (50000, 100000)
  | .institution, true => (100000, 200000)
  | .directlyResponsibleWorker, false => (10000, 30000)
  | .directlyResponsibleWorker, true => (30000, 100000)

def falseEvaluationFineWithinBounds (subject : FalseEvaluationFineSubject) (serious : Bool)
    (amount : Nat) : Bool :=
  let (minimum, maximum) := falseEvaluationFineBounds subject serious
  decide (minimum ≤ amount ∧ amount ≤ maximum)

theorem seriousInstitutionFineBounds (amount : Nat) :
    falseEvaluationFineWithinBounds .institution true amount =
      decide (100000 ≤ amount ∧ amount ≤ 200000) := rfl

example : falseEvaluationFineWithinBounds .directlyResponsibleWorker true 30000 = true := by decide
example : falseEvaluationFineWithinBounds .institution true 99999 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区社会信用条例»
