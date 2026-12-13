import Std

/- 《大同市促进博物馆发展条例》
大同市人民代表大会常务委员会 · 索引公布日 2024-04-01，施行日 2024-04-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
-/

namespace LocalLaw.«山西省».«大同市».«大同市促进博物馆发展条例»

/- 原文
第十七条　博物馆享有本馆藏品数字化创作作品的知识产权，任何单位或者个人不得侵犯。
鼓励非国有博物馆开展数字化保护与展示利用，支持非国有博物馆联合办展、巡回展览、流动展览、网上展示，提高藏品展示利用水平。
-/

/- 馆藏数字化作品与非国有博物馆扶持。本馆藏品的数字化创作作品属于本条知识产权条款的对象。非国有博物馆开展列举的展览或展示方式可获支持。 -/
def collectionWorkCovered (ownCollection digitalCreativeWork : Bool) : Bool :=
  ownCollection && digitalCreativeWork

inductive ExhibitionMode where
  | joint | touring | mobile | online | other

def listedExhibitionSupport (nonStateMuseum : Bool) (mode : ExhibitionMode) : Bool :=
  nonStateMuseum && (match mode with
    | .joint | .touring | .mobile | .online => true
    | .other => false)

theorem jointAndOnlineDisplaySupported :
    listedExhibitionSupport true .joint = true ∧
    listedExhibitionSupport true .online = true := by decide

example : collectionWorkCovered true true = true := by decide
example : collectionWorkCovered false true = false := by decide
example : listedExhibitionSupport false .touring = false := by decide

/- 原文
第十八条　博物馆应当以本馆藏品为基础，开展有关文物保护利用与传承、文物科技保护和应用技术等的研究，推动研究成果转化应用。
-/

/- 馆藏研究与成果转化应用。在列举的文物研究领域中，以本馆藏品为基础开展研究并推动成果转化应用。 -/
inductive CollectionResearchField where
  | heritageProtectionUseAndTransmission | scientificConservation | appliedTechnology

def researchStepsRecorded (_ : CollectionResearchField)
    (basedOnOwnCollection researchConducted applicationPromoted : Bool) : Bool :=
  basedOnOwnCollection && researchConducted && applicationPromoted

theorem conservationResearchRequiresApplicationEffort :
    researchStepsRecorded .scientificConservation true true false = false := by decide

example : researchStepsRecorded .appliedTechnology true true true = true := by decide
example : researchStepsRecorded .heritageProtectionUseAndTransmission false true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市促进博物馆发展条例»
