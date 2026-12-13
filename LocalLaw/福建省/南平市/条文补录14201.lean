import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第三十一条（节选）　建设、设计、施工、监理等单位违反本条例第十五条、第十六条、第十七条、第十八条的规定，依据《中华人民共和国建筑法》《建设工程质量管理条例》等相关法律法规予以处罚。
处理依据转引核对
-/
def check_fe51e9f285c0_31 : Rule :=
  ⟨"建设、设计、施工、监理等单位违反本条例第十五条、第十六条、第十七条、第十八条的规定", "依据《中华人民共和国建筑法》《建设工程质量管理条例》等相关法律法规予以处罚", .refer⟩
theorem rule_fe51e9f285c0_31 (e : Evidence) :
    inspectCase check_fe51e9f285c0_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe51e9f285c0_31.situation = .yes ∧ e.responseScope check_fe51e9f285c0_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe51e9f285c0_31.branch e = .yes ∧
    e.record check_fe51e9f285c0_31.branch check_fe51e9f285c0_31.response = .yes :=
  documented_iff check_fe51e9f285c0_31 e
example : tests check_fe51e9f285c0_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
