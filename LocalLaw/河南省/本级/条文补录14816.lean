import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第五十六条（节选）　依法规范和完善规范性文件备案审查制度，由承担备案审查职责的部门对规范性文件进行统一审查，发现问题及时予以纠正或者撤销。
明列事项的承办核对
-/
def check_691b26ad3739_56 : Rule :=
  ⟨"依法规范和完善规范性文件备案审查制度", .matter, "承担备案审查职责的部门对规范性文件进行统一审查，发现问题及时予以纠正或者撤销"⟩
theorem rule_691b26ad3739_56 (e : Evidence) :
    review check_691b26ad3739_56 e = .recorded ↔ e.scope check_691b26ad3739_56.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_691b26ad3739_56 e = .yes ∧ e.office check_691b26ad3739_56.handling = .yes ∧
      e.action check_691b26ad3739_56.handling = .yes :=
  recorded_iff check_691b26ad3739_56 e
example : tests check_691b26ad3739_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
