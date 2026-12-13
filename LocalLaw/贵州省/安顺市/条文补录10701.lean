import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第二十二条（节选）　建设项目竣工验收，应当有绿化部门参加。
主语或事项与履行记录
-/
def check_f5f96acfdd47_22 : Rule :=
  ⟨"建设项目竣工验收，", .subject, "应当有绿化部门参加"⟩
theorem rule_f5f96acfdd47_22 (e : Evidence) :
    review check_f5f96acfdd47_22 e = .supports ↔ e.scope check_f5f96acfdd47_22.lead = .yes ∧
      e.subject check_f5f96acfdd47_22.lead = .yes ∧ frameMatches check_f5f96acfdd47_22 e = .yes ∧ e.excepted = .no ∧
      found check_f5f96acfdd47_22 e true = true ∧ found check_f5f96acfdd47_22 e false = false :=
  support_iff check_f5f96acfdd47_22 e
example : tests check_f5f96acfdd47_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
