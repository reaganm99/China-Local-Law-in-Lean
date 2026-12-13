import Std

/- 《大庆市露天市场管理条例》
大庆市人民代表大会常务委员会 · 索引公布日 2019-04-30，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市露天市场管理条例»

/- 原文
第九条　下列区域不得设置露天市场：
（一）幼儿园、中小学校园门口道路两侧二百米范围内；
（二）国家机关、医院、公共交通车站等公众聚集场所周边一百米范围内；
（三）城市主干路、次干路，交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米范围内；
（四）休闲广场、城市绿地；
（五）法律、法规禁止的其他区域。
-/

/- 第一项与第二项。建模校园门口道路两侧与所列公众聚集场所周边的距离限制 -/
def marketSiteBarredByDistance (schoolRoadSide nearPublicVenue : Bool)
    (schoolDistanceM venueDistanceM : Nat) : Prop :=
  (schoolRoadSide = true ∧ schoolDistanceM ≤ 200) ∨
  (nearPublicVenue = true ∧ venueDistanceM ≤ 100)

theorem marketSiteBarredByEitherDistance (schoolDistanceM venueDistanceM : Nat) :
    (schoolDistanceM ≤ 200 → marketSiteBarredByDistance true false schoolDistanceM venueDistanceM) ∧
    (venueDistanceM ≤ 100 → marketSiteBarredByDistance false true schoolDistanceM venueDistanceM) :=
  ⟨fun hSchool => Or.inl ⟨rfl, hSchool⟩, fun hVenue => Or.inr ⟨rfl, hVenue⟩⟩

example : marketSiteBarredByDistance true false 200 101 := by
  unfold marketSiteBarredByDistance
  decide

example : marketSiteBarredByDistance false true 201 100 := by
  unfold marketSiteBarredByDistance
  decide

example : ¬ marketSiteBarredByDistance true true 201 101 := by
  unfold marketSiteBarredByDistance
  decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市露天市场管理条例»
