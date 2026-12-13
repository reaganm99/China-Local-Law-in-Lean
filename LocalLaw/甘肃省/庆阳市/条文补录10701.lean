import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第八条（节选）　确定布局的居民点的范围和界线，应当兼顾村庄户籍人口规模与宅基地用地需求变化的适度性，以及村民生产、生活需要。
主语或事项与履行记录
-/
def check_f78c0f63a0fc_8 : Rule :=
  ⟨"确定布局的居民点的范围和界线，", .subject, "应当兼顾村庄户籍人口规模与宅基地用地需求变化的适度性，以及村民生产、生活需要"⟩
theorem rule_f78c0f63a0fc_8 (e : Evidence) :
    review check_f78c0f63a0fc_8 e = .supports ↔ e.scope check_f78c0f63a0fc_8.lead = .yes ∧
      e.subject check_f78c0f63a0fc_8.lead = .yes ∧ frameMatches check_f78c0f63a0fc_8 e = .yes ∧ e.excepted = .no ∧
      found check_f78c0f63a0fc_8 e true = true ∧ found check_f78c0f63a0fc_8 e false = false :=
  support_iff check_f78c0f63a0fc_8 e
example : tests check_f78c0f63a0fc_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第十二条（节选）　农村村民住房建设，应当严格按照乡村建设规划许可证规定的宅基地位置、面积、层数、高度等进行设计施工。
主语或事项与履行记录
-/
def check_f78c0f63a0fc_12 : Rule :=
  ⟨"农村村民住房建设，", .subject, "应当严格按照乡村建设规划许可证规定的宅基地位置、面积、层数、高度等进行设计施工"⟩
theorem rule_f78c0f63a0fc_12 (e : Evidence) :
    review check_f78c0f63a0fc_12 e = .supports ↔ e.scope check_f78c0f63a0fc_12.lead = .yes ∧
      e.subject check_f78c0f63a0fc_12.lead = .yes ∧ frameMatches check_f78c0f63a0fc_12 e = .yes ∧ e.excepted = .no ∧
      found check_f78c0f63a0fc_12 e true = true ∧ found check_f78c0f63a0fc_12 e false = false :=
  support_iff check_f78c0f63a0fc_12 e
example : tests check_f78c0f63a0fc_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第九条（节选）　划分物业管理区域，应当充分考虑规划条件、土地使用权属范围、建筑物规模、共用设施设备、自然界限、社区建设等因素，遵循方便生活和工作，有利于社区建设和管理，降低管理成本，提高服务便利化的原则。
主语或事项与履行记录
-/
def check_e39cb1f0f207_9 : Rule :=
  ⟨"划分物业管理区域，", .subject, "应当充分考虑规划条件、土地使用权属范围、建筑物规模、共用设施设备、自然界限、社区建设等因素，遵循方便生活和工作，有利于社区建设和管理，降低管理成本，提高服务便利化的原则"⟩
theorem rule_e39cb1f0f207_9 (e : Evidence) :
    review check_e39cb1f0f207_9 e = .supports ↔ e.scope check_e39cb1f0f207_9.lead = .yes ∧
      e.subject check_e39cb1f0f207_9.lead = .yes ∧ frameMatches check_e39cb1f0f207_9 e = .yes ∧ e.excepted = .no ∧
      found check_e39cb1f0f207_9 e true = true ∧ found check_e39cb1f0f207_9 e false = false :=
  support_iff check_e39cb1f0f207_9 e
example : tests check_e39cb1f0f207_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
