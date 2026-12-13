import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第八条（节选）　因清淤、疏浚等海洋、海岸工程项目产生的海砂可用于该工程建设，上述自用仍有剩余的海砂，由所在地的自然资源主管部门报县级以上地方人民政府同意，纳入公共资源交易平台处置。
明列事项的承办核对
-/
def check_95a4e6def065_8 : Rule :=
  ⟨"因清淤、疏浚等海洋、海岸工程项目产生的海砂可用于该工程建设，上述自用仍有剩余的海砂", .matter, "所在地的自然资源主管部门报县级以上地方人民政府同意，纳入公共资源交易平台处置"⟩
theorem rule_95a4e6def065_8 (e : Evidence) :
    review check_95a4e6def065_8 e = .recorded ↔ e.scope check_95a4e6def065_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_95a4e6def065_8 e = .yes ∧ e.office check_95a4e6def065_8.handling = .yes ∧
      e.action check_95a4e6def065_8.handling = .yes :=
  recorded_iff check_95a4e6def065_8 e
example : tests check_95a4e6def065_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
