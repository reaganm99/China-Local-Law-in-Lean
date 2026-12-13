import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第四十七条（节选）　违反本条例第二十六条、第二十七条、第二十八条、第二十九条、第三十条规定，损害城市管理行为的，由城市管理部门依照有关规定予以处罚。
处罚条件及认定核对
-/
def check_bb8826a2bb84_47 : Rule :=
  ⟨"违反本条例第二十六条、第二十七条、第二十八条、第二十九条、第三十条规定，损害城市管理行为的", "由城市管理部门依照有关规定予以处罚", .impose⟩
theorem rule_bb8826a2bb84_47 (e : Evidence) :
    inspectCase check_bb8826a2bb84_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb8826a2bb84_47.situation = .yes ∧ e.responseScope check_bb8826a2bb84_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb8826a2bb84_47.branch e = .yes ∧
    e.record check_bb8826a2bb84_47.branch check_bb8826a2bb84_47.response = .yes :=
  documented_iff check_bb8826a2bb84_47 e
example : tests check_bb8826a2bb84_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
