import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第五十九条（节选）　列入常务委员会会议议程的地方性法规解释草案，由常务委员会法制工作机构在会议上作说明，分组会议对地方性法规解释草案进行审议。
明列事项的承办核对
-/
def check_89df44f09412_59 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规解释草案", .matter, "常务委员会法制工作机构在会议上作说明，分组会议对地方性法规解释草案进行审议"⟩
theorem rule_89df44f09412_59 (e : Evidence) :
    review check_89df44f09412_59 e = .recorded ↔ e.scope check_89df44f09412_59.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_89df44f09412_59 e = .yes ∧ e.office check_89df44f09412_59.handling = .yes ∧
      e.action check_89df44f09412_59.handling = .yes :=
  recorded_iff check_89df44f09412_59 e
example : tests check_89df44f09412_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
