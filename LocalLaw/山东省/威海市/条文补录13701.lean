import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第四十条（节选）　违反本条例第十九条规定，车辆违反规定在岛上行驶，不按照规定的时间、区域通行的，由刘公岛管理机构依照《中华人民共和国道路交通安全法》等有关规定予以处罚。
处罚条件及认定核对
-/
def check_c4c35e0d212c_40 : Rule :=
  ⟨"违反本条例第十九条规定，车辆违反规定在岛上行驶，不按照规定的时间、区域通行的", "由刘公岛管理机构依照《中华人民共和国道路交通安全法》等有关规定予以处罚", .impose⟩
theorem rule_c4c35e0d212c_40 (e : Evidence) :
    inspectCase check_c4c35e0d212c_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4c35e0d212c_40.situation = .yes ∧ e.responseScope check_c4c35e0d212c_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4c35e0d212c_40.branch e = .yes ∧
    e.record check_c4c35e0d212c_40.branch check_c4c35e0d212c_40.response = .yes :=
  documented_iff check_c4c35e0d212c_40 e
example : tests check_c4c35e0d212c_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第二十九条（节选）　违反本条例第十七条规定，未取得采矿权擅自开采温泉资源的，由自然资源主管部门依照《中华人民共和国矿产资源法》的有关规定予以处罚。
处罚条件及认定核对
-/
def check_5aebaae81f5b_29 : Rule :=
  ⟨"违反本条例第十七条规定，未取得采矿权擅自开采温泉资源的", "由自然资源主管部门依照《中华人民共和国矿产资源法》的有关规定予以处罚", .impose⟩
theorem rule_5aebaae81f5b_29 (e : Evidence) :
    inspectCase check_5aebaae81f5b_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5aebaae81f5b_29.situation = .yes ∧ e.responseScope check_5aebaae81f5b_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5aebaae81f5b_29.branch e = .yes ∧
    e.record check_5aebaae81f5b_29.branch check_5aebaae81f5b_29.response = .yes :=
  documented_iff check_5aebaae81f5b_29 e
example : tests check_5aebaae81f5b_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
