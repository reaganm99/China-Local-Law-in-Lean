import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第十八条（节选）　违反本条例规定，对湿地生态环境造成损害的，由市、县（区）人民政府依法追究行为人的修复和赔偿责任。
赔偿和致损归属核对
-/
def check_01a1ca8ec1fb_18 : Rule :=
  ⟨"违反本条例规定，对湿地生态环境造成损害的", "由市、县（区）人民政府依法追究行为人的修复和赔偿责任", .compensate⟩
theorem rule_01a1ca8ec1fb_18 (e : Evidence) :
    inspectCase check_01a1ca8ec1fb_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01a1ca8ec1fb_18.situation = .yes ∧ e.responseScope check_01a1ca8ec1fb_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01a1ca8ec1fb_18.branch e = .yes ∧
    e.record check_01a1ca8ec1fb_18.branch check_01a1ca8ec1fb_18.response = .yes :=
  documented_iff check_01a1ca8ec1fb_18 e
example : tests check_01a1ca8ec1fb_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
