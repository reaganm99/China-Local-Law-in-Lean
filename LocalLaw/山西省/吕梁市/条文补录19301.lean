import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第二十八条（节选）　违法建设当事人为国家工作人员并具有前款规定情形的，实施强制拆除的部门或者乡（镇）人民政府除依法强制拆除违法建设工程外，应当将有关情况书面告知其所在单位或者监察机关，并建议依法给予处分。
本项后果与明列前提下的处分对象及认定核对
-/
def check_100b8614b602_28 : Rule :=
  ⟨"违法建设当事人为国家工作人员并具有前款规定情形的", "实施强制拆除的部门或者乡（镇）人民政府除依法强制拆除违法建设工程外，应当将有关情况书面告知其所在单位或者监察机关，并建议依法给予处分", .discipline⟩
theorem rule_100b8614b602_28 (e : Evidence) :
    inspectCase check_100b8614b602_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_100b8614b602_28.situation = .yes ∧ e.responseScope check_100b8614b602_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_100b8614b602_28.branch e = .yes ∧
    e.record check_100b8614b602_28.branch check_100b8614b602_28.response = .yes :=
  documented_iff check_100b8614b602_28 e
example : tests check_100b8614b602_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
