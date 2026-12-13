import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第五十二条（节选）　本条例第四十四条至第五十一条规定的相关行政部门的执法权限，因市、县（市、区）人民政府机构改革对相关行政部门职责作出调整或者被列入行政执法改革范围的，由相应的行政执法部门依法行使。
明示前提的承办核对
-/
def check_5a029a726531_52 : Rule :=
  ⟨"本条例第四十四条至第五十一条规定的相关行政部门的执法权限，因市、县（市、区）人民政府机构改革对相关行政部门职责作出调整或者被列入行政执法改革范围的", .ifCase, "相应的行政执法部门依法行使"⟩
theorem rule_5a029a726531_52 (e : Evidence) :
    review check_5a029a726531_52 e = .recorded ↔ e.scope check_5a029a726531_52.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5a029a726531_52 e = .yes ∧ e.office check_5a029a726531_52.handling = .yes ∧
      e.action check_5a029a726531_52.handling = .yes :=
  recorded_iff check_5a029a726531_52 e
example : tests check_5a029a726531_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
