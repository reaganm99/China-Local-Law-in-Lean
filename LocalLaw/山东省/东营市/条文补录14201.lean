import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第四十二条（节选）　违反本条例规定实施不文明行为，法律、法规已规定法律责任的，由有关主管部门依法追究其法律责任。
追责前提及认定核对
-/
def check_e77ecc27275b_42 : Rule :=
  ⟨"违反本条例规定实施不文明行为，法律、法规已规定法律责任的", "由有关主管部门依法追究其法律责任", .liability⟩
theorem rule_e77ecc27275b_42 (e : Evidence) :
    inspectCase check_e77ecc27275b_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e77ecc27275b_42.situation = .yes ∧ e.responseScope check_e77ecc27275b_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e77ecc27275b_42.branch e = .yes ∧
    e.record check_e77ecc27275b_42.branch check_e77ecc27275b_42.response = .yes :=
  documented_iff check_e77ecc27275b_42 e
example : tests check_e77ecc27275b_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
