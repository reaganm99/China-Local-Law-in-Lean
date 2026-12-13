import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第二十六条（节选）　新建、改建、扩建的农村污水集中处理设施，应符合国家和省有关规定，保证排放的污水符合国家相关标准。
单字义务词与主语或事项与履行记录
-/
def check_e42f7b6b9aee_26 : Rule :=
  ⟨"新建、改建、扩建的农村污水集中处理设施，", .subject, "应符合国家和省有关规定，保证排放的污水符合国家相关标准"⟩
theorem rule_e42f7b6b9aee_26 (e : Evidence) :
    review check_e42f7b6b9aee_26 e = .supports ↔ e.scope check_e42f7b6b9aee_26.lead = .yes ∧
      e.subject check_e42f7b6b9aee_26.lead = .yes ∧ frameMatches check_e42f7b6b9aee_26 e = .yes ∧ e.excepted = .no ∧
      found check_e42f7b6b9aee_26 e true = true ∧ found check_e42f7b6b9aee_26 e false = false :=
  support_iff check_e42f7b6b9aee_26 e
example : tests check_e42f7b6b9aee_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
