import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第三十五条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，由分组会议或者全体会议对地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_84393de6381b_35 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告", .matter, "分组会议或者全体会议对地方性法规草案修改稿进行审议"⟩
theorem rule_84393de6381b_35 (e : Evidence) :
    review check_84393de6381b_35 e = .recorded ↔ e.scope check_84393de6381b_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_84393de6381b_35 e = .yes ∧ e.office check_84393de6381b_35.handling = .yes ∧
      e.action check_84393de6381b_35.handling = .yes :=
  recorded_iff check_84393de6381b_35 e
example : tests check_84393de6381b_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第三十六条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告，由分组会议对地方性法规草案第二次修改稿进行审议。
明列事项的承办核对
-/
def check_84393de6381b_36 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告", .matter, "分组会议对地方性法规草案第二次修改稿进行审议"⟩
theorem rule_84393de6381b_36 (e : Evidence) :
    review check_84393de6381b_36 e = .recorded ↔ e.scope check_84393de6381b_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_84393de6381b_36 e = .yes ∧ e.office check_84393de6381b_36.handling = .yes ∧
      e.action check_84393de6381b_36.handling = .yes :=
  recorded_iff check_84393de6381b_36 e
example : tests check_84393de6381b_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
