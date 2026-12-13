import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第二十七条（节选）　违反本条例第十九条规定，在已划定电动自行车集中停放场所或者临时停放点的区域，未在区域内停放妨碍其他车辆和行人通行的，由公安机关交通管理部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_0ad1a04685be_27 : Rule :=
  ⟨"违反本条例第十九条规定，在已划定电动自行车集中停放场所或者临时停放点的区域，未在区域内停放妨碍其他车辆和行人通行的", "由公安机关交通管理部门责令改正", .rectify⟩
theorem rule_0ad1a04685be_27 (e : Evidence) :
    inspectCase check_0ad1a04685be_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ad1a04685be_27.situation = .yes ∧ e.responseScope check_0ad1a04685be_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ad1a04685be_27.branch e = .yes ∧
    e.record check_0ad1a04685be_27.branch check_0ad1a04685be_27.response = .yes :=
  documented_iff check_0ad1a04685be_27 e
example : tests check_0ad1a04685be_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
