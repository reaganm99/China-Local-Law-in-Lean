import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第二十七条（节选）　违反本条例规定，驾驶拆除或者损坏消声器、加装排气管等擅自改装的机动车轰鸣、疾驶，机动车运行时未按照规定使用声响装置，或者违反禁止机动车行驶和使用声响装置的路段和时间规定的，由公安机关交通管理部门依照有关道路交通安全的法律法规处罚。
明示条件分句·处罚条件及认定核对
-/
def check_8a2ee72a6d2a_27 : Rule :=
  ⟨"违反本条例规定，驾驶拆除或者损坏消声器、加装排气管等擅自改装的机动车轰鸣、疾驶，机动车运行时未按照规定使用声响装置，或者违反禁止机动车行驶和使用声响装置的路段和时间规定的", "由公安机关交通管理部门依照有关道路交通安全的法律法规处罚", .impose⟩
theorem rule_8a2ee72a6d2a_27 (e : Evidence) :
    inspectCase check_8a2ee72a6d2a_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a2ee72a6d2a_27.situation = .yes ∧ e.responseScope check_8a2ee72a6d2a_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a2ee72a6d2a_27.branch e = .yes ∧
    e.record check_8a2ee72a6d2a_27.branch check_8a2ee72a6d2a_27.response = .yes :=
  documented_iff check_8a2ee72a6d2a_27 e
example : tests check_8a2ee72a6d2a_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第五十四条（节选）　违反本条例第十一条第二款规定，使用伪造、变造、失效的非机动车号牌、登记证或者使用其他非机动车号牌、登记证的，由公安机关交通管理部门收缴非机动车号牌、登记证，处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_5d7f81370d13_54 : Rule :=
  ⟨"违反本条例第十一条第二款规定，使用伪造、变造、失效的非机动车号牌、登记证或者使用其他非机动车号牌、登记证的", "由公安机关交通管理部门收缴非机动车号牌、登记证，处五十元罚款", .impose⟩
theorem rule_5d7f81370d13_54 (e : Evidence) :
    inspectCase check_5d7f81370d13_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d7f81370d13_54.situation = .yes ∧ e.responseScope check_5d7f81370d13_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d7f81370d13_54.branch e = .yes ∧
    e.record check_5d7f81370d13_54.branch check_5d7f81370d13_54.response = .yes :=
  documented_iff check_5d7f81370d13_54 e
example : tests check_5d7f81370d13_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第五十五条（节选）　违反本条例第十二条规定的，由公安机关交通管理部门处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_5d7f81370d13_55 : Rule :=
  ⟨"违反本条例第十二条规定的", "由公安机关交通管理部门处五十元罚款", .impose⟩
theorem rule_5d7f81370d13_55 (e : Evidence) :
    inspectCase check_5d7f81370d13_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d7f81370d13_55.situation = .yes ∧ e.responseScope check_5d7f81370d13_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d7f81370d13_55.branch e = .yes ∧
    e.record check_5d7f81370d13_55.branch check_5d7f81370d13_55.response = .yes :=
  documented_iff check_5d7f81370d13_55 e
example : tests check_5d7f81370d13_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第五十九条（节选）　违反本条例第三十三条第一项规定的，由公安机关交通管理部门处三十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_5d7f81370d13_59 : Rule :=
  ⟨"违反本条例第三十三条第一项规定的", "由公安机关交通管理部门处三十元罚款", .impose⟩
theorem rule_5d7f81370d13_59 (e : Evidence) :
    inspectCase check_5d7f81370d13_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d7f81370d13_59.situation = .yes ∧ e.responseScope check_5d7f81370d13_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d7f81370d13_59.branch e = .yes ∧
    e.record check_5d7f81370d13_59.branch check_5d7f81370d13_59.response = .yes :=
  documented_iff check_5d7f81370d13_59 e
example : tests check_5d7f81370d13_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
