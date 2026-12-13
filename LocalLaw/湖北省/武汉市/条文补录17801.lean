import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第三条（节选）　前款规定的事项中，规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5f148387d01_3 : Rule :=
  ⟨"前款规定的事项中，规定本市特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_e5f148387d01_3 (e : Evidence) :
    review check_e5f148387d01_3 e = outcome check_e5f148387d01_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5f148387d01_3.context = .yes ∧ e.party check_e5f148387d01_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5f148387d01_3.action = .yes ∧ qualification check_e5f148387d01_3 e = .yes :=
  review_iff check_e5f148387d01_3 e
example : tests check_e5f148387d01_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第五十二条（节选）　未取得规划条件核实证明的，建设单位不得组织竣工验收，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_052e8e0f0cf3_52 : Rule :=
  ⟨"未取得规划条件核实证明的", "建设单位", "", "组织竣工验收", .ban⟩
theorem rule_052e8e0f0cf3_52 (e : Evidence) :
    review check_052e8e0f0cf3_52 e = outcome check_052e8e0f0cf3_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_052e8e0f0cf3_52.context = .yes ∧ e.party check_052e8e0f0cf3_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_052e8e0f0cf3_52.action = .yes ∧ qualification check_052e8e0f0cf3_52 e = .yes :=
  review_iff check_052e8e0f0cf3_52 e
example : tests check_052e8e0f0cf3_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第四十六条（节选）　公安交管部门实施前款措施时，应当充分考虑警车、消防车、救护车、工程救险车，以及公共交通、市政作业、生活必需品运输等车辆的通行需要，并为其提供通行保障。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d0d85bf6baa2_46 : Rule :=
  ⟨"公安交管部门实施前款措施时，", "本分句依上下文确定的适用主体", "", "充分考虑警车、消防车、救护车、工程救险车，以及公共交通、市政作业、生活必需品运输等车辆的通行需要，并为其提供通行保障", .duty⟩
theorem rule_d0d85bf6baa2_46 (e : Evidence) :
    review check_d0d85bf6baa2_46 e = outcome check_d0d85bf6baa2_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d85bf6baa2_46.context = .yes ∧ e.party check_d0d85bf6baa2_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d85bf6baa2_46.action = .yes ∧ qualification check_d0d85bf6baa2_46 e = .yes :=
  review_iff check_d0d85bf6baa2_46 e
example : tests check_d0d85bf6baa2_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第十二条（节选）　工会经审会根据工作需要，可以聘请具有与审计事项相关专业技能和资质的人员作为工会特约审计员参与审计工作，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c6bac84f89d1_12 : Rule :=
  ⟨"工会经审会根据工作需要，", "本分句依上下文确定的适用主体", "", "聘请具有与审计事项相关专业技能和资质的人员作为工会特约审计员参与审计工作", .choice⟩
theorem rule_c6bac84f89d1_12 (e : Evidence) :
    review check_c6bac84f89d1_12 e = outcome check_c6bac84f89d1_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6bac84f89d1_12.context = .yes ∧ e.party check_c6bac84f89d1_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6bac84f89d1_12.action = .yes ∧ qualification check_c6bac84f89d1_12 e = .yes :=
  review_iff check_c6bac84f89d1_12 e
example : tests check_c6bac84f89d1_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第三十条（节选）　托育服务组织及其从业人员不得体罚或者变相体罚婴幼儿，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a361da0f0272_30 : Rule :=
  ⟨"本条适用范围与共同条件", "托育服务组织及其从业人员", "", "体罚或者变相体罚婴幼儿", .ban⟩
theorem rule_a361da0f0272_30 (e : Evidence) :
    review check_a361da0f0272_30 e = outcome check_a361da0f0272_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a361da0f0272_30.context = .yes ∧ e.party check_a361da0f0272_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a361da0f0272_30.action = .yes ∧ qualification check_a361da0f0272_30 e = .yes :=
  review_iff check_a361da0f0272_30 e
example : tests check_a361da0f0272_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第四十二条（节选）　精神障碍者或者其监护人有权了解病情、诊断结论、治疗方案及其可能产生的后果，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_61745e5b11f8_42 : Rule :=
  ⟨"精神障碍者或者其监护人", "本分句依上下文确定的适用主体", "", "了解病情、诊断结论、治疗方案及其可能产生的后果", .right⟩
theorem rule_61745e5b11f8_42 (e : Evidence) :
    review check_61745e5b11f8_42 e = outcome check_61745e5b11f8_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_61745e5b11f8_42.context = .yes ∧ e.party check_61745e5b11f8_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61745e5b11f8_42.action = .yes ∧ qualification check_61745e5b11f8_42 e = .yes :=
  review_iff check_61745e5b11f8_42 e
example : tests check_61745e5b11f8_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
