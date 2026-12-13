import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第三十六条（节选）　市、县（区）人民政府文化行政部门、相关部门未按照本条例第六条、第七条规定履行相应职责的，由本级人民政府按照公务员法、上级政府或者部门相关规定追究单位主要负责人责任。
追责前提及认定核对
-/
def check_f16056c8603f_36 : Rule :=
  ⟨"市、县（区）人民政府文化行政部门、相关部门未按照本条例第六条、第七条规定履行相应职责的", "由本级人民政府按照公务员法、上级政府或者部门相关规定追究单位主要负责人责任", .liability⟩
theorem rule_f16056c8603f_36 (e : Evidence) :
    inspectCase check_f16056c8603f_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f16056c8603f_36.situation = .yes ∧ e.responseScope check_f16056c8603f_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f16056c8603f_36.branch e = .yes ∧
    e.record check_f16056c8603f_36.branch check_f16056c8603f_36.response = .yes :=
  documented_iff check_f16056c8603f_36 e
example : tests check_f16056c8603f_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
