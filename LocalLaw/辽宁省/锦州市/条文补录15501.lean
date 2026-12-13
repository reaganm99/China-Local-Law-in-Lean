import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第二十二条（节选）　违反本条例规定，造成损失的，依法承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_d9fef56c45ff_22 : Rule :=
  ⟨"违反本条例规定，造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_d9fef56c45ff_22 (e : Evidence) :
    inspectCase check_d9fef56c45ff_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d9fef56c45ff_22.situation = .yes ∧ e.responseScope check_d9fef56c45ff_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d9fef56c45ff_22.branch e = .yes ∧
    e.record check_d9fef56c45ff_22.branch check_d9fef56c45ff_22.response = .yes :=
  documented_iff check_d9fef56c45ff_22 e
example : tests check_d9fef56c45ff_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第十七条（节选）　违反本条例第十一条规定，驾驶电动自行车上路行驶未悬挂号牌、不按照规定悬挂号牌或者故意遮挡、污损号牌的，由公安机关交通管理部门责令改正，处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ffa451c7b02c_17 : Rule :=
  ⟨"违反本条例第十一条规定，驾驶电动自行车上路行驶未悬挂号牌、不按照规定悬挂号牌或者故意遮挡、污损号牌的", "由公安机关交通管理部门责令改正，处二十元罚款", .impose⟩
theorem rule_ffa451c7b02c_17 (e : Evidence) :
    inspectCase check_ffa451c7b02c_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ffa451c7b02c_17.situation = .yes ∧ e.responseScope check_ffa451c7b02c_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ffa451c7b02c_17.branch e = .yes ∧
    e.record check_ffa451c7b02c_17.branch check_ffa451c7b02c_17.response = .yes :=
  documented_iff check_ffa451c7b02c_17 e
example : tests check_ffa451c7b02c_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
