import Std

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
浙江省人民代表大会常务委员会 · 索引公布日 2023-11-24，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
-/

namespace LocalLaw.«浙江省».«本级».«浙江省人民代表大会代表建议、批评和意见办理的规定»

/- 原文
第十三条　代表建议、批评和意见应当按照规定格式撰写，通过代表建议、批评和意见数字化应用系统提交。代表提出的建议、批评和意见还应当同时提交由代表本人签名的纸质件。
-/

/- 代表建议提交的形式。按规定格式撰写，经数字化应用系统提交，同时提交本人签名的纸质件 -/
def validSubmission (requiredFormat digitalFiled signedPaperFiled : Bool) : Bool :=
  requiredFormat && digitalFiled && signedPaperFiled

theorem digitalFilingDoesNotReplaceSignedPaper :
    validSubmission true true false = false := by
  decide

example : validSubmission true true true = true := by decide
example : validSubmission true false true = false := by decide

/- 原文
第二十条　代表建议、批评和意见需要两个以上单位办理的，由有关单位会同办理或者分别办理。
对会同办理的代表建议、批评和意见，交办时应当确定主办单位和协办单位，由主办单位会同协办单位共同研究办理。
-/

/- 多单位办理的交办安排。需要两个以上单位办理时，可以会同办理或分别办理。会同办理须明确主办和协办单位 -/
def validMultiUnitAssignment
    (unitCount : Nat) (joint leadDesignated supportDesignated : Bool) : Bool :=
  decide (2 ≤ unitCount) && (!joint || (leadDesignated && supportDesignated))

theorem jointHandlingAlsoRequiresSupportingUnit (unitCount : Nat) :
    validMultiUnitAssignment unitCount true true false = false := by
  simp [validMultiUnitAssignment]

example : validMultiUnitAssignment 2 true true true = true := by decide
example : validMultiUnitAssignment 2 false false false = true := by decide
example : validMultiUnitAssignment 2 true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省人民代表大会代表建议、批评和意见办理的规定»
