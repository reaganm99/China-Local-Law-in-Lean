import Std

/- 《无锡市优化营商环境条例》
无锡市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-04-09
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市优化营商环境条例»

/- 原文
第三十七条　政务服务事项应当按照国家和省有关规定纳入一体化政务服务平台办理，实行一网通办，法律、法规另有规定的除外。
有多个办理渠道的政务服务事项，市场主体有权自主选择办理渠道，除法律、法规另有规定外，不得限定办理渠道。
-/

/- 第二款市场主体选择办理渠道。政务服务事项有多个办理渠道时，在无法律或法规另有规定的情形下，不得限定市场主体的办理渠道。 -/
def channelChoiceProtected (channels : Nat) (statutoryOverride : Bool) : Prop :=
  2 ≤ channels ∧ statutoryOverride = false

theorem multipleChannelsWithoutOverrideProtectChoice (additional : Nat) :
    channelChoiceProtected (additional + 2) false := by
  exact ⟨by omega, rfl⟩

example : channelChoiceProtected 2 false := by unfold channelChoiceProtected; decide
example : ¬ channelChoiceProtected 1 false := by unfold channelChoiceProtected; decide
example : ¬ channelChoiceProtected 2 true := by unfold channelChoiceProtected; decide

/- 原文
第四十条　市、县级市、区人民政府及其有关部门核发的电子证照类资料应当向电子证照库实时全面归集，法律、法规另有规定的除外。
电子证照与纸质证照、电子印章与实物印章、电子档案与纸质档案具有同等法律效力，法律、行政法规另有规定的除外。
推进电子证照、电子印章、电子档案在政务服务等领域的应用，能够提供电子证照的免于提交纸质证照，但依法需要收回证照原件的除外。
-/

/- 第三款电子证照替代纸质证照。能够提供电子证照时，免于提交纸质证照。依法需要收回证照原件的，适用例外。 -/
def paperCertificateWaived (electronicAvailable originalRecoveryRequired : Bool) : Bool :=
  electronicAvailable && !originalRecoveryRequired

theorem originalRecoveryBarsPaperWaiver (electronicAvailable : Bool) :
    paperCertificateWaived electronicAvailable true = false := by
  simp [paperCertificateWaived]

example : paperCertificateWaived true false = true := by decide
example : paperCertificateWaived false false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市优化营商环境条例»
