import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第十五条（节选）　市人民代表大会常务委员会在大会闭会后审议、研究的代表议案，由常务委员会主任会议交市人民代表大会有关专门委员会、常务委员会有关工作机构先行审议、研究。
明列事项的承办核对
-/
def check_c2046ba81427_15 : Rule :=
  ⟨"市人民代表大会常务委员会在大会闭会后审议、研究的代表议案", .matter, "常务委员会主任会议交市人民代表大会有关专门委员会、常务委员会有关工作机构先行审议、研究"⟩
theorem rule_c2046ba81427_15 (e : Evidence) :
    review check_c2046ba81427_15 e = .recorded ↔ e.scope check_c2046ba81427_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c2046ba81427_15 e = .yes ∧ e.office check_c2046ba81427_15.handling = .yes ∧
      e.action check_c2046ba81427_15.handling = .yes :=
  recorded_iff check_c2046ba81427_15 e
example : tests check_c2046ba81427_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第十条（节选）　业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会的职责。
明示前提的承办核对
-/
def check_2af68e9d832a_10 : Rule :=
  ⟨"业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会的职责"⟩
theorem rule_2af68e9d832a_10 (e : Evidence) :
    review check_2af68e9d832a_10 e = .recorded ↔ e.scope check_2af68e9d832a_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2af68e9d832a_10 e = .yes ∧ e.office check_2af68e9d832a_10.handling = .yes ∧
      e.action check_2af68e9d832a_10.handling = .yes :=
  recorded_iff check_2af68e9d832a_10 e
example : tests check_2af68e9d832a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
