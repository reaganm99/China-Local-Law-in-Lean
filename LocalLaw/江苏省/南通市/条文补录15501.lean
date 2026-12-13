import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第五十八条（节选）　违反本条例第三十一条规定，擅自设置、撤除道路临时停车泊位，或者设置影响机动车在道路临时停车泊位内停车的障碍物的，由公安机关交通管理部门责令改正，处五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ce0b4a0c23b1_58 : Rule :=
  ⟨"违反本条例第三十一条规定，擅自设置、撤除道路临时停车泊位，或者设置影响机动车在道路临时停车泊位内停车的障碍物的", "由公安机关交通管理部门责令改正，处五百元罚款", .impose⟩
theorem rule_ce0b4a0c23b1_58 (e : Evidence) :
    inspectCase check_ce0b4a0c23b1_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce0b4a0c23b1_58.situation = .yes ∧ e.responseScope check_ce0b4a0c23b1_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce0b4a0c23b1_58.branch e = .yes ∧
    e.record check_ce0b4a0c23b1_58.branch check_ce0b4a0c23b1_58.response = .yes :=
  documented_iff check_ce0b4a0c23b1_58 e
example : tests check_ce0b4a0c23b1_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第六十四条（节选）　违反本条例第四十九条规定，在城市道路规划红线与建筑物之间开放式场地上的停车泊位，未按照停车种类、停车方向、停车标线有序停车的，由公安机关交通管理部门责令改正，处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ce0b4a0c23b1_64 : Rule :=
  ⟨"违反本条例第四十九条规定，在城市道路规划红线与建筑物之间开放式场地上的停车泊位，未按照停车种类、停车方向、停车标线有序停车的", "由公安机关交通管理部门责令改正，处五十元罚款", .impose⟩
theorem rule_ce0b4a0c23b1_64 (e : Evidence) :
    inspectCase check_ce0b4a0c23b1_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce0b4a0c23b1_64.situation = .yes ∧ e.responseScope check_ce0b4a0c23b1_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce0b4a0c23b1_64.branch e = .yes ∧
    e.record check_ce0b4a0c23b1_64.branch check_ce0b4a0c23b1_64.response = .yes :=
  documented_iff check_ce0b4a0c23b1_64 e
example : tests check_ce0b4a0c23b1_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
