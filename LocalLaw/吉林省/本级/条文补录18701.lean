import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第二十条（节选）　禁止从事下列影响或者危害航空器飞行安全的行为:（一）违反规定进入机场控制区；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_91b31d7a41ce_20 : Rule :=
  ⟨"禁止从事下列影响或者危害航空器飞行安全的行为:", .ban, ["违反规定进入机场控制区；"]⟩
theorem rule_91b31d7a41ce_20 (e : Evidence) :
    review check_91b31d7a41ce_20 1 e = positive check_91b31d7a41ce_20.mode ↔
    e.scope check_91b31d7a41ce_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91b31d7a41ce_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_91b31d7a41ce_20 1 e
set_option maxRecDepth 4096 in
example : tests check_91b31d7a41ce_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_91b31d7a41ce_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第四十五条（节选）　各级人民政府及相关部门工作人员不依法履行职责，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分。（一）办理草原权属等过程中徇私舞弊的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_85509be71e2d_45 : Rule :=
  ⟨"各级人民政府及相关部门工作人员不依法履行职责，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处分。", .includeItem, ["办理草原权属等过程中徇私舞弊的；"]⟩
theorem rule_85509be71e2d_45 (e : Evidence) :
    review check_85509be71e2d_45 1 e = positive check_85509be71e2d_45.mode ↔
    e.scope check_85509be71e2d_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85509be71e2d_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_85509be71e2d_45 1 e
set_option maxRecDepth 4096 in
example : tests check_85509be71e2d_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_85509be71e2d_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第三十二条（节选）　本条例所称规范性文件是指:（一）国务院部门的规定；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f7e7571aa064_32 : Rule :=
  ⟨"本条例所称规范性文件是指:", .includeItem, ["国务院部门的规定；"]⟩
theorem rule_f7e7571aa064_32 (e : Evidence) :
    review check_f7e7571aa064_32 1 e = positive check_f7e7571aa064_32.mode ↔
    e.scope check_f7e7571aa064_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7e7571aa064_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f7e7571aa064_32 1 e
set_option maxRecDepth 4096 in
example : tests check_f7e7571aa064_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f7e7571aa064_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第三十二条（节选）　禁止实施下列危害通信设施安全的行为：（一）盗窃、损毁、哄抢通信设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9868d94c22d_32 : Rule :=
  ⟨"禁止实施下列危害通信设施安全的行为：", .ban, ["盗窃、损毁、哄抢通信设施；"]⟩
theorem rule_f9868d94c22d_32 (e : Evidence) :
    review check_f9868d94c22d_32 1 e = positive check_f9868d94c22d_32.mode ↔
    e.scope check_f9868d94c22d_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9868d94c22d_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9868d94c22d_32 1 e
set_option maxRecDepth 4096 in
example : tests check_f9868d94c22d_32 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9868d94c22d_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
