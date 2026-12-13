import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第二十九条（节选）　违反本条例第十一条第二款规定，市场开办者未按照规定建立入场销售者档案并及时更新的，由市场监督管理部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
责令事项及前提核对
-/
def check_c6dcdc1f69a7_29 : Rule :=
  ⟨"违反本条例第十一条第二款规定，市场开办者未按照规定建立入场销售者档案并及时更新的", "由市场监督管理部门责令改正", .rectify⟩
theorem rule_c6dcdc1f69a7_29 (e : Evidence) :
    inspectCase check_c6dcdc1f69a7_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6dcdc1f69a7_29.situation = .yes ∧ e.responseScope check_c6dcdc1f69a7_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6dcdc1f69a7_29.branch e = .yes ∧
    e.record check_c6dcdc1f69a7_29.branch check_c6dcdc1f69a7_29.response = .yes :=
  documented_iff check_c6dcdc1f69a7_29 e
example : tests check_c6dcdc1f69a7_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
