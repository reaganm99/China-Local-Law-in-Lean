import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第二十四条（节选）　因公共利益需要征收中小学校、幼儿园校舍的，应当按照“先建后拆”的原则，优先就近重建。
完整前件与应办分支
-/
def check_b0480dd66ff8_24 : Rule :=
  ⟨"因公共利益需要征收中小学校、幼儿园校舍的", "应当按照“先建后拆”的原则，优先就近重建", .duty⟩
theorem rule_b0480dd66ff8_24 (e : Evidence) :
    applyRule check_b0480dd66ff8_24 e = result check_b0480dd66ff8_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b0480dd66ff8_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b0480dd66ff8_24.response = .yes :=
  triggered_iff check_b0480dd66ff8_24 e
example : tests check_b0480dd66ff8_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第十四条（节选）　城市轨道交通车站周边拟建、在建或者现有建（构）筑物需与城市轨道交通连通的，其建设单位或者所有权人、使用权人应当征得轨道交通建设、运营单位同意。
完整前件与应办分支
-/
def check_809b243de5be_14 : Rule :=
  ⟨"城市轨道交通车站周边拟建、在建或者现有建（构）筑物需与城市轨道交通连通的", "其建设单位或者所有权人、使用权人应当征得轨道交通建设、运营单位同意", .duty⟩
theorem rule_809b243de5be_14 (e : Evidence) :
    applyRule check_809b243de5be_14 e = result check_809b243de5be_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_809b243de5be_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_809b243de5be_14.response = .yes :=
  triggered_iff check_809b243de5be_14 e
example : tests check_809b243de5be_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第二条（节选）　《南宁市饮用水水源保护条例》对具有人饮供水功能的水库的保护和管理另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_1577178cee66_2 : Rule :=
  ⟨"《南宁市饮用水水源保护条例》对具有人饮供水功能的水库的保护和管理另有规定的", "从其规定", .referral⟩
theorem rule_1577178cee66_2 (e : Evidence) :
    applyRule check_1577178cee66_2 e = result check_1577178cee66_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1577178cee66_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1577178cee66_2.response = .yes :=
  triggered_iff check_1577178cee66_2 e
example : tests check_1577178cee66_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第十一条（节选）　经认定为高新技术企业、“瞪羚”企业和“专精特新”中小企业等创新主体的，按照有关规定给予补助。
完整前件与适用依据分支
-/
def check_2148dbf131d9_11 : Rule :=
  ⟨"经认定为高新技术企业、“瞪羚”企业和“专精特新”中小企业等创新主体的", "按照有关规定给予补助", .referral⟩
theorem rule_2148dbf131d9_11 (e : Evidence) :
    applyRule check_2148dbf131d9_11 e = result check_2148dbf131d9_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2148dbf131d9_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2148dbf131d9_11.response = .yes :=
  triggered_iff check_2148dbf131d9_11 e
example : tests check_2148dbf131d9_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
