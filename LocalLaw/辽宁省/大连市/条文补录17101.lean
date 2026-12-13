import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第十七条（节选）　用人单位拖欠劳动者工资、支付的工资低于市政府规定的最低工资标准或应给予劳动者经济补偿金、生活补助费、医疗补助费而未给予的，责令限期改正；
明列前提下的责令事项及前提核对
-/
def check_2b221d147d5a_17 : Rule :=
  ⟨"用人单位拖欠劳动者工资、支付的工资低于市政府规定的最低工资标准或应给予劳动者经济补偿金、生活补助费、医疗补助费而未给予的", "责令限期改正", .rectify⟩
theorem rule_2b221d147d5a_17 (e : Evidence) :
    inspectCase check_2b221d147d5a_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b221d147d5a_17.situation = .yes ∧ e.responseScope check_2b221d147d5a_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b221d147d5a_17.branch e = .yes ∧
    e.record check_2b221d147d5a_17.branch check_2b221d147d5a_17.response = .yes :=
  documented_iff check_2b221d147d5a_17 e
example : tests check_2b221d147d5a_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
