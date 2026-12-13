import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第三十二条（节选）　违反本条例第十五条第一项、第二项规定，对不在现场的机动车驾驶人，处二百元的罚款；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_08bf0beaa2b4_32 : Rule :=
  ⟨"违反本条例第十五条第一项、第二项规定", "对不在现场的机动车驾驶人，处二百元的罚款", .impose⟩
theorem rule_08bf0beaa2b4_32 (e : Evidence) :
    inspectCase check_08bf0beaa2b4_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08bf0beaa2b4_32.situation = .yes ∧ e.responseScope check_08bf0beaa2b4_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08bf0beaa2b4_32.branch e = .yes ∧
    e.record check_08bf0beaa2b4_32.branch check_08bf0beaa2b4_32.response = .yes :=
  documented_iff check_08bf0beaa2b4_32 e
example : tests check_08bf0beaa2b4_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
