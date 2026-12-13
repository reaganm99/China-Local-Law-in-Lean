import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第二十六条（节选）　爱国卫生工作人员滥用职权，玩忽职守，徇私舞弊的，由其所在单位或上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_42d0ff8b8187_26 : Rule :=
  ⟨"爱国卫生工作人员滥用职权，玩忽职守，徇私舞弊的", "由其所在单位或上级主管部门给予行政处分", .discipline⟩
theorem rule_42d0ff8b8187_26 (e : Evidence) :
    inspectCase check_42d0ff8b8187_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42d0ff8b8187_26.situation = .yes ∧ e.responseScope check_42d0ff8b8187_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42d0ff8b8187_26.branch e = .yes ∧
    e.record check_42d0ff8b8187_26.branch check_42d0ff8b8187_26.response = .yes :=
  documented_iff check_42d0ff8b8187_26 e
example : tests check_42d0ff8b8187_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第二十七条（节选）　违反本办法规定的行为，本办法未设定处罚，相关法律法规已设定处罚的，从其规定。
处理依据转引核对
-/
def check_42d0ff8b8187_27 : Rule :=
  ⟨"违反本办法规定的行为，本办法未设定处罚，相关法律法规已设定处罚的", "从其规定", .refer⟩
theorem rule_42d0ff8b8187_27 (e : Evidence) :
    inspectCase check_42d0ff8b8187_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42d0ff8b8187_27.situation = .yes ∧ e.responseScope check_42d0ff8b8187_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42d0ff8b8187_27.branch e = .yes ∧
    e.record check_42d0ff8b8187_27.branch check_42d0ff8b8187_27.response = .yes :=
  documented_iff check_42d0ff8b8187_27 e
example : tests check_42d0ff8b8187_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
