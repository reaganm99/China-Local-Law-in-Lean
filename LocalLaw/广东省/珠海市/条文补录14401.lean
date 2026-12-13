import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第四十二条（节选）　登记机构工作人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_449cd5692bdf_42 : Rule :=
  ⟨"登记机构工作人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_449cd5692bdf_42 (e : Evidence) :
    inspectCase check_449cd5692bdf_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_449cd5692bdf_42.situation = .yes ∧ e.responseScope check_449cd5692bdf_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_449cd5692bdf_42.branch e = .yes ∧
    e.record check_449cd5692bdf_42.branch check_449cd5692bdf_42.response = .yes :=
  documented_iff check_449cd5692bdf_42 e
example : tests check_449cd5692bdf_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第五十一条（节选）　违反本条例其他规定的，由有关主管部门依据国家有关法律、法规、规章的规定予以处罚。
处罚条件及认定核对
-/
def check_0624062ffdf0_51 : Rule :=
  ⟨"违反本条例其他规定的", "由有关主管部门依据国家有关法律、法规、规章的规定予以处罚", .impose⟩
theorem rule_0624062ffdf0_51 (e : Evidence) :
    inspectCase check_0624062ffdf0_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0624062ffdf0_51.situation = .yes ∧ e.responseScope check_0624062ffdf0_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0624062ffdf0_51.branch e = .yes ∧
    e.record check_0624062ffdf0_51.branch check_0624062ffdf0_51.response = .yes :=
  documented_iff check_0624062ffdf0_51 e
example : tests check_0624062ffdf0_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
