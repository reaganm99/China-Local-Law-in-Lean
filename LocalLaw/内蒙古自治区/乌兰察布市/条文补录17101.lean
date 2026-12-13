import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四十四条（节选）　依照城乡规划相关规定应当给予行政处罚，而有关城乡规划行政主管部门不给予行政处罚的，上级人民政府城乡规划行政主管部门有权责令其作出行政处罚决定或者建议有关人民政府责令其给予行政处罚。
明列前提下的处罚条件及认定核对
-/
def check_4e29d5ce8ad7_44 : Rule :=
  ⟨"依照城乡规划相关规定应当给予行政处罚，而有关城乡规划行政主管部门不给予行政处罚的", "上级人民政府城乡规划行政主管部门有权责令其作出行政处罚决定或者建议有关人民政府责令其给予行政处罚", .impose⟩
theorem rule_4e29d5ce8ad7_44 (e : Evidence) :
    inspectCase check_4e29d5ce8ad7_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4e29d5ce8ad7_44.situation = .yes ∧ e.responseScope check_4e29d5ce8ad7_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4e29d5ce8ad7_44.branch e = .yes ∧
    e.record check_4e29d5ce8ad7_44.branch check_4e29d5ce8ad7_44.response = .yes :=
  documented_iff check_4e29d5ce8ad7_44 e
example : tests check_4e29d5ce8ad7_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
