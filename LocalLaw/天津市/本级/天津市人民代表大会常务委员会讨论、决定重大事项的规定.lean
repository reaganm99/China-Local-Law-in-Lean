import Std

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
天津市人民代表大会常务委员会 · 索引公布日 2018-07-25，施行日 2018-07-25
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
-/

namespace LocalLaw.«天津市».«天津市人民代表大会常务委员会讨论、决定重大事项的规定»

/- 原文
第十条　提请市人大常委会讨论、决定重大事项的议案，应当在常委会会议举行的十五日以前提出。法律法规另有规定的，从其规定。
提请市人大常委会讨论、决定重大事项的议案，应当包括以下内容：
（一）基本情况；
（二）必要性、可行性说明；
（三）法律、法规和政策依据；
（四）需要解决的主要问题和解决方案；
（五）其他有关资料。
-/

/- 第十条第一款一般提出期限与第二款议案内容。法律法规另有期限规定时，由外部给出按该规定判断的结果。通常期限按距会议至少十五日判断。议案内容需同时具备五项。 -/
structure ProposalMaterials where
  background : Bool
  necessityAndFeasibility : Bool
  legalAndPolicyBasis : Bool
  issuesAndSolutions : Bool
  otherRelevantMaterials : Bool

def materialsComplete (materials : ProposalMaterials) : Bool :=
  materials.background && materials.necessityAndFeasibility &&
    materials.legalAndPolicyBasis && materials.issuesAndSolutions &&
    materials.otherRelevantMaterials

def meetsSubmissionRequirements
    (daysBeforeMeeting : Nat) (specialDeadlineMet : Option Bool)
    (materials : ProposalMaterials) : Bool :=
  specialDeadlineMet.getD (decide (15 ≤ daysBeforeMeeting)) &&
    materialsComplete materials

theorem ordinarySubmissionWithCompleteMaterials
    (daysBeforeMeeting : Nat) (materials : ProposalMaterials)
    (complete : materialsComplete materials = true) :
    meetsSubmissionRequirements daysBeforeMeeting none materials = true ↔
      15 ≤ daysBeforeMeeting := by
  simp [meetsSubmissionRequirements, complete]

example : meetsSubmissionRequirements 15 none ⟨true, true, true, true, true⟩ = true := by decide
example : meetsSubmissionRequirements 14 none ⟨true, true, true, true, true⟩ = false := by decide
example : meetsSubmissionRequirements 10 (some true) ⟨true, true, true, true, true⟩ = true := by decide
example : meetsSubmissionRequirements 20 none ⟨true, true, true, false, true⟩ = false := by decide

end LocalLaw.«天津市».«天津市人民代表大会常务委员会讨论、决定重大事项的规定»
