import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第九条（节选）　市人民代表大会可以就本条例第八条规定范围内的下列事项制定地方性法规：（一）规定本市特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）对市人民代表大会议事规则等作出规定的；（四）其他应当由市人民代表大会作出规定的。
按项核对地方立法事项
-/
def check_5d22049e413e_9 : Rule :=
  ⟨"市人民代表大会可以就本条例第八条规定范围内的下列事项制定地方性法规：", .legislation, ["规定本市特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "对市人民代表大会议事规则等作出规定的", "其他应当由市人民代表大会作出规定的"]⟩
theorem rule_5d22049e413e_9 (i : Nat) (e : Evidence) :
    review check_5d22049e413e_9 i e = positive check_5d22049e413e_9.mode ↔
    e.scope check_5d22049e413e_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d22049e413e_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d22049e413e_9 i e
example : tests check_5d22049e413e_9 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第十条（节选）　常务委员会可以就本条例第八条规定范围内的下列事项制定地方性法规：（一）为执行法律、行政法规和本省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的事项；（二）属于地方性事务需要作出规定的事项；（三）国家尚未制定法律、行政法规，本省尚未制定地方性法规，根据本市实际情况需要先行作出规定的；（四）其他应当由常务委员会作出规定的。
按项核对地方立法事项
-/
def check_5d22049e413e_10 : Rule :=
  ⟨"常务委员会可以就本条例第八条规定范围内的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和本省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的事项", "属于地方性事务需要作出规定的事项", "国家尚未制定法律、行政法规，本省尚未制定地方性法规，根据本市实际情况需要先行作出规定的", "其他应当由常务委员会作出规定的"]⟩
theorem rule_5d22049e413e_10 (i : Nat) (e : Evidence) :
    review check_5d22049e413e_10 i e = positive check_5d22049e413e_10.mode ↔
    e.scope check_5d22049e413e_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d22049e413e_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d22049e413e_10 i e
example : tests check_5d22049e413e_10 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
