import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第六十二条（节选）　其他违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
处理依据转引核对
-/
def check_5658314f30bb_62 : Rule :=
  ⟨"其他违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .refer⟩
theorem rule_5658314f30bb_62 (e : Evidence) :
    inspectCase check_5658314f30bb_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5658314f30bb_62.situation = .yes ∧ e.responseScope check_5658314f30bb_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5658314f30bb_62.branch e = .yes ∧
    e.record check_5658314f30bb_62.branch check_5658314f30bb_62.response = .yes :=
  documented_iff check_5658314f30bb_62 e
example : tests check_5658314f30bb_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
