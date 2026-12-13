import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第二十九条（节选）　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，向主席团提出地方性法规草案表决稿。
明列事项的承办核对
-/
def check_fa0e2ee84748_29 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议", .matter, "法制委员会根据各代表团的审议意见进行修改，向主席团提出地方性法规草案表决稿"⟩
theorem rule_fa0e2ee84748_29 (e : Evidence) :
    review check_fa0e2ee84748_29 e = .recorded ↔ e.scope check_fa0e2ee84748_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fa0e2ee84748_29 e = .yes ∧ e.office check_fa0e2ee84748_29.handling = .yes ∧
      e.action check_fa0e2ee84748_29.handling = .yes :=
  recorded_iff check_fa0e2ee84748_29 e
example : tests check_fa0e2ee84748_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第三十七条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告，由分组会议对地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_fa0e2ee84748_37 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议结果的报告", .matter, "分组会议对地方性法规草案修改稿进行审议"⟩
theorem rule_fa0e2ee84748_37 (e : Evidence) :
    review check_fa0e2ee84748_37 e = .recorded ↔ e.scope check_fa0e2ee84748_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fa0e2ee84748_37 e = .yes ∧ e.office check_fa0e2ee84748_37.handling = .yes ∧
      e.action check_fa0e2ee84748_37.handling = .yes :=
  recorded_iff check_fa0e2ee84748_37 e
example : tests check_fa0e2ee84748_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
