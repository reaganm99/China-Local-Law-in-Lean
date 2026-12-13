import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第四十条（节选）　各类市政设施工程建设，应当符合城乡规划和国家有关规定及技术规范要求。
主语或事项与履行记录
-/
def check_a828623c4362_40 : Rule :=
  ⟨"各类市政设施工程建设，", .subject, "应当符合城乡规划和国家有关规定及技术规范要求"⟩
theorem rule_a828623c4362_40 (e : Evidence) :
    review check_a828623c4362_40 e = .supports ↔ e.scope check_a828623c4362_40.lead = .yes ∧
      e.subject check_a828623c4362_40.lead = .yes ∧ frameMatches check_a828623c4362_40 e = .yes ∧ e.excepted = .no ∧
      found check_a828623c4362_40 e true = true ∧ found check_a828623c4362_40 e false = false :=
  support_iff check_a828623c4362_40 e
example : tests check_a828623c4362_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
