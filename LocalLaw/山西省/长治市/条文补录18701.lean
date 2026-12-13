import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第十四条（节选）　有下列情形之一的，市人民政府生态环境主管部门应当会同有关部门约谈该地区人民政府主要负责人，约谈情况应当向社会公开。（一）未完成大气环境质量目标的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7d1c0d672e3e_14 : Rule :=
  ⟨"有下列情形之一的，市人民政府生态环境主管部门应当会同有关部门约谈该地区人民政府主要负责人，约谈情况应当向社会公开。", .includeItem, ["未完成大气环境质量目标的；"]⟩
theorem rule_7d1c0d672e3e_14 (e : Evidence) :
    review check_7d1c0d672e3e_14 1 e = positive check_7d1c0d672e3e_14.mode ↔
    e.scope check_7d1c0d672e3e_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7d1c0d672e3e_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7d1c0d672e3e_14 1 e
set_option maxRecDepth 4096 in
example : tests check_7d1c0d672e3e_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7d1c0d672e3e_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
