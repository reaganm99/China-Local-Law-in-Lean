import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文节选
第十二条（节选）　养犬人无正当理由逾期不认领又不办理注销登记的，按照遗弃犬只处理。
处理依据转引核对
-/
def check_b2a8e073894f_12 : Rule :=
  ⟨"养犬人无正当理由逾期不认领又不办理注销登记的", "按照遗弃犬只处理", .refer⟩
theorem rule_b2a8e073894f_12 (e : Evidence) :
    inspectCase check_b2a8e073894f_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b2a8e073894f_12.situation = .yes ∧ e.responseScope check_b2a8e073894f_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b2a8e073894f_12.branch e = .yes ∧
    e.record check_b2a8e073894f_12.branch check_b2a8e073894f_12.response = .yes :=
  documented_iff check_b2a8e073894f_12 e
example : tests check_b2a8e073894f_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第十八条（节选）　业主大会、业主委员会作出的决定违反法律、法规的，由物业所在地的县（市、区）人民政府（管委会）住房和城乡建设主管部门或者街道办事处、乡镇人民政府责令限期改正或者撤销其决定，并通告全体业主。
责令事项及前提核对
-/
def check_5bcb7bb5ae93_18 : Rule :=
  ⟨"业主大会、业主委员会作出的决定违反法律、法规的", "由物业所在地的县（市、区）人民政府（管委会）住房和城乡建设主管部门或者街道办事处、乡镇人民政府责令限期改正或者撤销其决定，并通告全体业主", .rectify⟩
theorem rule_5bcb7bb5ae93_18 (e : Evidence) :
    inspectCase check_5bcb7bb5ae93_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5bcb7bb5ae93_18.situation = .yes ∧ e.responseScope check_5bcb7bb5ae93_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5bcb7bb5ae93_18.branch e = .yes ∧
    e.record check_5bcb7bb5ae93_18.branch check_5bcb7bb5ae93_18.response = .yes :=
  documented_iff check_5bcb7bb5ae93_18 e
example : tests check_5bcb7bb5ae93_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
