import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第六十五条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
处理依据转引核对
-/
def check_3f81740941e3_65 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .refer⟩
theorem rule_3f81740941e3_65 (e : Evidence) :
    inspectCase check_3f81740941e3_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3f81740941e3_65.situation = .yes ∧ e.responseScope check_3f81740941e3_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3f81740941e3_65.branch e = .yes ∧
    e.record check_3f81740941e3_65.branch check_3f81740941e3_65.response = .yes :=
  documented_iff check_3f81740941e3_65 e
example : tests check_3f81740941e3_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
