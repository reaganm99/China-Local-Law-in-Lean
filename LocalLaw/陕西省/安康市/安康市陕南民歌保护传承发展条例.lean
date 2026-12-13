import Std

/- 《安康市陕南民歌保护传承发展条例》
安康市人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
-/

namespace LocalLaw.«陕西省».«安康市».«安康市陕南民歌保护传承发展条例»

/- 原文
第四条　陕南民歌保护传承发展坚持党的领导、政府主导、社会参与、区域协作、依法保障的原则。
-/

/- 陕南民歌保护传承发展原则。分别记录党的领导、政府主导、社会参与、区域协作及依法保障。 -/
def folkSongPrinciplesIncluded (partyLeadership governmentLeadership socialParticipation regionalCooperation legalSafeguards : Bool) : Bool :=
  partyLeadership && governmentLeadership && socialParticipation && regionalCooperation && legalSafeguards

theorem regionalCooperationRequired (party government social safeguards : Bool) :
    folkSongPrinciplesIncluded party government social false safeguards = false := by
  simp [folkSongPrinciplesIncluded]

example : folkSongPrinciplesIncluded true true true true true = true := by decide
example : folkSongPrinciplesIncluded true true false true true = false := by decide

/- 原文
第十八条　公民、法人和其他组织通过捐赠、捐助设施设备、资助项目、赞助活动、提供产品和服务等方式参与陕南民歌保护传承发展的，依法享受税收优惠。
-/

/- 参与陕南民歌保护传承发展的税收优惠。公民、法人或其他组织采取条文所述方式参与，并按适用法律享受优惠。 -/
def folkSongTaxBenefitApplies (eligibleEntity participating legallyEligible : Bool) : Bool :=
  eligibleEntity && participating && legallyEligible

theorem taxTreatmentRequiresLegalEligibility (eligibleEntity : Bool) :
    folkSongTaxBenefitApplies eligibleEntity true false = false := by
  simp [folkSongTaxBenefitApplies]

example : folkSongTaxBenefitApplies true true true = true := by decide
example : folkSongTaxBenefitApplies true false true = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市陕南民歌保护传承发展条例»
