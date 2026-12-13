import Std

/- 《铜陵市优化营商环境条例》
铜陵市人民代表大会常务委员会 · 索引公布日 2023-06-12，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市优化营商环境条例»

/- 原文
第十二条　制定涉及市场主体生产经营活动的地方性法规、政府规章、行政规范性文件和其他政策措施，除依法需要保密的外，应当坚持公开、透明的原则，广泛征求市场主体、行业协会商会等方面的意见，并建立健全意见采纳反馈机制。
涉企政策应当保持连续性和相对稳定性。因情势变更或者公共利益确需调整的，应当合理设置过渡期，为市场主体预留必要的适应调整时间。
-/

/- 制定有关市场主体生产经营的文件和措施。除依法需要保密外，适用公开透明、广泛征求意见和建立健全意见采纳反馈机制的要求。 -/
structure DraftingDuties where
  publicAndTransparent : Bool
  broadConsultation : Bool
  feedbackMechanism : Bool

def draftingDuties (coveredDrafting legallySecret : Bool) : DraftingDuties :=
  let applies := coveredDrafting && !legallySecret
  ⟨applies, applies, applies⟩

theorem coveredNonSecretDraftingRequiresParticipation (coveredDrafting legallySecret : Bool)
    (covered : coveredDrafting = true) (nonSecret : legallySecret = false) :
    draftingDuties coveredDrafting legallySecret = ⟨true, true, true⟩ := by
  simp [draftingDuties, covered, nonSecret]

example : (draftingDuties true false).broadConsultation = true := by decide
example : (draftingDuties true true).feedbackMechanism = false := by decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市优化营商环境条例»
