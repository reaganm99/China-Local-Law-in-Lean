import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第二十三条（节选）　从事矿产资源勘查、开采和其他建设项目的单位和个人，应当根据“谁开采、谁治理，谁受益、谁复绿”原则，做到“边开采、边复绿”，履行山体修复治理主体责任：（一）采石场、采砂场、采矿场、取土场以及权属清楚的探矿、采矿、采石、采砂、取土区域，由采矿权人负责修复治理；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d1635d5953e7_23 : Rule :=
  ⟨"从事矿产资源勘查、开采和其他建设项目的单位和个人，应当根据“谁开采、谁治理，谁受益、谁复绿”原则，做到“边开采、边复绿”，履行山体修复治理主体责任", .includeItem, ["采石场、采砂场、采矿场、取土场以及权属清楚的探矿、采矿、采石、采砂、取土区域，由采矿权人负责修复治理"]⟩
theorem rule_d1635d5953e7_23 (e : Evidence) :
    review check_d1635d5953e7_23 1 e = positive check_d1635d5953e7_23.mode ↔
    e.scope check_d1635d5953e7_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d1635d5953e7_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d1635d5953e7_23 1 e
set_option maxRecDepth 4096 in
example : tests check_d1635d5953e7_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d1635d5953e7_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第十七条（节选）　在红色资源保护单位的保护范围内，禁止从事下列活动：（一）在红色资源上刻划、涂污；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_af3e5da15d36_17 : Rule :=
  ⟨"在红色资源保护单位的保护范围内，禁止从事下列活动", .ban, ["在红色资源上刻划、涂污"]⟩
theorem rule_af3e5da15d36_17 (e : Evidence) :
    review check_af3e5da15d36_17 1 e = positive check_af3e5da15d36_17.mode ↔
    e.scope check_af3e5da15d36_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_af3e5da15d36_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_af3e5da15d36_17 1 e
set_option maxRecDepth 4096 in
example : tests check_af3e5da15d36_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_af3e5da15d36_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
