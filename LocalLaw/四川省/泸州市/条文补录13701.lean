import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第三十八条（节选）　（二）违反本条例第二十八条第二款规定，业主委员会成员拒绝或者阻碍业主查阅、复制相关收支明细、合同等材料的，责令限期改正；逾期未改正的，处五千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_a28ed77b1bf1_38 : Rule :=
  ⟨"（二）违反本条例第二十八条第二款规定，业主委员会成员拒绝或者阻碍业主查阅、复制相关收支明细、合同等材料的", "责令限期改正", .rectify⟩
theorem rule_a28ed77b1bf1_38 (e : Evidence) :
    inspectCase check_a28ed77b1bf1_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a28ed77b1bf1_38.situation = .yes ∧ e.responseScope check_a28ed77b1bf1_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a28ed77b1bf1_38.branch e = .yes ∧
    e.record check_a28ed77b1bf1_38.branch check_a28ed77b1bf1_38.response = .yes :=
  documented_iff check_a28ed77b1bf1_38 e
example : tests check_a28ed77b1bf1_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
