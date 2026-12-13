import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第四十九条（节选）　违反本条例规定，养犬污染环境卫生的，由城市管理行政执法部门处每处五十元罚款。
处罚条件及认定核对
-/
def check_9646b249413f_49 : Rule :=
  ⟨"违反本条例规定，养犬污染环境卫生的", "由城市管理行政执法部门处每处五十元罚款", .impose⟩
theorem rule_9646b249413f_49 (e : Evidence) :
    inspectCase check_9646b249413f_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9646b249413f_49.situation = .yes ∧ e.responseScope check_9646b249413f_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9646b249413f_49.branch e = .yes ∧
    e.record check_9646b249413f_49.branch check_9646b249413f_49.response = .yes :=
  documented_iff check_9646b249413f_49 e
example : tests check_9646b249413f_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
