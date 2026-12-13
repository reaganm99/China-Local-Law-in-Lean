import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第二十六条（节选）　因擅自施工给其他热用户造成损失的，应予以赔偿。
赔偿和致损归属核对
-/
def check_80c65d310abd_26 : Rule :=
  ⟨"因擅自施工给其他热用户造成损失的", "应予以赔偿", .compensate⟩
theorem rule_80c65d310abd_26 (e : Evidence) :
    inspectCase check_80c65d310abd_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_80c65d310abd_26.situation = .yes ∧ e.responseScope check_80c65d310abd_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_80c65d310abd_26.branch e = .yes ∧
    e.record check_80c65d310abd_26.branch check_80c65d310abd_26.response = .yes :=
  documented_iff check_80c65d310abd_26 e
example : tests check_80c65d310abd_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第四十九条（节选）　违反本条例相关规定，故意毁损供水设施、盗水数额巨大等危害城镇供水的行为，情节严重构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_70730fdfe497_49 : Rule :=
  ⟨"违反本条例相关规定，故意毁损供水设施、盗水数额巨大等危害城镇供水的行为，情节严重构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_70730fdfe497_49 (e : Evidence) :
    inspectCase check_70730fdfe497_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_70730fdfe497_49.situation = .yes ∧ e.responseScope check_70730fdfe497_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_70730fdfe497_49.branch e = .yes ∧
    e.record check_70730fdfe497_49.branch check_70730fdfe497_49.response = .yes :=
  documented_iff check_70730fdfe497_49 e
example : tests check_70730fdfe497_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
