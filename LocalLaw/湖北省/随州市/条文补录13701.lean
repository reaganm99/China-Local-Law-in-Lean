import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第二十三条（节选）　违反本条例第十四条规定，因养护责任人无故未及时报告，造成古银杏树死亡的，由古银杏树主管部门追缴该古银杏树的全部养护补助，可以处每棵1千元以上5千元以下罚款。
处罚条件及认定核对
-/
def check_c530c4d65959_23 : Rule :=
  ⟨"违反本条例第十四条规定，因养护责任人无故未及时报告，造成古银杏树死亡的", "由古银杏树主管部门追缴该古银杏树的全部养护补助，可以处每棵1千元以上5千元以下罚款", .impose⟩
theorem rule_c530c4d65959_23 (e : Evidence) :
    inspectCase check_c530c4d65959_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c530c4d65959_23.situation = .yes ∧ e.responseScope check_c530c4d65959_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c530c4d65959_23.branch e = .yes ∧
    e.record check_c530c4d65959_23.branch check_c530c4d65959_23.response = .yes :=
  documented_iff check_c530c4d65959_23 e
example : tests check_c530c4d65959_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
