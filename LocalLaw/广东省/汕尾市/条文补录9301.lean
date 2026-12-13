import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第二十二条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定市人民代表大会及其常务委员会立法程序的；（二）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_689b32c685c6_22 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定市人民代表大会及其常务委员会立法程序的", "规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_689b32c685c6_22 (i : Nat) (e : Evidence) :
    review check_689b32c685c6_22 i e = positive check_689b32c685c6_22.mode ↔
    e.scope check_689b32c685c6_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_689b32c685c6_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_689b32c685c6_22 i e
example : tests check_689b32c685c6_22 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第三十二条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会作规定的；（三）法律规定由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_689b32c685c6_32 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会作规定的", "法律规定由设区的市制定地方性法规的"]⟩
theorem rule_689b32c685c6_32 (i : Nat) (e : Evidence) :
    review check_689b32c685c6_32 i e = positive check_689b32c685c6_32.mode ↔
    e.scope check_689b32c685c6_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_689b32c685c6_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_689b32c685c6_32 i e
example : tests check_689b32c685c6_32 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第三条（节选）　矛盾纠纷预防化解工作应当坚持中国共产党的领导，坚持以人民为中心，坚持和发展新时代“枫桥经验”，并遵循下列原则：（一）遵守法律、法规，尊重公序良俗；（二）尊重当事人意愿，和解、调解优先；（三）公平公正、便民高效；（四）预防为主，注重实质性化解纠纷；（五）属地管理与谁主管谁负责相结合，多方协调联动。
按项核对办理要求
-/
def check_9cb46f0e8a75_3 : Rule :=
  ⟨"矛盾纠纷预防化解工作应当坚持中国共产党的领导，坚持以人民为中心，坚持和发展新时代“枫桥经验”，并遵循下列原则：", .duty, ["遵守法律、法规，尊重公序良俗", "尊重当事人意愿，和解、调解优先", "公平公正、便民高效", "预防为主，注重实质性化解纠纷", "属地管理与谁主管谁负责相结合，多方协调联动"]⟩
theorem rule_9cb46f0e8a75_3 (i : Nat) (e : Evidence) :
    review check_9cb46f0e8a75_3 i e = positive check_9cb46f0e8a75_3.mode ↔
    e.scope check_9cb46f0e8a75_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9cb46f0e8a75_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9cb46f0e8a75_3 i e
example : tests check_9cb46f0e8a75_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
