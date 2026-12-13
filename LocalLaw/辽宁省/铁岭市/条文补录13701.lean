import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第二十六条（节选）　电动车生产、销售、维修企业，有违反法律法规和本条例规定情形的，有关部门应当依法追究相关法律责任。
追责前提及认定核对
-/
def check_9eb4f95aee79_26 : Rule :=
  ⟨"电动车生产、销售、维修企业，有违反法律法规和本条例规定情形的", "有关部门应当依法追究相关法律责任", .liability⟩
theorem rule_9eb4f95aee79_26 (e : Evidence) :
    inspectCase check_9eb4f95aee79_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9eb4f95aee79_26.situation = .yes ∧ e.responseScope check_9eb4f95aee79_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9eb4f95aee79_26.branch e = .yes ∧
    e.record check_9eb4f95aee79_26.branch check_9eb4f95aee79_26.response = .yes :=
  documented_iff check_9eb4f95aee79_26 e
example : tests check_9eb4f95aee79_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
