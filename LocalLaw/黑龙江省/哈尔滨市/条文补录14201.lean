import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第四十九条（节选）　（二）擅自改变公共停车场、配建的专用停车场用途的，责令限期恢复；逾期不恢复的，予以查封，自逾期之日起，按改变用途的停车位数量，每停车位每日处以二百元罚款。
责令事项及前提核对
-/
def check_5bb1250bb6e6_49 : Rule :=
  ⟨"（二）擅自改变公共停车场、配建的专用停车场用途的", "责令限期恢复", .rectify⟩
theorem rule_5bb1250bb6e6_49 (e : Evidence) :
    inspectCase check_5bb1250bb6e6_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5bb1250bb6e6_49.situation = .yes ∧ e.responseScope check_5bb1250bb6e6_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5bb1250bb6e6_49.branch e = .yes ∧
    e.record check_5bb1250bb6e6_49.branch check_5bb1250bb6e6_49.response = .yes :=
  documented_iff check_5bb1250bb6e6_49 e
example : tests check_5bb1250bb6e6_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第五十条（节选）　对违反本条例的行为，法律、法规已有处罚规定的，按照有关法律、法规的规定执行。
处理依据转引核对
-/
def check_5bb1250bb6e6_50 : Rule :=
  ⟨"对违反本条例的行为，法律、法规已有处罚规定的", "按照有关法律、法规的规定执行", .refer⟩
theorem rule_5bb1250bb6e6_50 (e : Evidence) :
    inspectCase check_5bb1250bb6e6_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5bb1250bb6e6_50.situation = .yes ∧ e.responseScope check_5bb1250bb6e6_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5bb1250bb6e6_50.branch e = .yes ∧
    e.record check_5bb1250bb6e6_50.branch check_5bb1250bb6e6_50.response = .yes :=
  documented_iff check_5bb1250bb6e6_50 e
example : tests check_5bb1250bb6e6_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
