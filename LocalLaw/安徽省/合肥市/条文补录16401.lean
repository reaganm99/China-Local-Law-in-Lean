import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第二十九条（节选）　法规案经市人民代表大会常务委员会两次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经常务委员会全体会议同意，可以暂不交付表决，交市人民代表大会法制委员会进一步审议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_85032ca7f8cb_29 : Rule :=
  ⟨"法规案经市人民代表大会常务委员会两次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经常务委员会全体会议同意，", "本分句依上下文确定的适用主体", "", "暂不交付表决，交市人民代表大会法制委员会进一步审议", .choice⟩
theorem rule_85032ca7f8cb_29 (e : Evidence) :
    review check_85032ca7f8cb_29 e = outcome check_85032ca7f8cb_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_85032ca7f8cb_29.context = .yes ∧ e.party check_85032ca7f8cb_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85032ca7f8cb_29.action = .yes ∧ qualification check_85032ca7f8cb_29 e = .yes :=
  review_iff check_85032ca7f8cb_29 e
example : tests check_85032ca7f8cb_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第七条（节选）　民营经济组织应当合法经营、诚实守信、公平竞争、依法纳税、履行社会责任，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a9054735f30c_7 : Rule :=
  ⟨"本条适用范围与共同条件", "民营经济组织", "", "合法经营、诚实守信、公平竞争、依法纳税、履行社会责任", .duty⟩
theorem rule_a9054735f30c_7 (e : Evidence) :
    review check_a9054735f30c_7 e = outcome check_a9054735f30c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9054735f30c_7.context = .yes ∧ e.party check_a9054735f30c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9054735f30c_7.action = .yes ∧ qualification check_a9054735f30c_7 e = .yes :=
  review_iff check_a9054735f30c_7 e
example : tests check_a9054735f30c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第二十条（节选）　应当进行招标的工程建设项目以及政府采购项目，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8d9ba4f5e1fb_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "进行招标的工程建设项目以及政府采购项目", .duty⟩
theorem rule_8d9ba4f5e1fb_20 (e : Evidence) :
    review check_8d9ba4f5e1fb_20 e = outcome check_8d9ba4f5e1fb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d9ba4f5e1fb_20.context = .yes ∧ e.party check_8d9ba4f5e1fb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d9ba4f5e1fb_20.action = .yes ∧ qualification check_8d9ba4f5e1fb_20 e = .yes :=
  review_iff check_8d9ba4f5e1fb_20 e
example : tests check_8d9ba4f5e1fb_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第十一条（节选）　实施义务教育的学校应当规范收费行为，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0ae5cfdd4786_11 : Rule :=
  ⟨"本条适用范围与共同条件", "实施义务教育的学校", "", "规范收费行为", .duty⟩
theorem rule_0ae5cfdd4786_11 (e : Evidence) :
    review check_0ae5cfdd4786_11 e = outcome check_0ae5cfdd4786_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ae5cfdd4786_11.context = .yes ∧ e.party check_0ae5cfdd4786_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ae5cfdd4786_11.action = .yes ∧ qualification check_0ae5cfdd4786_11 e = .yes :=
  review_iff check_0ae5cfdd4786_11 e
example : tests check_0ae5cfdd4786_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
