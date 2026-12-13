import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第十三条（节选）　乡镇人民政府、街道办事处履行下列消防安全职责：（一）负责辖区消防工作，落实消防安全责任制，明确负责消防工作的组织和人员，保障消防工作经费；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3c46f8904565_13 : Rule :=
  ⟨"乡镇人民政府、街道办事处履行下列消防安全职责", .includeItem, ["负责辖区消防工作，落实消防安全责任制，明确负责消防工作的组织和人员，保障消防工作经费"]⟩
theorem rule_3c46f8904565_13 (e : Evidence) :
    review check_3c46f8904565_13 1 e = positive check_3c46f8904565_13.mode ↔
    e.scope check_3c46f8904565_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3c46f8904565_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3c46f8904565_13 1 e
set_option maxRecDepth 4096 in
example : tests check_3c46f8904565_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3c46f8904565_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第三十一条（节选）　物业服务人应当分类建立和保管下列档案和资料：（一）物业服务区域共有部分经营管理档案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1d5ed61d42c6_31 : Rule :=
  ⟨"物业服务人应当分类建立和保管下列档案和资料", .duty, ["物业服务区域共有部分经营管理档案"]⟩
theorem rule_1d5ed61d42c6_31 (e : Evidence) :
    review check_1d5ed61d42c6_31 1 e = positive check_1d5ed61d42c6_31.mode ↔
    e.scope check_1d5ed61d42c6_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d5ed61d42c6_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1d5ed61d42c6_31 1 e
set_option maxRecDepth 4096 in
example : tests check_1d5ed61d42c6_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1d5ed61d42c6_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
