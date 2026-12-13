import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第四十五条（节选）　违反本条例第十九条第一项、第二十条、第二十三条第四款、第三十一条第二款、第三十二条的规定，停车场经营者有不按规定明码标价、擅自提高收费标准等价格违法行为的，由市、县（市、区）人民政府市场监督管理部门按照有关规定予以处罚。
处罚条件及认定核对
-/
def check_218ae6f58736_45 : Rule :=
  ⟨"违反本条例第十九条第一项、第二十条、第二十三条第四款、第三十一条第二款、第三十二条的规定，停车场经营者有不按规定明码标价、擅自提高收费标准等价格违法行为的", "由市、县（市、区）人民政府市场监督管理部门按照有关规定予以处罚", .impose⟩
theorem rule_218ae6f58736_45 (e : Evidence) :
    inspectCase check_218ae6f58736_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_218ae6f58736_45.situation = .yes ∧ e.responseScope check_218ae6f58736_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_218ae6f58736_45.branch e = .yes ∧
    e.record check_218ae6f58736_45.branch check_218ae6f58736_45.response = .yes :=
  documented_iff check_218ae6f58736_45 e
example : tests check_218ae6f58736_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第五十条（节选）　违反本条例第十四条、第十八条第四款、第十九条第二款、第二十五条第二款、第二十六条、第二十八条、第三十条第二款、第三十一条第二款、第三十三条规定的，依法追究法律责任。
追责前提及认定核对
-/
def check_ff3fc6fe5f77_50 : Rule :=
  ⟨"违反本条例第十四条、第十八条第四款、第十九条第二款、第二十五条第二款、第二十六条、第二十八条、第三十条第二款、第三十一条第二款、第三十三条规定的", "依法追究法律责任", .liability⟩
theorem rule_ff3fc6fe5f77_50 (e : Evidence) :
    inspectCase check_ff3fc6fe5f77_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff3fc6fe5f77_50.situation = .yes ∧ e.responseScope check_ff3fc6fe5f77_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff3fc6fe5f77_50.branch e = .yes ∧
    e.record check_ff3fc6fe5f77_50.branch check_ff3fc6fe5f77_50.response = .yes :=
  documented_iff check_ff3fc6fe5f77_50 e
example : tests check_ff3fc6fe5f77_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
