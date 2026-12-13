import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第二十九条（节选）　市园林风景行政主管部门、城市管理综合行政执法部门和风景名胜资源保护范围的管理单位因执法不严、管理不善，造成资源、环境破坏的，依法追究有关领导人和直接责任人的责任。
追责前提及认定核对
-/
def check_7f80dd1bf002_29 : Rule :=
  ⟨"市园林风景行政主管部门、城市管理综合行政执法部门和风景名胜资源保护范围的管理单位因执法不严、管理不善，造成资源、环境破坏的", "依法追究有关领导人和直接责任人的责任", .liability⟩
theorem rule_7f80dd1bf002_29 (e : Evidence) :
    inspectCase check_7f80dd1bf002_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f80dd1bf002_29.situation = .yes ∧ e.responseScope check_7f80dd1bf002_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f80dd1bf002_29.branch e = .yes ∧
    e.record check_7f80dd1bf002_29.branch check_7f80dd1bf002_29.response = .yes :=
  documented_iff check_7f80dd1bf002_29 e
example : tests check_7f80dd1bf002_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
