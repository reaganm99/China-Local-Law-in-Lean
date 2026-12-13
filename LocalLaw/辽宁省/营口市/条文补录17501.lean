import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第五十五条（节选）　各相关部门按照各自职责，做好下列工作：（一）发展改革行政主管部门负责制定住宅前期物业服务收费指导价格；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c3e7ee6c0924_55 : Rule :=
  ⟨"各相关部门按照各自职责，做好下列工作", .task, ["发展改革行政主管部门负责制定住宅前期物业服务收费指导价格"]⟩
theorem rule_c3e7ee6c0924_55 (e : Evidence) :
    review check_c3e7ee6c0924_55 1 e = positive check_c3e7ee6c0924_55.mode ↔
    e.scope check_c3e7ee6c0924_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c3e7ee6c0924_55 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c3e7ee6c0924_55 1 e
set_option maxRecDepth 4096 in
example : tests check_c3e7ee6c0924_55 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c3e7ee6c0924_55 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第十五条（节选）　在辽河老街历史文化街区保护范围内禁止下列活动：（一）占用保护规划确定保留的园林绿地、道路等；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_02d0249ae2b0_15 : Rule :=
  ⟨"在辽河老街历史文化街区保护范围内禁止下列活动", .ban, ["占用保护规划确定保留的园林绿地、道路等"]⟩
theorem rule_02d0249ae2b0_15 (e : Evidence) :
    review check_02d0249ae2b0_15 1 e = positive check_02d0249ae2b0_15.mode ↔
    e.scope check_02d0249ae2b0_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_02d0249ae2b0_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_02d0249ae2b0_15 1 e
set_option maxRecDepth 4096 in
example : tests check_02d0249ae2b0_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_02d0249ae2b0_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
