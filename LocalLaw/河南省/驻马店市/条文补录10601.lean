import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第二十一条（节选）　绿地责任人不明的，由属地城市绿化主管部门会同乡、镇人民政府或者街道办事处予以确定。
明示前提的承办核对
-/
def check_7b62e7946981_21 : Rule :=
  ⟨"绿地责任人不明的", .ifCase, "属地城市绿化主管部门会同乡、镇人民政府或者街道办事处予以确定"⟩
theorem rule_7b62e7946981_21 (e : Evidence) :
    review check_7b62e7946981_21 e = .recorded ↔ e.scope check_7b62e7946981_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7b62e7946981_21 e = .yes ∧ e.office check_7b62e7946981_21.handling = .yes ∧
      e.action check_7b62e7946981_21.handling = .yes :=
  recorded_iff check_7b62e7946981_21 e
example : tests check_7b62e7946981_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
