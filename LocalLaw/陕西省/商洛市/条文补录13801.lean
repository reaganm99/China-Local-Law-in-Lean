import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第三十八条（节选）　建设单位在办理新建住宅交付使用备案手续时，应当提供新建住宅建设工程竣工验收文件，以及第一款所列的附属设施设备符合交付使用条件的相关文件和资料。
适用语境与履行义务
-/
def check_fce4f4cb8ec2_38 : Rule :=
  ⟨"建设单位在办理新建住宅交付使用备案手续时", "建设单位在办理新建住宅交付使用备案手续时", "", "提供新建住宅建设工程竣工验收文件，以及第一款所列的附属设施设备符合交付使用条件的相关文件和资料", .duty⟩
theorem rule_fce4f4cb8ec2_38 (e : Evidence) :
    review check_fce4f4cb8ec2_38 e = outcome check_fce4f4cb8ec2_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_fce4f4cb8ec2_38.context = .yes ∧ e.party check_fce4f4cb8ec2_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fce4f4cb8ec2_38.action = .yes ∧ qualification check_fce4f4cb8ec2_38 e = .yes :=
  review_iff check_fce4f4cb8ec2_38 e
example : tests check_fce4f4cb8ec2_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第三十四条（节选）　提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等，进一步听取意见，组织开展评估工作。
适用语境与选择办理
-/
def check_00137d7bc0d4_34 : Rule :=
  ⟨"提请常务委员会会议审议的法规案", "有关的专门委员会或者工作委员会", "", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等，进一步听取意见，组织开展评估工作", .choice⟩
theorem rule_00137d7bc0d4_34 (e : Evidence) :
    review check_00137d7bc0d4_34 e = outcome check_00137d7bc0d4_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_00137d7bc0d4_34.context = .yes ∧ e.party check_00137d7bc0d4_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00137d7bc0d4_34.action = .yes ∧ qualification check_00137d7bc0d4_34 e = .yes :=
  review_iff check_00137d7bc0d4_34 e
example : tests check_00137d7bc0d4_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
