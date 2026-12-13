import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第十四条（节选）　农村村民宅基地的具体标准，由县（市、区）人民政府在省规定的幅度内根据当地实际确定。
明列事项的承办核对
-/
def check_b7005fb61a04_14 : Rule :=
  ⟨"农村村民宅基地的具体标准", .matter, "县（市、区）人民政府在省规定的幅度内根据当地实际确定"⟩
theorem rule_b7005fb61a04_14 (e : Evidence) :
    review check_b7005fb61a04_14 e = .recorded ↔ e.scope check_b7005fb61a04_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b7005fb61a04_14 e = .yes ∧ e.office check_b7005fb61a04_14.handling = .yes ∧
      e.action check_b7005fb61a04_14.handling = .yes :=
  recorded_iff check_b7005fb61a04_14 e
example : tests check_b7005fb61a04_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第十六条（节选）　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿。
所列节点之后的承办核对
-/
def check_d830d133f043_16 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议后", .later, "法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿"⟩
theorem rule_d830d133f043_16 (e : Evidence) :
    review check_d830d133f043_16 e = .recorded ↔ e.scope check_d830d133f043_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d830d133f043_16 e = .yes ∧ e.office check_d830d133f043_16.handling = .yes ∧
      e.action check_d830d133f043_16.handling = .yes :=
  recorded_iff check_d830d133f043_16 e
example : tests check_d830d133f043_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿。
明示前提的承办核对
-/
def check_d830d133f043_17 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的", .ifCase, "法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿"⟩
theorem rule_d830d133f043_17 (e : Evidence) :
    review check_d830d133f043_17 e = .recorded ↔ e.scope check_d830d133f043_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d830d133f043_17 e = .yes ∧ e.office check_d830d133f043_17.handling = .yes ∧
      e.action check_d830d133f043_17.handling = .yes :=
  recorded_iff check_d830d133f043_17 e
example : tests check_d830d133f043_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第二十三条（节选）　公告满一年无人主张权利或者无法确定权利人的，由市、县（市、区）人民政府代为管理。
明示前提的承办核对
-/
def check_4b0f51f78fb4_23 : Rule :=
  ⟨"公告满一年无人主张权利或者无法确定权利人的", .ifCase, "市、县（市、区）人民政府代为管理"⟩
theorem rule_4b0f51f78fb4_23 (e : Evidence) :
    review check_4b0f51f78fb4_23 e = .recorded ↔ e.scope check_4b0f51f78fb4_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4b0f51f78fb4_23 e = .yes ∧ e.office check_4b0f51f78fb4_23.handling = .yes ∧
      e.action check_4b0f51f78fb4_23.handling = .yes :=
  recorded_iff check_4b0f51f78fb4_23 e
example : tests check_4b0f51f78fb4_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
