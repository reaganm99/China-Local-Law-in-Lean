import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第六条（节选）　本省与上海市、江苏省、浙江省创新长三角政务服务“一网通办”服务模式，优化整合办理流程，强化跨省域、跨部门、跨层级协同和数据共享，实现接续办、集成办、免申办：（一）对需要跨省域多地办理的迁出迁入、转移接续等政务服务事项，实行申请人在一地申请，多地协同接续办理；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d681ea955b8e_6 : Rule :=
  ⟨"本省与上海市、江苏省、浙江省创新长三角政务服务“一网通办”服务模式，优化整合办理流程，强化跨省域、跨部门、跨层级协同和数据共享，实现接续办、集成办、免申办", .includeItem, ["对需要跨省域多地办理的迁出迁入、转移接续等政务服务事项，实行申请人在一地申请，多地协同接续办理"]⟩
theorem rule_d681ea955b8e_6 (e : Evidence) :
    review check_d681ea955b8e_6 1 e = positive check_d681ea955b8e_6.mode ↔
    e.scope check_d681ea955b8e_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d681ea955b8e_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d681ea955b8e_6 1 e
set_option maxRecDepth 4096 in
example : tests check_d681ea955b8e_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d681ea955b8e_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
