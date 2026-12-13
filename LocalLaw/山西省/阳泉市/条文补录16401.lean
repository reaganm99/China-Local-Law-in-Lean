import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第四十一条（节选）　法规案经两次常务委员会会议审议，仍存在较大分歧或者重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_88a1a68cbcbc_41 : Rule :=
  ⟨"法规案经两次常务委员会会议审议，仍存在较大分歧或者重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "本分句依上下文确定的适用主体", "", "暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究", .choice⟩
theorem rule_88a1a68cbcbc_41 (e : Evidence) :
    review check_88a1a68cbcbc_41 e = outcome check_88a1a68cbcbc_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_88a1a68cbcbc_41.context = .yes ∧ e.party check_88a1a68cbcbc_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88a1a68cbcbc_41.action = .yes ∧ qualification check_88a1a68cbcbc_41 e = .yes :=
  review_iff check_88a1a68cbcbc_41 e
example : tests check_88a1a68cbcbc_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第十四条（节选）　在城市非机动车道、人行道内，公安机关交通管理部门在不影响道路交通安全、畅通的情况下可以根据道路状况的变化，规划、设置临时停车泊位，并设置明显标志；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aaa2613985c0_14 : Rule :=
  ⟨"在城市非机动车道、人行道内，公安机关交通管理部门在不影响道路交通安全、畅通的情况下", "本分句依上下文确定的适用主体", "", "根据道路状况的变化，规划、设置临时停车泊位，并设置明显标志", .choice⟩
theorem rule_aaa2613985c0_14 (e : Evidence) :
    review check_aaa2613985c0_14 e = outcome check_aaa2613985c0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaa2613985c0_14.context = .yes ∧ e.party check_aaa2613985c0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaa2613985c0_14.action = .yes ∧ qualification check_aaa2613985c0_14 e = .yes :=
  review_iff check_aaa2613985c0_14 e
example : tests check_aaa2613985c0_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第四十一条（节选）　对拼装、加装、改装的非机动车辆，应当由公安机关交通管理部门依法责令予以恢复原状;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aaa2613985c0_41 : Rule :=
  ⟨"对拼装、加装、改装的非机动车辆，", "本分句依上下文确定的适用主体", "", "由公安机关交通管理部门依法责令予以恢复原状", .duty⟩
theorem rule_aaa2613985c0_41 (e : Evidence) :
    review check_aaa2613985c0_41 e = outcome check_aaa2613985c0_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaa2613985c0_41.context = .yes ∧ e.party check_aaa2613985c0_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaa2613985c0_41.action = .yes ∧ qualification check_aaa2613985c0_41 e = .yes :=
  review_iff check_aaa2613985c0_41 e
example : tests check_aaa2613985c0_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第二十九条（节选）　供热企业应当在接到反映或者投诉起二十四小时内组织进行测温，四十八小时内处理解决，并向热用户出具标明受理时间和内容的书面凭据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_574e8e95fe28_29 : Rule :=
  ⟨"本条适用范围与共同条件", "供热企业", "", "在接到反映或者投诉起二十四小时内组织进行测温，四十八小时内处理解决，并向热用户出具标明受理时间和内容的书面凭据", .duty⟩
theorem rule_574e8e95fe28_29 (e : Evidence) :
    review check_574e8e95fe28_29 e = outcome check_574e8e95fe28_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_574e8e95fe28_29.context = .yes ∧ e.party check_574e8e95fe28_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_574e8e95fe28_29.action = .yes ∧ qualification check_574e8e95fe28_29 e = .yes :=
  review_iff check_574e8e95fe28_29 e
example : tests check_574e8e95fe28_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第十一条（节选）　对确认患有内脏利什曼病的犬只，应当依法进行无害化处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1ee0c16b754a_11 : Rule :=
  ⟨"对确认患有内脏利什曼病的犬只，", "本分句依上下文确定的适用主体", "", "依法进行无害化处理", .duty⟩
theorem rule_1ee0c16b754a_11 (e : Evidence) :
    review check_1ee0c16b754a_11 e = outcome check_1ee0c16b754a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee0c16b754a_11.context = .yes ∧ e.party check_1ee0c16b754a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee0c16b754a_11.action = .yes ∧ qualification check_1ee0c16b754a_11 e = .yes :=
  review_iff check_1ee0c16b754a_11 e
example : tests check_1ee0c16b754a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
