import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第三十七条（节选）　违反本条例第三十二条第三款规定，互联网租赁非机动车经营管理者未及时整理违规停放车辆，回收故障、破损车辆的，由城市管理部门对互联网租赁非机动车经营管理者进行警告，并责令改正；
明示条件分句·责令事项及前提核对
-/
def check_7604100afbcc_37 : Rule :=
  ⟨"违反本条例第三十二条第三款规定，互联网租赁非机动车经营管理者未及时整理违规停放车辆，回收故障、破损车辆的", "由城市管理部门对互联网租赁非机动车经营管理者进行警告，并责令改正", .rectify⟩
theorem rule_7604100afbcc_37 (e : Evidence) :
    inspectCase check_7604100afbcc_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7604100afbcc_37.situation = .yes ∧ e.responseScope check_7604100afbcc_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7604100afbcc_37.branch e = .yes ∧
    e.record check_7604100afbcc_37.branch check_7604100afbcc_37.response = .yes :=
  documented_iff check_7604100afbcc_37 e
example : tests check_7604100afbcc_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第四十五条（节选）　违反本条例规定，有关单位和个人在生活垃圾分类投放、收集、运输、处理过程中造成环境污染、生态破坏事故的，由生态环境主管部门依据生态环境有关法律、法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_0b36fc171dda_45 : Rule :=
  ⟨"违反本条例规定，有关单位和个人在生活垃圾分类投放、收集、运输、处理过程中造成环境污染、生态破坏事故的", "由生态环境主管部门依据生态环境有关法律、法规予以处罚", .impose⟩
theorem rule_0b36fc171dda_45 (e : Evidence) :
    inspectCase check_0b36fc171dda_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b36fc171dda_45.situation = .yes ∧ e.responseScope check_0b36fc171dda_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b36fc171dda_45.branch e = .yes ∧
    e.record check_0b36fc171dda_45.branch check_0b36fc171dda_45.response = .yes :=
  documented_iff check_0b36fc171dda_45 e
example : tests check_0b36fc171dda_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
