import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第十二条（节选）　自治州人民代表大会及其常务委员会制定地方性法规可以就下列事项作出规定：（一）为执行法律、行政法规的规定，需要根据自治州的实际情况作具体规定的事项；（二）国家专属立法权以外尚未制定法律、行政法规的事项；（三）属于地方性事务需要制定地方性法规的事项；（四）其他应当制定地方性法规的事项。
按项核对可选方式
-/
def check_995ca5643240_12 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会制定地方性法规可以就下列事项作出规定：", .option, ["为执行法律、行政法规的规定，需要根据自治州的实际情况作具体规定的事项", "国家专属立法权以外尚未制定法律、行政法规的事项", "属于地方性事务需要制定地方性法规的事项", "其他应当制定地方性法规的事项"]⟩
theorem rule_995ca5643240_12 (i : Nat) (e : Evidence) :
    review check_995ca5643240_12 i e = positive check_995ca5643240_12.mode ↔
    e.scope check_995ca5643240_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_995ca5643240_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_995ca5643240_12 i e
example : tests check_995ca5643240_12 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第七条（节选）　自治州人民代表大会常务委员会在人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）审议通过常务委员会工作报告；（五）审议通过常务委员会代表资格审查委员会关于选举的或者补选的自治州人民代表大会代表的代表资格审查报告；（六）会议的其他准备事项。
按项核对列明工作
-/
def check_ff1f610a09ca_7 : Rule :=
  ⟨"自治州人民代表大会常务委员会在人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "审议通过常务委员会工作报告", "审议通过常务委员会代表资格审查委员会关于选举的或者补选的自治州人民代表大会代表的代表资格审查报告", "会议的其他准备事项"]⟩
theorem rule_ff1f610a09ca_7 (i : Nat) (e : Evidence) :
    review check_ff1f610a09ca_7 i e = positive check_ff1f610a09ca_7.mode ↔
    e.scope check_ff1f610a09ca_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff1f610a09ca_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ff1f610a09ca_7 i e
example : tests check_ff1f610a09ca_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第十二条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人轮流担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_ff1f610a09ca_12 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人轮流担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_ff1f610a09ca_12 (i : Nat) (e : Evidence) :
    review check_ff1f610a09ca_12 i e = positive check_ff1f610a09ca_12.mode ↔
    e.scope check_ff1f610a09ca_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff1f610a09ca_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ff1f610a09ca_12 i e
example : tests check_ff1f610a09ca_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
