import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第十三条（节选）　新建、改建、扩建公共建筑、商业街区、居住区、旅游区、大（中）型建筑等，应当按照停车位配建标准和相关设计方案配建、增建停车场。
主语或事项与履行记录
-/
def check_7425016024ba_13 : Rule :=
  ⟨"新建、改建、扩建公共建筑、商业街区、居住区、旅游区、大（中）型建筑等，", .subject, "应当按照停车位配建标准和相关设计方案配建、增建停车场"⟩
theorem rule_7425016024ba_13 (e : Evidence) :
    review check_7425016024ba_13 e = .supports ↔ e.scope check_7425016024ba_13.lead = .yes ∧
      e.subject check_7425016024ba_13.lead = .yes ∧ frameMatches check_7425016024ba_13 e = .yes ∧ e.excepted = .no ∧
      found check_7425016024ba_13 e true = true ∧ found check_7425016024ba_13 e false = false :=
  support_iff check_7425016024ba_13 e
example : tests check_7425016024ba_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
