import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第三十三条（节选）　常务委员会第三次审议法规案时，在全体会议上听取法制委员会关于法规草案审议结果的报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_a97c2fdcdf8b_33 : Rule :=
  ⟨"常务委员会第三次审议法规案时，在全体会议上听取法制委员会关于法规草案审议结果的报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_a97c2fdcdf8b_33 (e : Evidence) :
    review check_a97c2fdcdf8b_33 e = .recorded ↔ e.scope check_a97c2fdcdf8b_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a97c2fdcdf8b_33 e = .yes ∧ e.office check_a97c2fdcdf8b_33.handling = .yes ∧
      e.action check_a97c2fdcdf8b_33.handling = .yes :=
  recorded_iff check_a97c2fdcdf8b_33 e
example : tests check_a97c2fdcdf8b_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
