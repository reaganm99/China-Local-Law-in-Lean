import Std

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
厦门市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-08-04
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市人民代表大会代表建议、批评和意见办理办法»

/- 原文
第二十三条　承办单位对于内容相同的代表建议、批评和意见，经市人大常委会代表工作机构同意，可以合并办理，但应当分别答复每位代表。
-/

/- 相同内容的代表建议、批评和意见。内容相同且经代表工作机构同意可以合并办理，合并办理时仍逐一答复 -/
def MayConsolidate (sameContent approved : Bool) : Prop :=
  sameContent = true ∧ approved = true

def RequiresIndividualReplies (consolidated : Bool) : Prop :=
  consolidated = true

theorem sameContentMayBeConsolidated (sameContent approved consolidated : Bool)
    (same : sameContent = true) (consent : approved = true) :
    MayConsolidate sameContent approved ∧
      (consolidated = true → RequiresIndividualReplies consolidated) := by
  exact ⟨⟨same, consent⟩, fun merged => merged⟩

example : MayConsolidate true true ∧ RequiresIndividualReplies true := by
  unfold MayConsolidate RequiresIndividualReplies
  decide

example : ¬ MayConsolidate true false := by
  unfold MayConsolidate
  decide

end LocalLaw.«福建省».«厦门市».«厦门市人民代表大会代表建议、批评和意见办理办法»
