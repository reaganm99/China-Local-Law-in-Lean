import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第二十一条（节选）　经营快递业务的企业在分拣作业时，应当按照快件的种类、时限分别处理、分区作业、规范操作，并及时录入处理信息，上传网络，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_21a3c99fbc5d_21 : Rule :=
  ⟨"经营快递业务的企业在分拣作业时，", "本分句依上下文确定的适用主体", "", "按照快件的种类、时限分别处理、分区作业、规范操作，并及时录入处理信息，上传网络", .duty⟩
theorem rule_21a3c99fbc5d_21 (e : Evidence) :
    review check_21a3c99fbc5d_21 e = outcome check_21a3c99fbc5d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_21a3c99fbc5d_21.context = .yes ∧ e.party check_21a3c99fbc5d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21a3c99fbc5d_21.action = .yes ∧ qualification check_21a3c99fbc5d_21 e = .yes :=
  review_iff check_21a3c99fbc5d_21 e
example : tests check_21a3c99fbc5d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第十三条（节选）　诉求人提出诉求时有权要求对个人信息进行保密，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4ef4e43f5313_13 : Rule :=
  ⟨"诉求人提出诉求时", "本分句依上下文确定的适用主体", "", "要求对个人信息进行保密", .right⟩
theorem rule_4ef4e43f5313_13 (e : Evidence) :
    review check_4ef4e43f5313_13 e = outcome check_4ef4e43f5313_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ef4e43f5313_13.context = .yes ∧ e.party check_4ef4e43f5313_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ef4e43f5313_13.action = .yes ∧ qualification check_4ef4e43f5313_13 e = .yes :=
  review_iff check_4ef4e43f5313_13 e
example : tests check_4ef4e43f5313_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
