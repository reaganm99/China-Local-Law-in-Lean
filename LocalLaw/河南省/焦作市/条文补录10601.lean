import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第三十六条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，并将有关的专门委员会或者常务委员会工作机构提出的初审情况的报告印发会议，由分组会议对地方性法规草案进行审议。
明列事项的承办核对
-/
def check_2171a2ca3155_36 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，并将有关的专门委员会或者常务委员会工作机构提出的初审情况的报告印发会议", .matter, "分组会议对地方性法规草案进行审议"⟩
theorem rule_2171a2ca3155_36 (e : Evidence) :
    review check_2171a2ca3155_36 e = .recorded ↔ e.scope check_2171a2ca3155_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2171a2ca3155_36 e = .yes ∧ e.office check_2171a2ca3155_36.handling = .yes ∧
      e.action check_2171a2ca3155_36.handling = .yes :=
  recorded_iff check_2171a2ca3155_36 e
example : tests check_2171a2ca3155_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第三十八条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议修改情况的报告，由分组会议对法制委员会提出的地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_2171a2ca3155_38 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议修改情况的报告", .matter, "分组会议对法制委员会提出的地方性法规草案修改稿进行审议"⟩
theorem rule_2171a2ca3155_38 (e : Evidence) :
    review check_2171a2ca3155_38 e = .recorded ↔ e.scope check_2171a2ca3155_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2171a2ca3155_38 e = .yes ∧ e.office check_2171a2ca3155_38.handling = .yes ∧
      e.action check_2171a2ca3155_38.handling = .yes :=
  recorded_iff check_2171a2ca3155_38 e
example : tests check_2171a2ca3155_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第十九条（节选）　建设责任主体不明确的，由市、县（市、区）人民政府根据实际情况确定。
明示前提的承办核对
-/
def check_49d37d16ddd2_19 : Rule :=
  ⟨"建设责任主体不明确的", .ifCase, "市、县（市、区）人民政府根据实际情况确定"⟩
theorem rule_49d37d16ddd2_19 (e : Evidence) :
    review check_49d37d16ddd2_19 e = .recorded ↔ e.scope check_49d37d16ddd2_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_49d37d16ddd2_19 e = .yes ∧ e.office check_49d37d16ddd2_19.handling = .yes ∧
      e.action check_49d37d16ddd2_19.handling = .yes :=
  recorded_iff check_49d37d16ddd2_19 e
example : tests check_49d37d16ddd2_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
