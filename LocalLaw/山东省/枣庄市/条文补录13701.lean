import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第三十七条（节选）　违反本条例第三十条第二项规定，擅自占用道路或者其他公共区域从事停车经营活动的，由城市管理、市场监督管理等部门依照相关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_69a74300a38c_37 : Rule :=
  ⟨"违反本条例第三十条第二项规定，擅自占用道路或者其他公共区域从事停车经营活动的", "由城市管理、市场监督管理等部门依照相关法律、法规的规定处罚", .impose⟩
theorem rule_69a74300a38c_37 (e : Evidence) :
    inspectCase check_69a74300a38c_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_69a74300a38c_37.situation = .yes ∧ e.responseScope check_69a74300a38c_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_69a74300a38c_37.branch e = .yes ∧
    e.record check_69a74300a38c_37.branch check_69a74300a38c_37.response = .yes :=
  documented_iff check_69a74300a38c_37 e
example : tests check_69a74300a38c_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
