import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第十五条（节选）　在预先审查和初步审查阶段，县级以上人大各专门委员会、人大常委会各工作委员会可以围绕国家方针政策和决策部署，结合人民群众关心的热点难点问题，对相关领域部门预算初步方案、转移支付资金和政策等开展专项审查，提出专项审查意见，送交本级人大财政经济委员会或常委会预算工作机构研究处理，必要时作为初步审查意见的附件印发本级人民代表大会会议。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_3becb9c2f46d_15 : Rule :=
  ⟨"在预先审查和初步审查阶段", "县级以上人大各专门委员会、人大常委会各工作委员会", "", "围绕国家方针政策和决策部署，结合人民群众关心的热点难点问题，对相关领域部门预算初步方案、转移支付资金和政策等开展专项审查，提出专项审查意见，送交本级人大财政经济委员会或常委会预算工作机构研究处理，必要时作为初步审查意见的附件印发本级人民代表大会会议", .choice⟩
theorem rule_3becb9c2f46d_15 (e : Evidence) :
    review check_3becb9c2f46d_15 e = outcome check_3becb9c2f46d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3becb9c2f46d_15.context = .yes ∧ e.party check_3becb9c2f46d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3becb9c2f46d_15.action = .yes ∧ qualification check_3becb9c2f46d_15 e = .yes :=
  review_iff check_3becb9c2f46d_15 e
example : tests check_3becb9c2f46d_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第二十九条（节选）　在船坞内进行船舶修造、拆解作业的，船舶修造拆解单位应当将坞内污染物清理完毕，确认不会造成水域污染后，方可沉起浮船坞或者开启坞门。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_3ea86ae5dc84_29 : Rule :=
  ⟨"在船坞内进行船舶修造、拆解作业的", "船舶修造拆解单位", "", "将坞内污染物清理完毕，确认不会造成水域污染后，方可沉起浮船坞或者开启坞门", .duty⟩
theorem rule_3ea86ae5dc84_29 (e : Evidence) :
    review check_3ea86ae5dc84_29 e = outcome check_3ea86ae5dc84_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ea86ae5dc84_29.context = .yes ∧ e.party check_3ea86ae5dc84_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ea86ae5dc84_29.action = .yes ∧ qualification check_3ea86ae5dc84_29 e = .yes :=
  review_iff check_3ea86ae5dc84_29 e
example : tests check_3ea86ae5dc84_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
