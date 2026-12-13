import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第三十六条（节选）　辱骂、威胁、殴打不文明行为劝阻人、举报人，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a05c95beddff_36 : Rule :=
  ⟨"辱骂、威胁、殴打不文明行为劝阻人、举报人，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_a05c95beddff_36 (e : Evidence) :
    inspectCase check_a05c95beddff_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a05c95beddff_36.situation = .yes ∧ e.responseScope check_a05c95beddff_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a05c95beddff_36.branch e = .yes ∧
    e.record check_a05c95beddff_36.branch check_a05c95beddff_36.response = .yes :=
  documented_iff check_a05c95beddff_36 e
example : tests check_a05c95beddff_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第三十九条（节选）　违反本条例规定，构成违反道路交通安全法律、法规的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a05c95beddff_39 : Rule :=
  ⟨"违反本条例规定，构成违反道路交通安全法律、法规的", "由公安机关依法给予处罚", .impose⟩
theorem rule_a05c95beddff_39 (e : Evidence) :
    inspectCase check_a05c95beddff_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a05c95beddff_39.situation = .yes ∧ e.responseScope check_a05c95beddff_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a05c95beddff_39.branch e = .yes ∧
    e.record check_a05c95beddff_39.branch check_a05c95beddff_39.response = .yes :=
  documented_iff check_a05c95beddff_39 e
example : tests check_a05c95beddff_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
