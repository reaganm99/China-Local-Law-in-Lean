import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第二十六条（节选）　违反本条例规定，造成花草树木和绿化设施损毁的，由责任者按损失价值予以赔偿。
赔偿和致损归属核对
-/
def check_f6ee7d367eff_26 : Rule :=
  ⟨"违反本条例规定，造成花草树木和绿化设施损毁的", "由责任者按损失价值予以赔偿", .compensate⟩
theorem rule_f6ee7d367eff_26 (e : Evidence) :
    inspectCase check_f6ee7d367eff_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f6ee7d367eff_26.situation = .yes ∧ e.responseScope check_f6ee7d367eff_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f6ee7d367eff_26.branch e = .yes ∧
    e.record check_f6ee7d367eff_26.branch check_f6ee7d367eff_26.response = .yes :=
  documented_iff check_f6ee7d367eff_26 e
example : tests check_f6ee7d367eff_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第四十四条（节选）　城市道路管理行政部门人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_2a502540e6cd_44 : Rule :=
  ⟨"城市道路管理行政部门人员玩忽职守、滥用职权、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2a502540e6cd_44 (e : Evidence) :
    inspectCase check_2a502540e6cd_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a502540e6cd_44.situation = .yes ∧ e.responseScope check_2a502540e6cd_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a502540e6cd_44.branch e = .yes ∧
    e.record check_2a502540e6cd_44.branch check_2a502540e6cd_44.response = .yes :=
  documented_iff check_2a502540e6cd_44 e
example : tests check_2a502540e6cd_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
