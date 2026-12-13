import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《南昌市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0169498714a3
原文节选
第二十六条（节选）　本条例实施前未向城建档案馆移交的城建档案，由该档案保管单位在规定的期限内向城建档案馆移交。
明列事项的承办核对
-/
def check_0749bcf5a78d_26 : Rule :=
  ⟨"本条例实施前未向城建档案馆移交的城建档案", .matter, "该档案保管单位在规定的期限内向城建档案馆移交"⟩
theorem rule_0749bcf5a78d_26 (e : Evidence) :
    review check_0749bcf5a78d_26 e = .recorded ↔ e.scope check_0749bcf5a78d_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0749bcf5a78d_26 e = .yes ∧ e.office check_0749bcf5a78d_26.handling = .yes ∧
      e.action check_0749bcf5a78d_26.handling = .yes :=
  recorded_iff check_0749bcf5a78d_26 e
example : tests check_0749bcf5a78d_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
