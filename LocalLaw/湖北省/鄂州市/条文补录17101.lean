import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第三十四条（节选）　违反本条例第十六条第一款第一项、第二项规定，个人饲养犬只未在其住所内饲养或者虐待饲养的犬只的，由公安机关责令改正；
明列前提下的责令事项及前提核对
-/
def check_ed78a2cbabdc_34 : Rule :=
  ⟨"违反本条例第十六条第一款第一项、第二项规定，个人饲养犬只未在其住所内饲养或者虐待饲养的犬只的", "由公安机关责令改正", .rectify⟩
theorem rule_ed78a2cbabdc_34 (e : Evidence) :
    inspectCase check_ed78a2cbabdc_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed78a2cbabdc_34.situation = .yes ∧ e.responseScope check_ed78a2cbabdc_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed78a2cbabdc_34.branch e = .yes ∧
    e.record check_ed78a2cbabdc_34.branch check_ed78a2cbabdc_34.response = .yes :=
  documented_iff check_ed78a2cbabdc_34 e
example : tests check_ed78a2cbabdc_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
