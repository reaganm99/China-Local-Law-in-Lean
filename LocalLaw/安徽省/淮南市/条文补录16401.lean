import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第十五条（节选）　行政审批机关办理行政审批，除法律、行政法规另有规定外，不得收取任何费用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e9bc235eedd_15 : Rule :=
  ⟨"行政审批机关办理行政审批，除法律、行政法规另有规定外，", "本分句依上下文确定的适用主体", "", "收取任何费用", .ban⟩
theorem rule_0e9bc235eedd_15 (e : Evidence) :
    review check_0e9bc235eedd_15 e = outcome check_0e9bc235eedd_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e9bc235eedd_15.context = .yes ∧ e.party check_0e9bc235eedd_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e9bc235eedd_15.action = .yes ∧ qualification check_0e9bc235eedd_15 e = .yes :=
  review_iff check_0e9bc235eedd_15 e
example : tests check_0e9bc235eedd_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第十四条（节选）　未达到依法必须招标的规模和标准的工程建设项目，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ce3e65f7da7d_14 : Rule :=
  ⟨"未达到依法", "本分句依上下文确定的适用主体", "", "招标的规模和标准的工程建设项目", .duty⟩
theorem rule_ce3e65f7da7d_14 (e : Evidence) :
    review check_ce3e65f7da7d_14 e = outcome check_ce3e65f7da7d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce3e65f7da7d_14.context = .yes ∧ e.party check_ce3e65f7da7d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce3e65f7da7d_14.action = .yes ∧ qualification check_ce3e65f7da7d_14 e = .yes :=
  review_iff check_ce3e65f7da7d_14 e
example : tests check_ce3e65f7da7d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第三十条（节选）　限制养犬区内禁止从事犬只经营性养殖活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78121957ff9c_30 : Rule :=
  ⟨"限制养犬区内", "本分句依上下文确定的适用主体", "", "从事犬只经营性养殖活动", .ban⟩
theorem rule_78121957ff9c_30 (e : Evidence) :
    review check_78121957ff9c_30 e = outcome check_78121957ff9c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_78121957ff9c_30.context = .yes ∧ e.party check_78121957ff9c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78121957ff9c_30.action = .yes ∧ qualification check_78121957ff9c_30 e = .yes :=
  review_iff check_78121957ff9c_30 e
example : tests check_78121957ff9c_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第三十一条（节选）　禁止在住宅区内从事犬只销售、诊疗、展览、寄养、美容、训练等经营活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78121957ff9c_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在住宅区内从事犬只销售、诊疗、展览、寄养、美容、训练等经营活动", .ban⟩
theorem rule_78121957ff9c_31 (e : Evidence) :
    review check_78121957ff9c_31 e = outcome check_78121957ff9c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_78121957ff9c_31.context = .yes ∧ e.party check_78121957ff9c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78121957ff9c_31.action = .yes ∧ qualification check_78121957ff9c_31 e = .yes :=
  review_iff check_78121957ff9c_31 e
example : tests check_78121957ff9c_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第二十二条（节选）　未租赁保障性住房且符合本条例第十九条规定条件的住房困难家庭，可以申请货币补贴。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9e2aeb89dcff_22 : Rule :=
  ⟨"未租赁保障性住房且符合本条例第十九条规定条件的住房困难家庭，", "本分句依上下文确定的适用主体", "", "申请货币补贴", .choice⟩
theorem rule_9e2aeb89dcff_22 (e : Evidence) :
    review check_9e2aeb89dcff_22 e = outcome check_9e2aeb89dcff_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e2aeb89dcff_22.context = .yes ∧ e.party check_9e2aeb89dcff_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e2aeb89dcff_22.action = .yes ∧ qualification check_9e2aeb89dcff_22 e = .yes :=
  review_iff check_9e2aeb89dcff_22 e
example : tests check_9e2aeb89dcff_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第十四条（节选）　学前教育机构工作人员应当尊重、爱护学龄前儿童，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ce006ee71984_14 : Rule :=
  ⟨"本条适用范围与共同条件", "学前教育机构工作人员", "", "尊重、爱护学龄前儿童", .duty⟩
theorem rule_ce006ee71984_14 (e : Evidence) :
    review check_ce006ee71984_14 e = outcome check_ce006ee71984_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce006ee71984_14.context = .yes ∧ e.party check_ce006ee71984_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce006ee71984_14.action = .yes ∧ qualification check_ce006ee71984_14 e = .yes :=
  review_iff check_ce006ee71984_14 e
example : tests check_ce006ee71984_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第十四条（节选）　住宅小区建设单位在交房时应当同步将竣工验收后的相关消防资料移交物业管理或者服务单位。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_27fbc8545fb0_14 : Rule :=
  ⟨"住宅小区建设单位在交房时", "本分句依上下文确定的适用主体", "", "同步将竣工验收后的相关消防资料移交物业管理或者服务单位", .duty⟩
theorem rule_27fbc8545fb0_14 (e : Evidence) :
    review check_27fbc8545fb0_14 e = outcome check_27fbc8545fb0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_27fbc8545fb0_14.context = .yes ∧ e.party check_27fbc8545fb0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27fbc8545fb0_14.action = .yes ∧ qualification check_27fbc8545fb0_14 e = .yes :=
  review_iff check_27fbc8545fb0_14 e
example : tests check_27fbc8545fb0_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
