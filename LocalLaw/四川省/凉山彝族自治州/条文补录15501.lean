import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第二十八条（节选）　违反本条例第十九条规定，擅自合并、撤销政府举办的中医医疗机构或者改变其医疗性质的，由上一级人民政府责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_570e1d1c54eb_28 : Rule :=
  ⟨"违反本条例第十九条规定，擅自合并、撤销政府举办的中医医疗机构或者改变其医疗性质的", "由上一级人民政府责令限期改正", .rectify⟩
theorem rule_570e1d1c54eb_28 (e : Evidence) :
    inspectCase check_570e1d1c54eb_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_570e1d1c54eb_28.situation = .yes ∧ e.responseScope check_570e1d1c54eb_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_570e1d1c54eb_28.branch e = .yes ∧
    e.record check_570e1d1c54eb_28.branch check_570e1d1c54eb_28.response = .yes :=
  documented_iff check_570e1d1c54eb_28 e
example : tests check_570e1d1c54eb_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二十八条（节选）　违反本条例第十五条第二款规定，伪造、变造电动自行车行驶证、号牌的，由公安机关收缴伪造、变造的电动自行车行驶证、号牌，处五百元以上一千元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_023a6a3a325c_28 : Rule :=
  ⟨"违反本条例第十五条第二款规定，伪造、变造电动自行车行驶证、号牌的", "由公安机关收缴伪造、变造的电动自行车行驶证、号牌，处五百元以上一千元以下罚款", .impose⟩
theorem rule_023a6a3a325c_28 (e : Evidence) :
    inspectCase check_023a6a3a325c_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_023a6a3a325c_28.situation = .yes ∧ e.responseScope check_023a6a3a325c_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_023a6a3a325c_28.branch e = .yes ∧
    e.record check_023a6a3a325c_28.branch check_023a6a3a325c_28.response = .yes :=
  documented_iff check_023a6a3a325c_28 e
example : tests check_023a6a3a325c_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二十九条（节选）　违反本条例第十六条第二项规定，未佩戴安全头盔驾驶电动自行车的，由公安机关责令改正，处警告或者五元以上三十元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_023a6a3a325c_29 : Rule :=
  ⟨"违反本条例第十六条第二项规定，未佩戴安全头盔驾驶电动自行车的", "由公安机关责令改正，处警告或者五元以上三十元以下罚款", .impose⟩
theorem rule_023a6a3a325c_29 (e : Evidence) :
    inspectCase check_023a6a3a325c_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_023a6a3a325c_29.situation = .yes ∧ e.responseScope check_023a6a3a325c_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_023a6a3a325c_29.branch e = .yes ∧
    e.record check_023a6a3a325c_29.branch check_023a6a3a325c_29.response = .yes :=
  documented_iff check_023a6a3a325c_29 e
example : tests check_023a6a3a325c_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第三十条（节选）　违反本条例第二十二条规定，在道路以内乱停乱放电动自行车的，由公安机关责令改正；
明示条件分句·责令事项及前提核对
-/
def check_023a6a3a325c_30 : Rule :=
  ⟨"违反本条例第二十二条规定，在道路以内乱停乱放电动自行车的", "由公安机关责令改正", .rectify⟩
theorem rule_023a6a3a325c_30 (e : Evidence) :
    inspectCase check_023a6a3a325c_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_023a6a3a325c_30.situation = .yes ∧ e.responseScope check_023a6a3a325c_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_023a6a3a325c_30.branch e = .yes ∧
    e.record check_023a6a3a325c_30.branch check_023a6a3a325c_30.response = .yes :=
  documented_iff check_023a6a3a325c_30 e
example : tests check_023a6a3a325c_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第三十一条（节选）　违反本条例第二十三条规定，电动自行车充（换）电场所管理者未履行消防安全职责的，由消防救援部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_023a6a3a325c_31 : Rule :=
  ⟨"违反本条例第二十三条规定，电动自行车充（换）电场所管理者未履行消防安全职责的", "由消防救援部门责令限期改正", .rectify⟩
theorem rule_023a6a3a325c_31 (e : Evidence) :
    inspectCase check_023a6a3a325c_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_023a6a3a325c_31.situation = .yes ∧ e.responseScope check_023a6a3a325c_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_023a6a3a325c_31.branch e = .yes ∧
    e.record check_023a6a3a325c_31.branch check_023a6a3a325c_31.response = .yes :=
  documented_iff check_023a6a3a325c_31 e
example : tests check_023a6a3a325c_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
