import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第五十七条（节选）　市和区、县（市）人民政府及其有关主管部门工作人员应当恪尽职守，廉洁奉公，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1374f146715e_57 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区、县（市）人民政府及其有关主管部门工作人员", "", "恪尽职守，廉洁奉公", .duty⟩
theorem rule_1374f146715e_57 (e : Evidence) :
    review check_1374f146715e_57 e = outcome check_1374f146715e_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_1374f146715e_57.context = .yes ∧ e.party check_1374f146715e_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1374f146715e_57.action = .yes ∧ qualification check_1374f146715e_57 e = .yes :=
  review_iff check_1374f146715e_57 e
example : tests check_1374f146715e_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第四十三条（节选）　因自然灾害、恶劣气象条件或者重大安全事故以及其他突发事件，严重影响地铁安全的，地铁运营单位可以停止线路运营或者部分路段运营，组织乘客疏散，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7cf88e5d32b3_43 : Rule :=
  ⟨"因自然灾害、恶劣气象条件或者重大安全事故以及其他突发事件，严重影响地铁安全的", "地铁运营单位", "", "停止线路运营或者部分路段运营，组织乘客疏散", .choice⟩
theorem rule_7cf88e5d32b3_43 (e : Evidence) :
    review check_7cf88e5d32b3_43 e = outcome check_7cf88e5d32b3_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cf88e5d32b3_43.context = .yes ∧ e.party check_7cf88e5d32b3_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cf88e5d32b3_43.action = .yes ∧ qualification check_7cf88e5d32b3_43 e = .yes :=
  review_iff check_7cf88e5d32b3_43 e
example : tests check_7cf88e5d32b3_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第三十八条（节选）　任何单位或者个人对事故隐患或者安全生产违法行为，均有权向负有安全生产监督管理职责的部门报告或者举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0d54bd2d8dd6_38 : Rule :=
  ⟨"任何单位或者个人对事故隐患或者安全生产违法行为，均", "本分句依上下文确定的适用主体", "", "向负有安全生产监督管理职责的部门报告或者举报", .right⟩
theorem rule_0d54bd2d8dd6_38 (e : Evidence) :
    review check_0d54bd2d8dd6_38 e = outcome check_0d54bd2d8dd6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d54bd2d8dd6_38.context = .yes ∧ e.party check_0d54bd2d8dd6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d54bd2d8dd6_38.action = .yes ∧ qualification check_0d54bd2d8dd6_38 e = .yes :=
  review_iff check_0d54bd2d8dd6_38 e
example : tests check_0d54bd2d8dd6_38 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第三十五条（节选）　禁止向水体排放油类、酸液、碱液、剧毒废液。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f52b376657da_35 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向水体排放油类、酸液、碱液、剧毒废液", .ban⟩
theorem rule_f52b376657da_35 (e : Evidence) :
    review check_f52b376657da_35 e = outcome check_f52b376657da_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f52b376657da_35.context = .yes ∧ e.party check_f52b376657da_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f52b376657da_35.action = .yes ∧ qualification check_f52b376657da_35 e = .yes :=
  review_iff check_f52b376657da_35 e
example : tests check_f52b376657da_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第三十六条（节选）　社会信用主体享有查询自身社会信用信息的权利，有权通过信用网站或者服务窗口查询自身公共信用信息。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7964b1f8de6f_36 : Rule :=
  ⟨"社会信用主体享有查询自身社会信用信息的权利，", "本分句依上下文确定的适用主体", "", "通过信用网站或者服务窗口查询自身公共信用信息", .right⟩
theorem rule_7964b1f8de6f_36 (e : Evidence) :
    review check_7964b1f8de6f_36 e = outcome check_7964b1f8de6f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7964b1f8de6f_36.context = .yes ∧ e.party check_7964b1f8de6f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7964b1f8de6f_36.action = .yes ∧ qualification check_7964b1f8de6f_36 e = .yes :=
  review_iff check_7964b1f8de6f_36 e
example : tests check_7964b1f8de6f_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
