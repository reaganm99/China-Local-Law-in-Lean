import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第三十五条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，由分组会议或者全体会议对地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_0250b44c6cf1_35 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告", .matter, "分组会议或者全体会议对地方性法规草案修改稿进行审议"⟩
theorem rule_0250b44c6cf1_35 (e : Evidence) :
    review check_0250b44c6cf1_35 e = .recorded ↔ e.scope check_0250b44c6cf1_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0250b44c6cf1_35 e = .yes ∧ e.office check_0250b44c6cf1_35.handling = .yes ∧
      e.action check_0250b44c6cf1_35.handling = .yes :=
  recorded_iff check_0250b44c6cf1_35 e
example : tests check_0250b44c6cf1_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第三十六条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告，由分组会议或者全体会议对地方性法规草案第二次修改稿进行审议。
明列事项的承办核对
-/
def check_0250b44c6cf1_36 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告", .matter, "分组会议或者全体会议对地方性法规草案第二次修改稿进行审议"⟩
theorem rule_0250b44c6cf1_36 (e : Evidence) :
    review check_0250b44c6cf1_36 e = .recorded ↔ e.scope check_0250b44c6cf1_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0250b44c6cf1_36 e = .yes ∧ e.office check_0250b44c6cf1_36.handling = .yes ∧
      e.action check_0250b44c6cf1_36.handling = .yes :=
  recorded_iff check_0250b44c6cf1_36 e
example : tests check_0250b44c6cf1_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第十九条（节选）　业主、业主大会选聘物业服务人的，由业主、业主大会依照法律、法规选聘物业服务人。
明示前提的承办核对
-/
def check_2220f4bfd8f0_19 : Rule :=
  ⟨"业主、业主大会选聘物业服务人的", .ifCase, "业主、业主大会依照法律、法规选聘物业服务人"⟩
theorem rule_2220f4bfd8f0_19 (e : Evidence) :
    review check_2220f4bfd8f0_19 e = .recorded ↔ e.scope check_2220f4bfd8f0_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2220f4bfd8f0_19 e = .yes ∧ e.office check_2220f4bfd8f0_19.handling = .yes ∧
      e.action check_2220f4bfd8f0_19.handling = .yes :=
  recorded_iff check_2220f4bfd8f0_19 e
example : tests check_2220f4bfd8f0_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
