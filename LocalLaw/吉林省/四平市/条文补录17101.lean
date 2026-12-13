import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文节选
第十二条（节选）　违反本规定第五条规定，发布违法网络信息，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_2241d44201ff_12 : Rule :=
  ⟨"违反本规定第五条规定，发布违法网络信息，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2241d44201ff_12 (e : Evidence) :
    inspectCase check_2241d44201ff_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2241d44201ff_12.situation = .yes ∧ e.responseScope check_2241d44201ff_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2241d44201ff_12.branch e = .yes ∧
    e.record check_2241d44201ff_12.branch check_2241d44201ff_12.response = .yes :=
  documented_iff check_2241d44201ff_12 e
example : tests check_2241d44201ff_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
