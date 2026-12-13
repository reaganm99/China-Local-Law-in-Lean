import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第二十九条（节选）　（二）擅自占用城市绿化用地的，责令限期退还、恢复原状，对个人可以处五十元以上二百元以下罚款，对单位可以处二百元以上一千元以下罚款；属于从事经营活动的，可以处违法所得三倍以下罚款，无违法所得或者违法所得不足一千元的，可以处一千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_bf6d1108ee5d_29 : Rule :=
  ⟨"（二）擅自占用城市绿化用地的", "责令限期退还、恢复原状，对个人可以处五十元以上二百元以下罚款，对单位可以处二百元以上一千元以下罚款", .rectify⟩
theorem rule_bf6d1108ee5d_29 (e : Evidence) :
    inspectCase check_bf6d1108ee5d_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf6d1108ee5d_29.situation = .yes ∧ e.responseScope check_bf6d1108ee5d_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf6d1108ee5d_29.branch e = .yes ∧
    e.record check_bf6d1108ee5d_29.branch check_bf6d1108ee5d_29.response = .yes :=
  documented_iff check_bf6d1108ee5d_29 e
example : tests check_bf6d1108ee5d_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
