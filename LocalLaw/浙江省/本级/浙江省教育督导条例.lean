import Std

/- 《浙江省教育督导条例》
浙江省人民代表大会常务委员会 · 索引公布日 2019-05-31，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
-/

namespace LocalLaw.«浙江省».«本级».«浙江省教育督导条例»

/- 原文
第二十条　督学有下列情形的，应当向教育督导机构申请回避：
（一）与被督导单位主要负责人存在近亲属关系的；
（二）配偶、父母或者子女在被督导单位就业或者就读的；
（三）系被督导单位工作人员或者从被督导单位离职不满三年的；
（四）可能影响客观公正实施教育督导其他情形的。
被督导单位发现督学存在前款规定情形的，应当向教育督导机构提出回避申请。
教育督导机构收到回避申请或者主动发现督学存在前款规定情形的，应当决定回避。
-/

/- 督学的申请回避义务。近亲属、特定亲属就业或就读、任职或离职未满三年、公正性受影响风险中任一项触发义务。 -/
def mustRequestRecusal
    (closeRelativeOfHead familyWorksOrStudies currentlyEmployed : Bool)
    (completedYearsSinceLeaving : Option Nat) (otherFairnessRisk : Bool) : Bool :=
  closeRelativeOfHead || familyWorksOrStudies || currentlyEmployed ||
    (completedYearsSinceLeaving.any (fun years => years < 3)) || otherFairnessRisk

theorem threeYearsAloneDoesNotRequireRecusal :
    mustRequestRecusal false false false (some 3) false = false := by decide

example : mustRequestRecusal false false false (some 2) false = true := by decide
example : mustRequestRecusal false false false none false = false := by decide
example : mustRequestRecusal false true false (some 3) false = true := by decide

/- 原文
第二十八条　被督导单位对督导意见拒不整改或者整改不力的，教育督导机构应当给予通报批评，并向有关人民政府或者主管部门提出责任追究的建议；有关人民政府或者主管部门应当依法作出处分。
-/

/- 拒不整改或整改不力时教育督导机构的措施。拒不整改或整改不力时，同时触发通报批评和向有关人民政府或者主管部门提出追责建议。 -/
structure CorrectionResponse where
  publicCriticism : Bool
  recommendAccountability : Bool
  deriving DecidableEq

def correctionResponse (refusedCorrection ineffectiveCorrection : Bool) : CorrectionResponse :=
  let triggered := refusedCorrection || ineffectiveCorrection
  ⟨triggered, triggered⟩

theorem ineffectiveCorrectionTriggersBothMeasures :
    correctionResponse false true = ⟨true, true⟩ := by decide

example : correctionResponse true false = ⟨true, true⟩ := by decide
example : correctionResponse false false = ⟨false, false⟩ := by decide

end LocalLaw.«浙江省».«本级».«浙江省教育督导条例»
