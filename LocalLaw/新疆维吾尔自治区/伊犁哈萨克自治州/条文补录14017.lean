import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第十三条（节选）　在草原上修建直接为草原保护和畜牧业生产服务的工程设施，由具有批准权限的草原主管部门批准。
明列事项的承办核对
-/
def check_29e59cab8284_13 : Rule :=
  ⟨"在草原上修建直接为草原保护和畜牧业生产服务的工程设施", .matter, "具有批准权限的草原主管部门批准"⟩
theorem rule_29e59cab8284_13 (e : Evidence) :
    review check_29e59cab8284_13 e = .recorded ↔ e.scope check_29e59cab8284_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_29e59cab8284_13 e = .yes ∧ e.office check_29e59cab8284_13.handling = .yes ∧
      e.action check_29e59cab8284_13.handling = .yes :=
  recorded_iff check_29e59cab8284_13 e
example : tests check_29e59cab8284_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
