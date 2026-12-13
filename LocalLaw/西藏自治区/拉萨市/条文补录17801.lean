import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第七条（节选）　依照法律规定的程序提出市人民代表大会常务委员会组成人员的人选，市人民代表大会专门委员会组成人员的人选，市人民政府市长、副市长的人选，市中级人民法院院长，市人民检察院检察长以及本市出席自治区人民代表大会代表的人选，并有权对本级人民代表大会主席团和代表依法提出的上述人选提出意见，参加本级人民代表大会的各项选举。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc288d91b5cd_7 : Rule :=
  ⟨"依照法律规定的程序提出市人民代表大会常务委员会组成人员的人选，市人民代表大会专门委员会组成人员的人选，市人民政府市长、副市长的人选，市中级人民法院院长，市人民检察院检察长以及本市出席自治区人民代表大会代表的人选，并", "本分句依上下文确定的适用主体", "", "对本级人民代表大会主席团和代表依法提出的上述人选提出意见，参加本级人民代表大会的各项选举", .right⟩
theorem rule_fc288d91b5cd_7 (e : Evidence) :
    review check_fc288d91b5cd_7 e = outcome check_fc288d91b5cd_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc288d91b5cd_7.context = .yes ∧ e.party check_fc288d91b5cd_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc288d91b5cd_7.action = .yes ∧ qualification check_fc288d91b5cd_7 e = .yes :=
  review_iff check_fc288d91b5cd_7 e
example : tests check_fc288d91b5cd_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第二十七条（节选）　符合议案基本条件、准备成熟的，也可以在市人民代表大会闭会期间提出。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc288d91b5cd_27 : Rule :=
  ⟨"符合议案基本条件、准备成熟的，也", "本分句依上下文确定的适用主体", "", "在市人民代表大会闭会期间提出", .choice⟩
theorem rule_fc288d91b5cd_27 (e : Evidence) :
    review check_fc288d91b5cd_27 e = outcome check_fc288d91b5cd_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc288d91b5cd_27.context = .yes ∧ e.party check_fc288d91b5cd_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc288d91b5cd_27.action = .yes ∧ qualification check_fc288d91b5cd_27 e = .yes :=
  review_iff check_fc288d91b5cd_27 e
example : tests check_fc288d91b5cd_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
