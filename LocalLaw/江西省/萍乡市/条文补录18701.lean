import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第二十二条（节选）　公安机关交通管理、市场监督管理、工业和信息化、交通运输、城市管理等部门及其工作人员在电动车监督管理工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分。（一）不依法履行电动车销售监督管理职责的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4128eb28702e_22 : Rule :=
  ⟨"公安机关交通管理、市场监督管理、工业和信息化、交通运输、城市管理等部门及其工作人员在电动车监督管理工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分。", .includeItem, ["不依法履行电动车销售监督管理职责的；"]⟩
theorem rule_4128eb28702e_22 (e : Evidence) :
    review check_4128eb28702e_22 1 e = positive check_4128eb28702e_22.mode ↔
    e.scope check_4128eb28702e_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4128eb28702e_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4128eb28702e_22 1 e
set_option maxRecDepth 4096 in
example : tests check_4128eb28702e_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4128eb28702e_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
