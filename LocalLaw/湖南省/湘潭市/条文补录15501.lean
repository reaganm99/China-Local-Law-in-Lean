import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第三十九条（节选）　违反本条例第二十三条、第二十八条规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行新建、扩建、改建建（构）筑物的，由市、县（市、区）城市管理行政主管部门或者自然资源和规划行政主管部门按照各自职责，责令停止建设；
明示条件分句·责令事项及前提核对
-/
def check_082a4fa46c50_39 : Rule :=
  ⟨"违反本条例第二十三条、第二十八条规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行新建、扩建、改建建（构）筑物的", "由市、县（市、区）城市管理行政主管部门或者自然资源和规划行政主管部门按照各自职责，责令停止建设", .rectify⟩
theorem rule_082a4fa46c50_39 (e : Evidence) :
    inspectCase check_082a4fa46c50_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_082a4fa46c50_39.situation = .yes ∧ e.responseScope check_082a4fa46c50_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_082a4fa46c50_39.branch e = .yes ∧
    e.record check_082a4fa46c50_39.branch check_082a4fa46c50_39.response = .yes :=
  documented_iff check_082a4fa46c50_39 e
example : tests check_082a4fa46c50_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第三十五条（节选）　违反第十七条第三项规定的，由城市管理主管部门按照《中华人民共和国生态环境法典》进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d06fbeb054ee_35 : Rule :=
  ⟨"违反第十七条第三项规定的", "由城市管理主管部门按照《中华人民共和国生态环境法典》进行处罚", .impose⟩
theorem rule_d06fbeb054ee_35 (e : Evidence) :
    inspectCase check_d06fbeb054ee_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d06fbeb054ee_35.situation = .yes ∧ e.responseScope check_d06fbeb054ee_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d06fbeb054ee_35.branch e = .yes ∧
    e.record check_d06fbeb054ee_35.branch check_d06fbeb054ee_35.response = .yes :=
  documented_iff check_d06fbeb054ee_35 e
example : tests check_d06fbeb054ee_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第三十四条（节选）　违反本条例第二十四条第一项规定的，由县级以上人民政府生态环境主管部门按照《中华人民共和国生态环境法典》进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_21aae30947d7_34 : Rule :=
  ⟨"违反本条例第二十四条第一项规定的", "由县级以上人民政府生态环境主管部门按照《中华人民共和国生态环境法典》进行处罚", .impose⟩
theorem rule_21aae30947d7_34 (e : Evidence) :
    inspectCase check_21aae30947d7_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21aae30947d7_34.situation = .yes ∧ e.responseScope check_21aae30947d7_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21aae30947d7_34.branch e = .yes ∧
    e.record check_21aae30947d7_34.branch check_21aae30947d7_34.response = .yes :=
  documented_iff check_21aae30947d7_34 e
example : tests check_21aae30947d7_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
