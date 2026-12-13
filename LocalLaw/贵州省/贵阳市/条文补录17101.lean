import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第十六条（节选）　医疗保健、计划生育技术服务机构出具虚假医学鉴定、诊断结果的，由县级以上人民政府卫生和计划生育行政主管部门对直接负责的主管人员以及直接责任人员给予行政处分；
明列前提下的处分对象及认定核对
-/
def check_4eca6855f486_16 : Rule :=
  ⟨"医疗保健、计划生育技术服务机构出具虚假医学鉴定、诊断结果的", "由县级以上人民政府卫生和计划生育行政主管部门对直接负责的主管人员以及直接责任人员给予行政处分", .discipline⟩
theorem rule_4eca6855f486_16 (e : Evidence) :
    inspectCase check_4eca6855f486_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4eca6855f486_16.situation = .yes ∧ e.responseScope check_4eca6855f486_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4eca6855f486_16.branch e = .yes ∧
    e.record check_4eca6855f486_16.branch check_4eca6855f486_16.response = .yes :=
  documented_iff check_4eca6855f486_16 e
example : tests check_4eca6855f486_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
