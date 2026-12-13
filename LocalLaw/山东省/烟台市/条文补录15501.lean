import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第四十四条（节选）　违反本条例第三十一条第二项规定，擅自占用道路或者其他公共区域从事停车收费活动的，由公安机关交通管理、城市管理、市场监督管理等部门依照相关法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_1bd7a1e7e2e0_44 : Rule :=
  ⟨"违反本条例第三十一条第二项规定，擅自占用道路或者其他公共区域从事停车收费活动的", "由公安机关交通管理、城市管理、市场监督管理等部门依照相关法律、法规的规定处罚", .impose⟩
theorem rule_1bd7a1e7e2e0_44 (e : Evidence) :
    inspectCase check_1bd7a1e7e2e0_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1bd7a1e7e2e0_44.situation = .yes ∧ e.responseScope check_1bd7a1e7e2e0_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1bd7a1e7e2e0_44.branch e = .yes ∧
    e.record check_1bd7a1e7e2e0_44.branch check_1bd7a1e7e2e0_44.response = .yes :=
  documented_iff check_1bd7a1e7e2e0_44 e
example : tests check_1bd7a1e7e2e0_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第四十五条（节选）　违反本条例第三十一条第三项规定，擅自在未取得所有权或者专属使用权的停车位上设置地桩、地锁以及其他障碍物的，由公安机关交通管理或者城市管理部门责令限期改正，处五百元的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_1bd7a1e7e2e0_45 : Rule :=
  ⟨"违反本条例第三十一条第三项规定，擅自在未取得所有权或者专属使用权的停车位上设置地桩、地锁以及其他障碍物的", "由公安机关交通管理或者城市管理部门责令限期改正，处五百元的罚款", .impose⟩
theorem rule_1bd7a1e7e2e0_45 (e : Evidence) :
    inspectCase check_1bd7a1e7e2e0_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1bd7a1e7e2e0_45.situation = .yes ∧ e.responseScope check_1bd7a1e7e2e0_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1bd7a1e7e2e0_45.branch e = .yes ∧
    e.record check_1bd7a1e7e2e0_45.branch check_1bd7a1e7e2e0_45.response = .yes :=
  documented_iff check_1bd7a1e7e2e0_45 e
example : tests check_1bd7a1e7e2e0_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第四十六条（节选）　违反本条例规定，房屋使用安全责任人不履行房屋安全管理相关义务，造成事故或者损失的，依法承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_07aa9b60418a_46 : Rule :=
  ⟨"违反本条例规定，房屋使用安全责任人不履行房屋安全管理相关义务，造成事故或者损失的", "依法承担民事责任", .liability⟩
theorem rule_07aa9b60418a_46 (e : Evidence) :
    inspectCase check_07aa9b60418a_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07aa9b60418a_46.situation = .yes ∧ e.responseScope check_07aa9b60418a_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07aa9b60418a_46.branch e = .yes ∧
    e.record check_07aa9b60418a_46.branch check_07aa9b60418a_46.response = .yes :=
  documented_iff check_07aa9b60418a_46 e
example : tests check_07aa9b60418a_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第五十条（节选）　违反本条例第十七条规定，有干扰海上无线电秩序行为的，由海事、无线电管理、公安、海警等部门和机构依照相关法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f8f28f0c95a6_50 : Rule :=
  ⟨"违反本条例第十七条规定，有干扰海上无线电秩序行为的", "由海事、无线电管理、公安、海警等部门和机构依照相关法律、法规的规定处罚", .impose⟩
theorem rule_f8f28f0c95a6_50 (e : Evidence) :
    inspectCase check_f8f28f0c95a6_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8f28f0c95a6_50.situation = .yes ∧ e.responseScope check_f8f28f0c95a6_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8f28f0c95a6_50.branch e = .yes ∧
    e.record check_f8f28f0c95a6_50.branch check_f8f28f0c95a6_50.response = .yes :=
  documented_iff check_f8f28f0c95a6_50 e
example : tests check_f8f28f0c95a6_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第五十一条（节选）　违反本条例第四十条规定，利用游艇从事休闲渔业、捕捞、养殖辅助等活动的，由海事、海洋发展和渔业、公安、海警等部门和机构依照相关法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_f8f28f0c95a6_51 : Rule :=
  ⟨"违反本条例第四十条规定，利用游艇从事休闲渔业、捕捞、养殖辅助等活动的", "由海事、海洋发展和渔业、公安、海警等部门和机构依照相关法律、法规的规定处罚", .impose⟩
theorem rule_f8f28f0c95a6_51 (e : Evidence) :
    inspectCase check_f8f28f0c95a6_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f8f28f0c95a6_51.situation = .yes ∧ e.responseScope check_f8f28f0c95a6_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f8f28f0c95a6_51.branch e = .yes ∧
    e.record check_f8f28f0c95a6_51.branch check_f8f28f0c95a6_51.response = .yes :=
  documented_iff check_f8f28f0c95a6_51 e
example : tests check_f8f28f0c95a6_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
