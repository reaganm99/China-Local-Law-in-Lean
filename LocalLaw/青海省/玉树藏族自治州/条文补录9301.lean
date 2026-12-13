import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第十二条（节选）　地方性法规可以在法定权限范围内就下列事项作出规定：（一）为执行法律、行政法规和本省地方性法规的规定，需要根据本行政区域的实际情况作具体规定的事项；（二）属于地方性事务需要制定地方性法规的事项。
按项核对可选方式
-/
def check_210033aa5c82_12 : Rule :=
  ⟨"地方性法规可以在法定权限范围内就下列事项作出规定：", .option, ["为执行法律、行政法规和本省地方性法规的规定，需要根据本行政区域的实际情况作具体规定的事项", "属于地方性事务需要制定地方性法规的事项"]⟩
theorem rule_210033aa5c82_12 (i : Nat) (e : Evidence) :
    review check_210033aa5c82_12 i e = positive check_210033aa5c82_12.mode ↔
    e.scope check_210033aa5c82_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_210033aa5c82_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_210033aa5c82_12 i e
example : tests check_210033aa5c82_12 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
