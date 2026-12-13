import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第四十二条（节选）　[市、县（市、区）人民政府及其有关主管部门批准实施本条第一款规定的行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分；
明列前提下的处分对象及认定核对
-/
def check_1c5f80e3536d_42 : Rule :=
  ⟨"[市、县（市、区）人民政府及其有关主管部门批准实施本条第一款规定的行为的", "对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分", .discipline⟩
theorem rule_1c5f80e3536d_42 (e : Evidence) :
    inspectCase check_1c5f80e3536d_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c5f80e3536d_42.situation = .yes ∧ e.responseScope check_1c5f80e3536d_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c5f80e3536d_42.branch e = .yes ∧
    e.record check_1c5f80e3536d_42.branch check_1c5f80e3536d_42.response = .yes :=
  documented_iff check_1c5f80e3536d_42 e
example : tests check_1c5f80e3536d_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
