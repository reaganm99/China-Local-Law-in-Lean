import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第二十三条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_2a8025cadf57_23 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_2a8025cadf57_23 (i : Nat) (e : Evidence) :
    review check_2a8025cadf57_23 i e = positive check_2a8025cadf57_23.mode ↔
    e.scope check_2a8025cadf57_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a8025cadf57_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a8025cadf57_23 i e
example : tests check_2a8025cadf57_23 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第三十五条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作出具体规定的；（二）市人民代表大会授权常务委员会作规定的；（三）法律规定的其他可以由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_2a8025cadf57_35 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作出具体规定的", "市人民代表大会授权常务委员会作规定的", "法律规定的其他可以由设区的市制定地方性法规的"]⟩
theorem rule_2a8025cadf57_35 (i : Nat) (e : Evidence) :
    review check_2a8025cadf57_35 i e = positive check_2a8025cadf57_35.mode ↔
    e.scope check_2a8025cadf57_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a8025cadf57_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a8025cadf57_35 i e
example : tests check_2a8025cadf57_35 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
