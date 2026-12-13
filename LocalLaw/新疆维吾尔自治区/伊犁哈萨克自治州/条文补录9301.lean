import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第五条（节选）　自治州人民代表大会及其常务委员会依法可以在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面就下列事项制定地方性法规：（一）为执行上位法的规定，需要根据本行政区域的实际情况作出具体规定的；（二）属于地方性事务需要制定地方性法规的；（三）除只能由法律规定的事项之外，国家尚未制定法律、行政法规，根据本行政区域具体情况和实际需要先行制定地方性法规的。
按项核对地方立法事项
-/
def check_de809fdb6188_5 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会依法可以在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面就下列事项制定地方性法规：", .legislation, ["为执行上位法的规定，需要根据本行政区域的实际情况作出具体规定的", "属于地方性事务需要制定地方性法规的", "除只能由法律规定的事项之外，国家尚未制定法律、行政法规，根据本行政区域具体情况和实际需要先行制定地方性法规的"]⟩
theorem rule_de809fdb6188_5 (i : Nat) (e : Evidence) :
    review check_de809fdb6188_5 i e = positive check_de809fdb6188_5.mode ↔
    e.scope check_de809fdb6188_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de809fdb6188_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_de809fdb6188_5 i e
example : tests check_de809fdb6188_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第七条（节选）　自治州人民代表大会常务委员会在人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出大会主席团和秘书长名单草案；（三）审议自治州人民代表大会常务委员会工作报告；（四）审议通过自治州人民代表大会常务委员会代表资格审查委员会关于选举或者补选的自治州人民代表大会代表资格审查报告；（五）决定列席会议人员名单；（六）会议的其他准备事项。
按项核对列明工作
-/
def check_e565cc57b887_7 : Rule :=
  ⟨"自治州人民代表大会常务委员会在人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出大会主席团和秘书长名单草案", "审议自治州人民代表大会常务委员会工作报告", "审议通过自治州人民代表大会常务委员会代表资格审查委员会关于选举或者补选的自治州人民代表大会代表资格审查报告", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_e565cc57b887_7 (i : Nat) (e : Evidence) :
    review check_e565cc57b887_7 i e = positive check_e565cc57b887_7.mode ↔
    e.scope check_e565cc57b887_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e565cc57b887_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e565cc57b887_7 i e
example : tests check_e565cc57b887_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
