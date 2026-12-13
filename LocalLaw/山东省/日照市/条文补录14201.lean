import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
处理依据转引核对
-/
def check_59751a7ced43_43 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .refer⟩
theorem rule_59751a7ced43_43 (e : Evidence) :
    inspectCase check_59751a7ced43_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_59751a7ced43_43.situation = .yes ∧ e.responseScope check_59751a7ced43_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_59751a7ced43_43.branch e = .yes ∧
    e.record check_59751a7ced43_43.branch check_59751a7ced43_43.response = .yes :=
  documented_iff check_59751a7ced43_43 e
example : tests check_59751a7ced43_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
