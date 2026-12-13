import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第三十条（节选）　违反本条例规定，法律、法规规定由有关行政主管部门实施处罚的，有关行政主管部门应当依法处罚。
处罚条件及认定核对
-/
def check_96d06283357f_30 : Rule :=
  ⟨"违反本条例规定，法律、法规规定由有关行政主管部门实施处罚的", "有关行政主管部门应当依法处罚", .impose⟩
theorem rule_96d06283357f_30 (e : Evidence) :
    inspectCase check_96d06283357f_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_96d06283357f_30.situation = .yes ∧ e.responseScope check_96d06283357f_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_96d06283357f_30.branch e = .yes ∧
    e.record check_96d06283357f_30.branch check_96d06283357f_30.response = .yes :=
  documented_iff check_96d06283357f_30 e
example : tests check_96d06283357f_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
