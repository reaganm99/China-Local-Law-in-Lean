import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第十六条（节选）　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿。
所列节点之后的承办核对
-/
def check_e412f7978218_16 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议后", .later, "法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿"⟩
theorem rule_e412f7978218_16 (e : Evidence) :
    review check_e412f7978218_16 e = .recorded ↔ e.scope check_e412f7978218_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e412f7978218_16 e = .yes ∧ e.office check_e412f7978218_16.handling = .yes ∧
      e.action check_e412f7978218_16.handling = .yes :=
  recorded_iff check_e412f7978218_16 e
example : tests check_e412f7978218_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿。
明示前提的承办核对
-/
def check_e412f7978218_17 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的", .ifCase, "法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿"⟩
theorem rule_e412f7978218_17 (e : Evidence) :
    review check_e412f7978218_17 e = .recorded ↔ e.scope check_e412f7978218_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e412f7978218_17 e = .yes ∧ e.office check_e412f7978218_17.handling = .yes ∧
      e.action check_e412f7978218_17.handling = .yes :=
  recorded_iff check_e412f7978218_17 e
example : tests check_e412f7978218_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第三十七条（节选）　本条例规定的主要街道和重点区域的范围，由市、县（市、区）人民政府确定并公布。
明列事项的承办核对
-/
def check_a584eab4605a_37 : Rule :=
  ⟨"本条例规定的主要街道和重点区域的范围", .matter, "市、县（市、区）人民政府确定并公布"⟩
theorem rule_a584eab4605a_37 (e : Evidence) :
    review check_a584eab4605a_37 e = .recorded ↔ e.scope check_a584eab4605a_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a584eab4605a_37 e = .yes ∧ e.office check_a584eab4605a_37.handling = .yes ∧
      e.action check_a584eab4605a_37.handling = .yes :=
  recorded_iff check_a584eab4605a_37 e
example : tests check_a584eab4605a_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
