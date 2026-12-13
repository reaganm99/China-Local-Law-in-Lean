import Std

/- 《松原市城市供热管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-10-09
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
-/

namespace LocalLaw.«吉林省».«松原市».«松原市城市供热管理条例»

/- 原文
第四十二条　自行退出或者强制退出供热市场的热经营企业，其企业资产的转让由企业自主决定；需兼并、重组的，依法进行。
-/

/- 第四十二条市场退出与企业资产处置。热经营企业自行退出或被强制退出供热市场后，自主决定企业资产的转让。需要兼并或者重组时，须依法进行。 -/
def enterpriseDecidesAssetTransfer (heatOperator voluntaryExit forcedExit : Bool) : Prop :=
  heatOperator = true ∧ (voluntaryExit = true ∨ forcedExit = true)

def restructuringRequirement (heatOperator voluntaryExit forcedExit mergerOrRestructuring lawful : Bool) : Prop :=
  enterpriseDecidesAssetTransfer heatOperator voluntaryExit forcedExit →
    mergerOrRestructuring = true → lawful = true

theorem forcedExitAssetDecision (voluntaryExit : Bool) :
    enterpriseDecidesAssetTransfer true voluntaryExit true ∧
    ¬ restructuringRequirement true voluntaryExit true true false := by
  have decision : enterpriseDecidesAssetTransfer true voluntaryExit true :=
    ⟨rfl, Or.inr rfl⟩
  exact ⟨decision, fun requirement => Bool.noConfusion (requirement decision rfl)⟩

example : enterpriseDecidesAssetTransfer true false true :=
  (forcedExitAssetDecision false).1

example : ¬ enterpriseDecidesAssetTransfer true false false := by
  unfold enterpriseDecidesAssetTransfer
  decide

/- 原文
第四十六条　违反本条例规定，建设单位未对新建建筑配套供热设施进行验收或者验收不合格交付使用的，依据《建设工程质量管理条例》予以处罚。
-/

/- 第四十六条验收不合格后交付使用。本模型限于建设单位对新建建筑配套供热设施验收不合格后仍交付使用的情形，该情形依条文指明的建设工程质量管理规定处罚。 -/
def failsAndDeliversHeatingFacilities (builder newBuildingHeating failedAcceptance delivered : Bool) : Prop :=
  builder = true ∧ newBuildingHeating = true ∧ failedAcceptance = true ∧ delivered = true

theorem failedAcceptanceRequiresDelivery {builder newBuildingHeating failedAcceptance delivered : Bool}
    (covered : failsAndDeliversHeatingFacilities builder newBuildingHeating failedAcceptance delivered) :
    delivered = true :=
  covered.2.2.2

example : failsAndDeliversHeatingFacilities true true true true := ⟨rfl, rfl, rfl, rfl⟩

example : ¬ failsAndDeliversHeatingFacilities true true true false := by
  intro covered
  exact Bool.noConfusion (failedAcceptanceRequiresDelivery covered)

end LocalLaw.«吉林省».«松原市».«松原市城市供热管理条例»
