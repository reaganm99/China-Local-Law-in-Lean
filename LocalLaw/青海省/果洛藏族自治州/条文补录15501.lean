import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第四十八条（节选）　州、县人民政府藏医药主管部门及其他相关部门未履行本条例规定的职责的，由本级人民政府或者上级人民政府有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_ce04c12af57f_48 : Rule :=
  ⟨"州、县人民政府藏医药主管部门及其他相关部门未履行本条例规定的职责的", "由本级人民政府或者上级人民政府有关部门责令改正", .rectify⟩
theorem rule_ce04c12af57f_48 (e : Evidence) :
    inspectCase check_ce04c12af57f_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce04c12af57f_48.situation = .yes ∧ e.responseScope check_ce04c12af57f_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce04c12af57f_48.branch e = .yes ∧
    e.record check_ce04c12af57f_48.branch check_ce04c12af57f_48.response = .yes :=
  documented_iff check_ce04c12af57f_48 e
example : tests check_ce04c12af57f_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
