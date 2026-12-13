import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第二十条（节选）　只有一个业主的，或者业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
明示前提的承办核对
-/
def check_c722dd296872_20 : Rule :=
  ⟨"只有一个业主的，或者业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会职责"⟩
theorem rule_c722dd296872_20 (e : Evidence) :
    review check_c722dd296872_20 e = .recorded ↔ e.scope check_c722dd296872_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c722dd296872_20 e = .yes ∧ e.office check_c722dd296872_20.handling = .yes ∧
      e.action check_c722dd296872_20.handling = .yes :=
  recorded_iff check_c722dd296872_20 e
example : tests check_c722dd296872_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第二条（节选）　开发区内的社会事务管理，由所在地人民政府在其管辖权范围内负责。
明列事项的承办核对
-/
def check_d8d1d272783e_2 : Rule :=
  ⟨"开发区内的社会事务管理", .matter, "所在地人民政府在其管辖权范围内负责"⟩
theorem rule_d8d1d272783e_2 (e : Evidence) :
    review check_d8d1d272783e_2 e = .recorded ↔ e.scope check_d8d1d272783e_2.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d8d1d272783e_2 e = .yes ∧ e.office check_d8d1d272783e_2.handling = .yes ∧
      e.action check_d8d1d272783e_2.handling = .yes :=
  recorded_iff check_d8d1d272783e_2 e
example : tests check_d8d1d272783e_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
