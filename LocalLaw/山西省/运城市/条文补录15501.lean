import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第三十四条（节选）　违反本条例第十九条第一项规定，电动自行车驾驶人或者乘坐人员未佩戴安全头盔的，由公安机关交通管理部门责令改正，并处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d2a646298fb4_34 : Rule :=
  ⟨"违反本条例第十九条第一项规定，电动自行车驾驶人或者乘坐人员未佩戴安全头盔的", "由公安机关交通管理部门责令改正，并处二十元罚款", .impose⟩
theorem rule_d2a646298fb4_34 (e : Evidence) :
    inspectCase check_d2a646298fb4_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2a646298fb4_34.situation = .yes ∧ e.responseScope check_d2a646298fb4_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2a646298fb4_34.branch e = .yes ∧
    e.record check_d2a646298fb4_34.branch check_d2a646298fb4_34.response = .yes :=
  documented_iff check_d2a646298fb4_34 e
example : tests check_d2a646298fb4_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第三十五条（节选）　违反本条例第十九条第二项规定，电动自行车驾驶人未按要求悬挂号牌，或者故意遮挡、污损、伪造、变造号牌的，由公安机关交通管理部门责令改正，并处五十元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_d2a646298fb4_35 : Rule :=
  ⟨"违反本条例第十九条第二项规定，电动自行车驾驶人未按要求悬挂号牌，或者故意遮挡、污损、伪造、变造号牌的", "由公安机关交通管理部门责令改正，并处五十元罚款", .impose⟩
theorem rule_d2a646298fb4_35 (e : Evidence) :
    inspectCase check_d2a646298fb4_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2a646298fb4_35.situation = .yes ∧ e.responseScope check_d2a646298fb4_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2a646298fb4_35.branch e = .yes ∧
    e.record check_d2a646298fb4_35.branch check_d2a646298fb4_35.response = .yes :=
  documented_iff check_d2a646298fb4_35 e
example : tests check_d2a646298fb4_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第三十六条（节选）　违反本条例第十九条第四项规定，电动自行车驾驶人逆向行驶的，由公安机关交通管理部门责令改正，并处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_d2a646298fb4_36 : Rule :=
  ⟨"违反本条例第十九条第四项规定，电动自行车驾驶人逆向行驶的", "由公安机关交通管理部门责令改正，并处二十元罚款", .impose⟩
theorem rule_d2a646298fb4_36 (e : Evidence) :
    inspectCase check_d2a646298fb4_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2a646298fb4_36.situation = .yes ∧ e.responseScope check_d2a646298fb4_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2a646298fb4_36.branch e = .yes ∧
    e.record check_d2a646298fb4_36.branch check_d2a646298fb4_36.response = .yes :=
  documented_iff check_d2a646298fb4_36 e
example : tests check_d2a646298fb4_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
