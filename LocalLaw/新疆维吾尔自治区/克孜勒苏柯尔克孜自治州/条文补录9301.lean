import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第十一条（节选）　自治州人民代表大会及其常务委员会制定地方性法规可以就下列事项作出规定：（一）为执行上位法的规定，需要根据自治州的实际情况作具体规定的事项；（二）属于自治州的地方性事务需要制定地方性法规的事项；（三）除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律、行政法规，根据自治州的具体情况和实际，需要先行制定地方性法规的其他事项。
按项核对可选方式
-/
def check_f8464127ec6a_11 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会制定地方性法规可以就下列事项作出规定：", .option, ["为执行上位法的规定，需要根据自治州的实际情况作具体规定的事项", "属于自治州的地方性事务需要制定地方性法规的事项", "除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律、行政法规，根据自治州的具体情况和实际，需要先行制定地方性法规的其他事项"]⟩
theorem rule_f8464127ec6a_11 (i : Nat) (e : Evidence) :
    review check_f8464127ec6a_11 i e = positive check_f8464127ec6a_11.mode ↔
    e.scope check_f8464127ec6a_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8464127ec6a_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f8464127ec6a_11 i e
example : tests check_f8464127ec6a_11 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第六条（节选）　自治州人民代表大会常务委员会在人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）审议通过自治州人民代表大会常务委员会工作报告；（五）根据代表资格审查委员会的审查报告确认代表资格；（六）会议的其他准备事项。
按项核对列明工作
-/
def check_073362df1073_6 : Rule :=
  ⟨"自治州人民代表大会常务委员会在人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "审议通过自治州人民代表大会常务委员会工作报告", "根据代表资格审查委员会的审查报告确认代表资格", "会议的其他准备事项"]⟩
theorem rule_073362df1073_6 (i : Nat) (e : Evidence) :
    review check_073362df1073_6 i e = positive check_073362df1073_6.mode ↔
    e.scope check_073362df1073_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_073362df1073_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_073362df1073_6 i e
example : tests check_073362df1073_6 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
