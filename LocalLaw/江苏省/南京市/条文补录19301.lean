import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第三十四条（节选）　渔业、生态环境、交通运输、市场监管等行政主管部门、水行政主管部门以及其他有关机构的工作人员不履行或者不正确履行本条例所规定的职责，有下列情形之一的，由其主管部门责令改正，对直接负责的主管人员和其他直接责任人员，可以依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_1e05d82c6c55_34 : Rule :=
  ⟨"渔业、生态环境、交通运输、市场监管等行政主管部门、水行政主管部门以及其他有关机构的工作人员不履行或者不正确履行本条例所规定的职责，有下列情形之一的", "由其主管部门责令改正，对直接负责的主管人员和其他直接责任人员，可以依法给予处分", .discipline⟩
theorem rule_1e05d82c6c55_34 (e : Evidence) :
    inspectCase check_1e05d82c6c55_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e05d82c6c55_34.situation = .yes ∧ e.responseScope check_1e05d82c6c55_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e05d82c6c55_34.branch e = .yes ∧
    e.record check_1e05d82c6c55_34.branch check_1e05d82c6c55_34.response = .yes :=
  documented_iff check_1e05d82c6c55_34 e
example : tests check_1e05d82c6c55_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
