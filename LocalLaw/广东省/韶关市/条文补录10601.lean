import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第三十七条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于法规草案修改情况的报告，由分组会议进一步审议。
明列事项的承办核对
-/
def check_a8ca1805338b_37 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于法规草案修改情况的报告", .matter, "分组会议进一步审议"⟩
theorem rule_a8ca1805338b_37 (e : Evidence) :
    review check_a8ca1805338b_37 e = .recorded ↔ e.scope check_a8ca1805338b_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a8ca1805338b_37 e = .yes ∧ e.office check_a8ca1805338b_37.handling = .yes ∧
      e.action check_a8ca1805338b_37.handling = .yes :=
  recorded_iff check_a8ca1805338b_37 e
example : tests check_a8ca1805338b_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第三十八条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_a8ca1805338b_38 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_a8ca1805338b_38 (e : Evidence) :
    review check_a8ca1805338b_38 e = .recorded ↔ e.scope check_a8ca1805338b_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a8ca1805338b_38 e = .yes ∧ e.office check_a8ca1805338b_38.handling = .yes ∧
      e.action check_a8ca1805338b_38.handling = .yes :=
  recorded_iff check_a8ca1805338b_38 e
example : tests check_a8ca1805338b_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第四十条（节选）　常务委员会会议审议修改地方性法规案、废止地方性法规案，在全体会议上听取提案人的说明，由分组会议对地方性法规的修改的、废止的决定草案进行审议。
明列事项的承办核对
-/
def check_a8ca1805338b_40 : Rule :=
  ⟨"常务委员会会议审议修改地方性法规案、废止地方性法规案，在全体会议上听取提案人的说明", .matter, "分组会议对地方性法规的修改的、废止的决定草案进行审议"⟩
theorem rule_a8ca1805338b_40 (e : Evidence) :
    review check_a8ca1805338b_40 e = .recorded ↔ e.scope check_a8ca1805338b_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a8ca1805338b_40 e = .yes ∧ e.office check_a8ca1805338b_40.handling = .yes ∧
      e.action check_a8ca1805338b_40.handling = .yes :=
  recorded_iff check_a8ca1805338b_40 e
example : tests check_a8ca1805338b_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第六十三条（节选）　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释草案的说明，分组会议对法规解释草案进行审议。
明列事项的承办核对
-/
def check_a8ca1805338b_63 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规解释案", .matter, "常务委员会法制工作机构在会议上作法规解释草案的说明，分组会议对法规解释草案进行审议"⟩
theorem rule_a8ca1805338b_63 (e : Evidence) :
    review check_a8ca1805338b_63 e = .recorded ↔ e.scope check_a8ca1805338b_63.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a8ca1805338b_63 e = .yes ∧ e.office check_a8ca1805338b_63.handling = .yes ∧
      e.action check_a8ca1805338b_63.handling = .yes :=
  recorded_iff check_a8ca1805338b_63 e
example : tests check_a8ca1805338b_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
