import Std

/- 《宁波市防洪条例》
宁波市人民代表大会常务委员会 · 索引公布日 2019-08-20，施行日 2019-08-20
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市防洪条例»

/- 原文
第二十四条　本市的汛期为每年的4月15日至10月15日。遇有特殊情况，县级以上人民政府防汛指挥机构可以宣布汛期提前或者延长。
-/

/- 通常汛期和调整权限。通常汛期从4月15日至10月15日，特殊情况下县级以上人民政府防汛指挥机构可以宣布提前或延长 -/
def ordinaryFloodSeason (date : Nat) : Prop :=
  415 ≤ date ∧ date ≤ 1015

def mayAnnounceFloodSeasonAdjustment (specialCase competentCommand : Bool) : Prop :=
  specialCase = true ∧ competentCommand = true

theorem ordinary_season_bounds_and_adjustment {special competent : Bool}
    (h : mayAnnounceFloodSeasonAdjustment special competent) :
    ordinaryFloodSeason 415 ∧ ordinaryFloodSeason 1015 ∧ special = true ∧ competent = true :=
  ⟨⟨Nat.le_refl _, by decide⟩, ⟨by decide, Nat.le_refl _⟩, h⟩

example : ordinaryFloodSeason 601 := by
  unfold ordinaryFloodSeason
  decide

example : ¬ ordinaryFloodSeason 1016 := by
  unfold ordinaryFloodSeason
  decide

example : ¬ mayAnnounceFloodSeasonAdjustment true false := by
  unfold mayAnnounceFloodSeasonAdjustment
  decide

/- 原文
第三十一条　受洪水威胁的沿海、沿江的企事业单位应当自筹资金，兴建必要的防洪自保工程。
-/

/- 企事业单位的防洪自保义务。受洪水威胁且处于沿海或沿江的企事业单位须自筹资金兴建必要的防洪自保工程 -/
def mustFundAndBuildFloodProtection (enterpriseOrInstitution threatened coastal riverside : Bool) :
    Prop :=
  enterpriseOrInstitution = true ∧ threatened = true ∧
    (coastal = true ∨ riverside = true)

theorem flood_threatened_riverside_unit_has_duty {coastal : Bool} :
    mustFundAndBuildFloodProtection true true coastal true :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : mustFundAndBuildFloodProtection true true true false := by
  unfold mustFundAndBuildFloodProtection
  decide

example : ¬ mustFundAndBuildFloodProtection true false true true := by
  unfold mustFundAndBuildFloodProtection
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市防洪条例»
