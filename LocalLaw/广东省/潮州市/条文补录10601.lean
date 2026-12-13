import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第四十八条（节选）　常务委员会会议第二次审议地方性法规案，法制委员会提出关于法规草案修改情况报告，印发常务委员会会议，由分组会议进一步审议。
明列事项的承办核对
-/
def check_03071e0ac407_48 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，法制委员会提出关于法规草案修改情况报告，印发常务委员会会议", .matter, "分组会议进一步审议"⟩
theorem rule_03071e0ac407_48 (e : Evidence) :
    review check_03071e0ac407_48 e = .recorded ↔ e.scope check_03071e0ac407_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_03071e0ac407_48 e = .yes ∧ e.office check_03071e0ac407_48.handling = .yes ∧
      e.action check_03071e0ac407_48.handling = .yes :=
  recorded_iff check_03071e0ac407_48 e
example : tests check_03071e0ac407_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第四十九条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，由分组会议对法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_03071e0ac407_49 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告", .matter, "分组会议对法规草案修改稿进行审议"⟩
theorem rule_03071e0ac407_49 (e : Evidence) :
    review check_03071e0ac407_49 e = .recorded ↔ e.scope check_03071e0ac407_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_03071e0ac407_49 e = .yes ∧ e.office check_03071e0ac407_49.handling = .yes ∧
      e.action check_03071e0ac407_49.handling = .yes :=
  recorded_iff check_03071e0ac407_49 e
example : tests check_03071e0ac407_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第五十一条（节选）　常务委员会会议审议部分修改地方性法规案、废止地方性法规案，在全体会议上听取提案人的说明和有关专门委员会审议报告或者常务委员会有关工作机构的审查报告，由会议对部分修改地方性法规的决定草案、废止地方性法规的决定草案进行审议。
明列事项的承办核对
-/
def check_03071e0ac407_51 : Rule :=
  ⟨"常务委员会会议审议部分修改地方性法规案、废止地方性法规案，在全体会议上听取提案人的说明和有关专门委员会审议报告或者常务委员会有关工作机构的审查报告", .matter, "会议对部分修改地方性法规的决定草案、废止地方性法规的决定草案进行审议"⟩
theorem rule_03071e0ac407_51 (e : Evidence) :
    review check_03071e0ac407_51 e = .recorded ↔ e.scope check_03071e0ac407_51.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_03071e0ac407_51 e = .yes ∧ e.office check_03071e0ac407_51.handling = .yes ∧
      e.action check_03071e0ac407_51.handling = .yes :=
  recorded_iff check_03071e0ac407_51 e
example : tests check_03071e0ac407_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第二十四条（节选）　在潮州菜名宴、名菜、名点、名店等认定、评选活动中，提供虚假材料骗取资格或者考核不合格的，由认定、评选单位撤销或取消其资格并对外公布。
明示前提的承办核对
-/
def check_1958b54b07d0_24 : Rule :=
  ⟨"在潮州菜名宴、名菜、名点、名店等认定、评选活动中，提供虚假材料骗取资格或者考核不合格的", .ifCase, "认定、评选单位撤销或取消其资格并对外公布"⟩
theorem rule_1958b54b07d0_24 (e : Evidence) :
    review check_1958b54b07d0_24 e = .recorded ↔ e.scope check_1958b54b07d0_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1958b54b07d0_24 e = .yes ∧ e.office check_1958b54b07d0_24.handling = .yes ∧
      e.action check_1958b54b07d0_24.handling = .yes :=
  recorded_iff check_1958b54b07d0_24 e
example : tests check_1958b54b07d0_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
