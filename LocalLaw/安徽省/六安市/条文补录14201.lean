import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第二十六条（节选）　违反本条例第二十三条第一款第二项规定，由生态环境等部门依据《中华人民共和国生态环境法典》等法律予以处罚。
处罚条件及认定核对
-/
def check_f5a665315370_26 : Rule :=
  ⟨"违反本条例第二十三条第一款第二项规定", "由生态环境等部门依据《中华人民共和国生态环境法典》等法律予以处罚", .impose⟩
theorem rule_f5a665315370_26 (e : Evidence) :
    inspectCase check_f5a665315370_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5a665315370_26.situation = .yes ∧ e.responseScope check_f5a665315370_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5a665315370_26.branch e = .yes ∧
    e.record check_f5a665315370_26.branch check_f5a665315370_26.response = .yes :=
  documented_iff check_f5a665315370_26 e
example : tests check_f5a665315370_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
