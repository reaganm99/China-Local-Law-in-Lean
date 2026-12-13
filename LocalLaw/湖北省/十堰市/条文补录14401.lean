import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第三十五条（节选）　违反本条例，在山体保护范围内擅自开山采石、探矿采矿，擅自挖砂取土、毁林开荒种植农作物等破坏山体植被，擅自倾倒、堆放、丢弃建筑渣土等废弃物，乱砍滥伐林木，乱搭乱建建筑物，违法排放污染物以及实施其他破坏山体违法行为的，由相关执法部门依照有关法律法规予以处罚。
处罚条件及认定核对
-/
def check_7adbee12c46d_35 : Rule :=
  ⟨"违反本条例，在山体保护范围内擅自开山采石、探矿采矿，擅自挖砂取土、毁林开荒种植农作物等破坏山体植被，擅自倾倒、堆放、丢弃建筑渣土等废弃物，乱砍滥伐林木，乱搭乱建建筑物，违法排放污染物以及实施其他破坏山体违法行为的", "由相关执法部门依照有关法律法规予以处罚", .impose⟩
theorem rule_7adbee12c46d_35 (e : Evidence) :
    inspectCase check_7adbee12c46d_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7adbee12c46d_35.situation = .yes ∧ e.responseScope check_7adbee12c46d_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7adbee12c46d_35.branch e = .yes ∧
    e.record check_7adbee12c46d_35.branch check_7adbee12c46d_35.response = .yes :=
  documented_iff check_7adbee12c46d_35 e
example : tests check_7adbee12c46d_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第三十六条（节选）　各级人民政府山体保护工作责任人未依法履行职责，致使辖区内保护山体遭受严重破坏的，依照有关规定追究责任。
处理依据转引核对
-/
def check_7adbee12c46d_36 : Rule :=
  ⟨"各级人民政府山体保护工作责任人未依法履行职责，致使辖区内保护山体遭受严重破坏的", "依照有关规定追究责任", .refer⟩
theorem rule_7adbee12c46d_36 (e : Evidence) :
    inspectCase check_7adbee12c46d_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7adbee12c46d_36.situation = .yes ∧ e.responseScope check_7adbee12c46d_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7adbee12c46d_36.branch e = .yes ∧
    e.record check_7adbee12c46d_36.branch check_7adbee12c46d_36.response = .yes :=
  documented_iff check_7adbee12c46d_36 e
example : tests check_7adbee12c46d_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
