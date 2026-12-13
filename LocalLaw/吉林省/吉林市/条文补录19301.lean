import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第二十八条（节选）　不能改造或者逾期不改造的，报请本级人民政府按照规定的权限责令关闭。
本项后果与明列前提下的责令事项及前提核对
-/
def check_0939d49d0a2d_28 : Rule :=
  ⟨"不能改造或者逾期不改造的", "报请本级人民政府按照规定的权限责令关闭", .rectify⟩
theorem rule_0939d49d0a2d_28 (e : Evidence) :
    inspectCase check_0939d49d0a2d_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0939d49d0a2d_28.situation = .yes ∧ e.responseScope check_0939d49d0a2d_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0939d49d0a2d_28.branch e = .yes ∧
    e.record check_0939d49d0a2d_28.branch check_0939d49d0a2d_28.response = .yes :=
  documented_iff check_0939d49d0a2d_28 e
example : tests check_0939d49d0a2d_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
