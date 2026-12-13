import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第三十四条（节选）　违反本条例第二十六条第一款、第二款、第四款规定，未经批准或者超越批准期限占用城市绿地的，由绿化主管部门责令限期退还，恢复原状，并可以按每平方米每日三十元以上一百五十元以下处以罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_e36e2f459f74_34 : Rule :=
  ⟨"违反本条例第二十六条第一款、第二款、第四款规定，未经批准或者超越批准期限占用城市绿地的", "由绿化主管部门责令限期退还，恢复原状，并可以按每平方米每日三十元以上一百五十元以下处以罚款", .rectify⟩
theorem rule_e36e2f459f74_34 (e : Evidence) :
    inspectCase check_e36e2f459f74_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e36e2f459f74_34.situation = .yes ∧ e.responseScope check_e36e2f459f74_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e36e2f459f74_34.branch e = .yes ∧
    e.record check_e36e2f459f74_34.branch check_e36e2f459f74_34.response = .yes :=
  documented_iff check_e36e2f459f74_34 e
example : tests check_e36e2f459f74_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
