import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第三十一条（节选）　违反本条例第十五条规定，从建（构）筑物内向外抛掷物品，损毁、侵占市政公用设施设备的，依照《中华人民共和国民法典》《中华人民共和国治安处罚法》有关规定处理。
明示条件分句·处理依据转引核对
-/
def check_7e072be06668_31 : Rule :=
  ⟨"违反本条例第十五条规定，从建（构）筑物内向外抛掷物品，损毁、侵占市政公用设施设备的", "依照《中华人民共和国民法典》《中华人民共和国治安处罚法》有关规定处理", .refer⟩
theorem rule_7e072be06668_31 (e : Evidence) :
    inspectCase check_7e072be06668_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7e072be06668_31.situation = .yes ∧ e.responseScope check_7e072be06668_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7e072be06668_31.branch e = .yes ∧
    e.record check_7e072be06668_31.branch check_7e072be06668_31.response = .yes :=
  documented_iff check_7e072be06668_31 e
example : tests check_7e072be06668_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
