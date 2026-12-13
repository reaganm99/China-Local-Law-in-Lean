import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第四十三条（节选）　违反本条例第三十三条第三款规定，互联网租赁非机动车经营企业未及时将违规停放的车辆整理到互联网租赁非机动车停放点停放以及及时回收故障、破损车辆的，公安机关交通管理部门或者城市管理主管部门按照职责，对互联网租赁非机动车经营企业进行警告，责令改正；
明示条件分句·责令事项及前提核对
-/
def check_b1f0c753829c_43 : Rule :=
  ⟨"违反本条例第三十三条第三款规定，互联网租赁非机动车经营企业未及时将违规停放的车辆整理到互联网租赁非机动车停放点停放以及及时回收故障、破损车辆的", "公安机关交通管理部门或者城市管理主管部门按照职责，对互联网租赁非机动车经营企业进行警告，责令改正", .rectify⟩
theorem rule_b1f0c753829c_43 (e : Evidence) :
    inspectCase check_b1f0c753829c_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1f0c753829c_43.situation = .yes ∧ e.responseScope check_b1f0c753829c_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1f0c753829c_43.branch e = .yes ∧
    e.record check_b1f0c753829c_43.branch check_b1f0c753829c_43.response = .yes :=
  documented_iff check_b1f0c753829c_43 e
example : tests check_b1f0c753829c_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第二十九条（节选）　违反本规定第十九条，辱骂、威胁或者殴打、故意伤害护林员和有关工作人员的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_58940e2b3e6b_29 : Rule :=
  ⟨"违反本规定第十九条，辱骂、威胁或者殴打、故意伤害护林员和有关工作人员的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚", .impose⟩
theorem rule_58940e2b3e6b_29 (e : Evidence) :
    inspectCase check_58940e2b3e6b_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_58940e2b3e6b_29.situation = .yes ∧ e.responseScope check_58940e2b3e6b_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_58940e2b3e6b_29.branch e = .yes ∧
    e.record check_58940e2b3e6b_29.branch check_58940e2b3e6b_29.response = .yes :=
  documented_iff check_58940e2b3e6b_29 e
example : tests check_58940e2b3e6b_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第五十六条（节选）　违反本条例第二十三条的规定，未取得有效船员适任证书或者其他有效驾驶证件而驾驶机动船舶的，由公安、海事、海洋发展等部门、机构在职权范围内，依照相关规定处理。
明示条件分句·处理依据转引核对
-/
def check_8fc48d1f0467_56 : Rule :=
  ⟨"违反本条例第二十三条的规定，未取得有效船员适任证书或者其他有效驾驶证件而驾驶机动船舶的", "由公安、海事、海洋发展等部门、机构在职权范围内，依照相关规定处理", .refer⟩
theorem rule_8fc48d1f0467_56 (e : Evidence) :
    inspectCase check_8fc48d1f0467_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8fc48d1f0467_56.situation = .yes ∧ e.responseScope check_8fc48d1f0467_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8fc48d1f0467_56.branch e = .yes ∧
    e.record check_8fc48d1f0467_56.branch check_8fc48d1f0467_56.response = .yes :=
  documented_iff check_8fc48d1f0467_56 e
example : tests check_8fc48d1f0467_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第三十五条（节选）　违反本条例第十四条、第十五条、第十六条规定，违法行为发生在饮用水水源一级保护区水面的，行政主管部门可以委托具有管理公共事务职能的组织进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ccbaa8488601_35 : Rule :=
  ⟨"违反本条例第十四条、第十五条、第十六条规定，违法行为发生在饮用水水源一级保护区水面的", "行政主管部门可以委托具有管理公共事务职能的组织进行处罚", .impose⟩
theorem rule_ccbaa8488601_35 (e : Evidence) :
    inspectCase check_ccbaa8488601_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ccbaa8488601_35.situation = .yes ∧ e.responseScope check_ccbaa8488601_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ccbaa8488601_35.branch e = .yes ∧
    e.record check_ccbaa8488601_35.branch check_ccbaa8488601_35.response = .yes :=
  documented_iff check_ccbaa8488601_35 e
example : tests check_ccbaa8488601_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
