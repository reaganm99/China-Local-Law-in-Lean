import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第四十二条（节选）　市人民代表大会常务委员会会议第三次审议地方性法规案，先在全体会议上听取法制委员会关于地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_ff11cf0aafc1_42 : Rule :=
  ⟨"市人民代表大会常务委员会会议第三次审议地方性法规案，先在全体会议上听取法制委员会关于地方性法规草案修改情况的报告", .matter, "分组会议对地方性法规草案修改稿进行审议"⟩
theorem rule_ff11cf0aafc1_42 (e : Evidence) :
    review check_ff11cf0aafc1_42 e = .recorded ↔ e.scope check_ff11cf0aafc1_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ff11cf0aafc1_42 e = .yes ∧ e.office check_ff11cf0aafc1_42.handling = .yes ∧
      e.action check_ff11cf0aafc1_42.handling = .yes :=
  recorded_iff check_ff11cf0aafc1_42 e
example : tests check_ff11cf0aafc1_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
