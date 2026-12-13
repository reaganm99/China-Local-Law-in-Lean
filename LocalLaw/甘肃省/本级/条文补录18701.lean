import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第六条（节选）　县级以上各级人大常委会可以采取下列方式对审计查出问题的整改情况进行监督。（一）听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支审计查出问题整改情况的报告；
列举首项与共同条件之按项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_703e67c27460_6 : Rule :=
  ⟨"县级以上各级人大常委会可以采取下列方式对审计查出问题的整改情况进行监督。", .option, ["听取和审议本级人民政府关于上一年度本级预算执行和其他财政收支审计查出问题整改情况的报告；"]⟩
theorem rule_703e67c27460_6 (e : Evidence) :
    review check_703e67c27460_6 1 e = positive check_703e67c27460_6.mode ↔
    e.scope check_703e67c27460_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_703e67c27460_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_703e67c27460_6 1 e
set_option maxRecDepth 4096 in
example : tests check_703e67c27460_6 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_703e67c27460_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
