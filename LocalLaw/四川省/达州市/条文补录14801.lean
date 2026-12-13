import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第三十四条（节选）　公用企事业单位、行业协会商会、中介服务机构违反本条例，损害营商环境的，由有关部门（单位）责令限期改正，依法追究法律责任。
责令事项及前提核对
-/
def check_3940ffaaecd4_34 : Rule :=
  ⟨"公用企事业单位、行业协会商会、中介服务机构违反本条例，损害营商环境的", "由有关部门（单位）责令限期改正，依法追究法律责任", .rectify⟩
theorem rule_3940ffaaecd4_34 (e : Evidence) :
    inspectCase check_3940ffaaecd4_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3940ffaaecd4_34.situation = .yes ∧ e.responseScope check_3940ffaaecd4_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3940ffaaecd4_34.branch e = .yes ∧
    e.record check_3940ffaaecd4_34.branch check_3940ffaaecd4_34.response = .yes :=
  documented_iff check_3940ffaaecd4_34 e
example : tests check_3940ffaaecd4_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
