import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第三条（节选）　规定本行政区域特别重大事项的地方性法规，应当由市人民代表大会制定。
主语或事项与履行记录
-/
def check_d3f3ca786257_3 : Rule :=
  ⟨"规定本行政区域特别重大事项的地方性法规，", .subject, "应当由市人民代表大会制定"⟩
theorem rule_d3f3ca786257_3 (e : Evidence) :
    review check_d3f3ca786257_3 e = .supports ↔ e.scope check_d3f3ca786257_3.lead = .yes ∧
      e.subject check_d3f3ca786257_3.lead = .yes ∧ frameMatches check_d3f3ca786257_3 e = .yes ∧ e.excepted = .no ∧
      found check_d3f3ca786257_3 e true = true ∧ found check_d3f3ca786257_3 e false = false :=
  support_iff check_d3f3ca786257_3 e
example : tests check_d3f3ca786257_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
