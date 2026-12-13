import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第二十八条（节选）　市人民政府可以根据前款规定制定实施细则。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_919a965d6b6f_28 : Rule :=
  ⟨"本条适用范围与共同条件", "市人民政府", "", "根据前款规定制定实施细则", .choice⟩
theorem rule_919a965d6b6f_28 (e : Evidence) :
    review check_919a965d6b6f_28 e = outcome check_919a965d6b6f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_919a965d6b6f_28.context = .yes ∧ e.party check_919a965d6b6f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_919a965d6b6f_28.action = .yes ∧ qualification check_919a965d6b6f_28 e = .yes :=
  review_iff check_919a965d6b6f_28 e
example : tests check_919a965d6b6f_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第三条（节选）　开展志愿服务应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循自愿、无偿、平等、诚信、合法的原则，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ce6b0e3ee5d8_3 : Rule :=
  ⟨"本条适用范围与共同条件", "开展志愿服务", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循自愿、无偿、平等、诚信、合法的原则", .duty⟩
theorem rule_ce6b0e3ee5d8_3 (e : Evidence) :
    review check_ce6b0e3ee5d8_3 e = outcome check_ce6b0e3ee5d8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce6b0e3ee5d8_3.context = .yes ∧ e.party check_ce6b0e3ee5d8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce6b0e3ee5d8_3.action = .yes ∧ qualification check_ce6b0e3ee5d8_3 e = .yes :=
  review_iff check_ce6b0e3ee5d8_3 e
example : tests check_ce6b0e3ee5d8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第八条（节选）　房屋租赁登记备案证明应当载明房屋租赁当事人的姓名或者名称，有效身份证件种类和号码，出租房屋的坐落、租赁用途、租金数额、租赁期限等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5bef903a226_8 : Rule :=
  ⟨"本条适用范围与共同条件", "房屋租赁登记备案证明", "", "载明房屋租赁当事人的姓名或者名称，有效身份证件种类和号码，出租房屋的坐落、租赁用途、租金数额、租赁期限等", .duty⟩
theorem rule_a5bef903a226_8 (e : Evidence) :
    review check_a5bef903a226_8 e = outcome check_a5bef903a226_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5bef903a226_8.context = .yes ∧ e.party check_a5bef903a226_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5bef903a226_8.action = .yes ∧ qualification check_a5bef903a226_8 e = .yes :=
  review_iff check_a5bef903a226_8 e
example : tests check_a5bef903a226_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第十三条（节选）　出租居住房屋，应当以一间原始设计为居住空间的房间为最小出租单位，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5bef903a226_13 : Rule :=
  ⟨"出租居住房屋，", "本分句依上下文确定的适用主体", "", "以一间原始设计为居住空间的房间为最小出租单位", .duty⟩
theorem rule_a5bef903a226_13 (e : Evidence) :
    review check_a5bef903a226_13 e = outcome check_a5bef903a226_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5bef903a226_13.context = .yes ∧ e.party check_a5bef903a226_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5bef903a226_13.action = .yes ∧ qualification check_a5bef903a226_13 e = .yes :=
  review_iff check_a5bef903a226_13 e
example : tests check_a5bef903a226_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
