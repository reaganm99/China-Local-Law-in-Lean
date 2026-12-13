import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第三十五条（节选）　市、县（区）和乡（镇）人民政府以及负有生态环境保护监督管理职责的部门、机构，有《中华人民共和国生态环境法典》第一千零六十二条规定情形的，或者不履行跨区域协作职责的，对负有责任的领导人员和直接责任人员依法给予处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_f29a83a2fd30_35 : Rule :=
  ⟨"市、县（区）和乡（镇）人民政府以及负有生态环境保护监督管理职责的部门、机构，有《中华人民共和国生态环境法典》第一千零六十二条规定情形的，或者不履行跨区域协作职责的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_f29a83a2fd30_35 (e : Evidence) :
    inspectCase check_f29a83a2fd30_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f29a83a2fd30_35.situation = .yes ∧ e.responseScope check_f29a83a2fd30_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f29a83a2fd30_35.branch e = .yes ∧
    e.record check_f29a83a2fd30_35.branch check_f29a83a2fd30_35.response = .yes :=
  documented_iff check_f29a83a2fd30_35 e
example : tests check_f29a83a2fd30_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
