import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第三十条（节选）　城市公园行政主管部门、管理机构以及其他有关管理部门的工作人员违反本条例规定，在城市公园管理过程中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_216f9cbd1eb5_30 : Rule :=
  ⟨"城市公园行政主管部门、管理机构以及其他有关管理部门的工作人员违反本条例规定，在城市公园管理过程中玩忽职守、滥用职权、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_216f9cbd1eb5_30 (e : Evidence) :
    inspectCase check_216f9cbd1eb5_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_216f9cbd1eb5_30.situation = .yes ∧ e.responseScope check_216f9cbd1eb5_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_216f9cbd1eb5_30.branch e = .yes ∧
    e.record check_216f9cbd1eb5_30.branch check_216f9cbd1eb5_30.response = .yes :=
  documented_iff check_216f9cbd1eb5_30 e
example : tests check_216f9cbd1eb5_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
