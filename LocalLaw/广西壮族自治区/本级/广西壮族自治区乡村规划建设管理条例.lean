import Std

/- 《广西壮族自治区乡村规划建设管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2018-11-28，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区乡村规划建设管理条例»

/- 原文
第十八条　乡村规划报送审批前，组织编制机关应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况以及理由。
-/

/- 报送审批前公告期限。报送审批前规划草案公告不得少于三十日。 -/
def meetsNoticeDuration (days : Nat) : Prop := 30 ≤ days

theorem notice_twenty_nine_insufficient : ¬ meetsNoticeDuration 29 := by
  unfold meetsNoticeDuration
  decide

example : meetsNoticeDuration 30 := by unfold meetsNoticeDuration; decide
example : ¬ meetsNoticeDuration 28 := by unfold meetsNoticeDuration; decide

/- 原文
第二十八条　乡村建设规划许可证由自治区人民政府城乡规划主管部门统一印制。
乡村建设规划许可证不得擅自更改。在实施过程中确需变更的，应当经原发证机关核准。
乡村建设规划许可期限为二年，期满未进行建设的，可以申请办理延期手续，经批准可以延期一次，延长期限最长不超过二年。
-/

/- 第三款延期限制。期满未建设的可申请，经批准可延期一次，最长二年。 -/
def meetsExtensionConditions (expired unbuilt approved : Bool)
    (priorExtensions years : Nat) : Prop :=
  expired = true ∧ unbuilt = true ∧ approved = true ∧
    priorExtensions = 0 ∧ years ≤ 2

theorem prior_extension_bars_renewal (expired unbuilt approved : Bool) (years : Nat) :
    ¬ meetsExtensionConditions expired unbuilt approved 1 years := by
  intro conditions
  exact (by decide : ¬ (1 : Nat) = 0) conditions.2.2.2.1

example : meetsExtensionConditions true true true 0 2 := by
  unfold meetsExtensionConditions
  decide

example : ¬ meetsExtensionConditions true true true 0 3 := by
  unfold meetsExtensionConditions
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区乡村规划建设管理条例»
