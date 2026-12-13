import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第三十一条（节选）　负有养犬管理职责的部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_12861f829f4b_31 : Rule :=
  ⟨"负有养犬管理职责的部门及其工作人员有下列行为之一的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_12861f829f4b_31 (e : Evidence) :
    inspectCase check_12861f829f4b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_12861f829f4b_31.situation = .yes ∧ e.responseScope check_12861f829f4b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_12861f829f4b_31.branch e = .yes ∧
    e.record check_12861f829f4b_31.branch check_12861f829f4b_31.response = .yes :=
  documented_iff check_12861f829f4b_31 e
example : tests check_12861f829f4b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
