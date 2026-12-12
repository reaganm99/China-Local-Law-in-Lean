import Std

/- 《扬州市农贸市场管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-08-10
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市农贸市场管理条例»

/- 原文
第十条　农贸市场开办者应当设置适当的经营区域，用于本地农民临时销售自产食用农产品。
-/

/- 农贸市场开办者为本地农民设置经营区域。设置适当经营区域，供本地农民临时销售自产食用农产品。 -/
def designatedMarketAreaMeetsDuty
    (appropriate forLocalFarmers forTemporarySales forSelfProducedEdibleProducts : Bool) :
    Bool :=
  appropriate && forLocalFarmers && forTemporarySales && forSelfProducedEdibleProducts

theorem market_area_must_serve_temporary_sales
    (appropriate forLocalFarmers forSelfProducedEdibleProducts : Bool) :
    designatedMarketAreaMeetsDuty appropriate forLocalFarmers false
      forSelfProducedEdibleProducts = false := by
  cases appropriate <;> cases forLocalFarmers <;> rfl

example : designatedMarketAreaMeetsDuty true true true true = true := rfl
example : designatedMarketAreaMeetsDuty true true true false = false := rfl

/- 原文
第十六条　在农贸市场内临时销售自产食用农产品的农民，应当服从农贸市场管理，保证食用农产品质量安全，遵守市场经营秩序。
-/

/- 在农贸市场内临时销售自产食用农产品的农民。须服从市场管理，保证食用农产品质量安全，并遵守市场经营秩序。 -/
def temporarySellerMeetsDuties (followsMarketManagement ensuresFoodSafety keepsOrder : Bool) :
    Bool :=
  followsMarketManagement && ensuresFoodSafety && keepsOrder

theorem temporary_seller_requires_food_quality_safety (ensuresFoodSafety : Bool) :
    temporarySellerMeetsDuties true ensuresFoodSafety true = ensuresFoodSafety := by
  cases ensuresFoodSafety <;> rfl

example : temporarySellerMeetsDuties true true true = true := rfl
example : temporarySellerMeetsDuties true false true = false := rfl

end LocalLaw.«江苏省».«扬州市».«扬州市农贸市场管理条例»
