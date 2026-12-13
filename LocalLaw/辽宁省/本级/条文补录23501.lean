import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第十四条（节选）　禁止在第十三条（三）、（四）项规定的管理范围内取水、取土、挖砂、兴建与输水工程无关的建筑物或者构筑物。
同一事项的主体范围与禁止行为
-/
def check_f03923fd2e64_14 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "在第十三条（三）、（四）项规定的管理范围内取水、取土、挖砂、兴建与输水工程无关的建筑物或者构筑物", .ban⟩
theorem rule_f03923fd2e64_14 (e : Evidence) :
    review check_f03923fd2e64_14 e = outcome check_f03923fd2e64_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f03923fd2e64_14.context = .yes ∧ e.party check_f03923fd2e64_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f03923fd2e64_14.action = .yes ∧ qualification check_f03923fd2e64_14 e = .yes :=
  review_iff check_f03923fd2e64_14 e
example : tests check_f03923fd2e64_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第二十九条（节选）　（五）负责作业批准的相关人员应当到作业现场审核作业票证，重点检查确认作业安全措施的落实情况；
同一事项的主体范围与履行义务
-/
def check_bc112a34703f_29 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（五）负责作业批准的相关人员", "", "到作业现场审核作业票证，重点检查确认作业安全措施的落实情况", .duty⟩
theorem rule_bc112a34703f_29 (e : Evidence) :
    review check_bc112a34703f_29 e = outcome check_bc112a34703f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc112a34703f_29.context = .yes ∧ e.party check_bc112a34703f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc112a34703f_29.action = .yes ∧ qualification check_bc112a34703f_29 e = .yes :=
  review_iff check_bc112a34703f_29 e
example : tests check_bc112a34703f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第十七条（节选）　（三）自觉尊重他人隐私等合法权益，不得非法公开他人个人信息；
同一事项的主体范围与禁止行为
-/
def check_20b8f0a91543_17 : Rule :=
  ⟨"（三）自觉尊重他人隐私等合法权益", "依原条核实的行为主体或事项", "", "非法公开他人个人信息", .ban⟩
theorem rule_20b8f0a91543_17 (e : Evidence) :
    review check_20b8f0a91543_17 e = outcome check_20b8f0a91543_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_20b8f0a91543_17.context = .yes ∧ e.party check_20b8f0a91543_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20b8f0a91543_17.action = .yes ∧ qualification check_20b8f0a91543_17 e = .yes :=
  review_iff check_20b8f0a91543_17 e
example : tests check_20b8f0a91543_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第三十八条（节选）　对建筑消防设施负有管理责任的单位，可以委托消防技术服务机构，按照国家标准、行业标准对建筑消防设施进行维护保养，确保建筑消防设施完好、有效。
同一事项的主体范围与选择办理
-/
def check_7de84bb45287_38 : Rule :=
  ⟨"对建筑消防设施负有管理责任的单位", "依原条核实的行为主体或事项", "", "委托消防技术服务机构，按照国家标准、行业标准对建筑消防设施进行维护保养，确保建筑消防设施完好、有效", .choice⟩
theorem rule_7de84bb45287_38 (e : Evidence) :
    review check_7de84bb45287_38 e = outcome check_7de84bb45287_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de84bb45287_38.context = .yes ∧ e.party check_7de84bb45287_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de84bb45287_38.action = .yes ∧ qualification check_7de84bb45287_38 e = .yes :=
  review_iff check_7de84bb45287_38 e
example : tests check_7de84bb45287_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第四十四条（节选）　对当事人与国家机关及其工作人员、村（居）民委员会及其成员之间的矛盾纠纷，涉及人员多、影响面广的矛盾纠纷，可能引发治安案件、刑事案件或者群体性事件的矛盾纠纷，人民调解组织应当及时向基层人民政府或者公安机关、行业主管部门报告，并配合做好疏导化解工作。
同一事项的主体范围与履行义务
-/
def check_6eb7027b236e_44 : Rule :=
  ⟨"对当事人与国家机关及其工作人员、村（居）民委员会及其成员之间的矛盾纠纷，涉及人员多、影响面广的矛盾纠纷，可能引发治安案件、刑事案件或者群体性事件的矛盾纠纷", "人民调解组织", "", "及时向基层人民政府或者公安机关、行业主管部门报告，并配合做好疏导化解工作", .duty⟩
theorem rule_6eb7027b236e_44 (e : Evidence) :
    review check_6eb7027b236e_44 e = outcome check_6eb7027b236e_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_6eb7027b236e_44.context = .yes ∧ e.party check_6eb7027b236e_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6eb7027b236e_44.action = .yes ∧ qualification check_6eb7027b236e_44 e = .yes :=
  review_iff check_6eb7027b236e_44 e
example : tests check_6eb7027b236e_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
