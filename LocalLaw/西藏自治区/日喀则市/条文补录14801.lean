import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第二十二条（节选）　旧城区的改建，应当保护历史文化遗产和传统风貌，合理确定拆迁和建设规模，有计划地对危房集中、基础设施落后的地段进行改建。
主语或事项与履行记录
-/
def check_0ad143170747_22 : Rule :=
  ⟨"旧城区的改建，", .subject, "应当保护历史文化遗产和传统风貌，合理确定拆迁和建设规模，有计划地对危房集中、基础设施落后的地段进行改建"⟩
theorem rule_0ad143170747_22 (e : Evidence) :
    review check_0ad143170747_22 e = .supports ↔ e.scope check_0ad143170747_22.lead = .yes ∧
      e.subject check_0ad143170747_22.lead = .yes ∧ frameMatches check_0ad143170747_22 e = .yes ∧ e.excepted = .no ∧
      found check_0ad143170747_22 e true = true ∧ found check_0ad143170747_22 e false = false :=
  support_iff check_0ad143170747_22 e
example : tests check_0ad143170747_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
