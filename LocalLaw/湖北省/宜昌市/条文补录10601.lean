import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第十条（节选）　业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
明示前提的承办核对
-/
def check_e2d60c21cc54_10 : Rule :=
  ⟨"业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会职责"⟩
theorem rule_e2d60c21cc54_10 (e : Evidence) :
    review check_e2d60c21cc54_10 e = .recorded ↔ e.scope check_e2d60c21cc54_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e2d60c21cc54_10 e = .yes ∧ e.office check_e2d60c21cc54_10.handling = .yes ∧
      e.action check_e2d60c21cc54_10.handling = .yes :=
  recorded_iff check_e2d60c21cc54_10 e
example : tests check_e2d60c21cc54_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第三条（节选）　流域以及核心区、控制区、影响区的具体范围，由市人民政府组织划定并向社会公布。
明列事项的承办核对
-/
def check_97c124674c42_3 : Rule :=
  ⟨"流域以及核心区、控制区、影响区的具体范围", .matter, "市人民政府组织划定并向社会公布"⟩
theorem rule_97c124674c42_3 (e : Evidence) :
    review check_97c124674c42_3 e = .recorded ↔ e.scope check_97c124674c42_3.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_97c124674c42_3 e = .yes ∧ e.office check_97c124674c42_3.handling = .yes ∧
      e.action check_97c124674c42_3.handling = .yes :=
  recorded_iff check_97c124674c42_3 e
example : tests check_97c124674c42_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
