import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第三十一条（节选）　违反本条例第十六条规定，有下列情形之一的，由公安机关交通管理部门责令改正，处警告或者五十元罚款：（一）在非机动车上加装不符合相关标准的动力装置，影响行驶安全的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cec91aac5cfd_31 : Rule :=
  ⟨"违反本条例第十六条规定，有下列情形之一的，由公安机关交通管理部门责令改正，处警告或者五十元罚款", .includeItem, ["在非机动车上加装不符合相关标准的动力装置，影响行驶安全的"]⟩
theorem rule_cec91aac5cfd_31 (e : Evidence) :
    review check_cec91aac5cfd_31 1 e = positive check_cec91aac5cfd_31.mode ↔
    e.scope check_cec91aac5cfd_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cec91aac5cfd_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cec91aac5cfd_31 1 e
set_option maxRecDepth 4096 in
example : tests check_cec91aac5cfd_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cec91aac5cfd_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
