import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第七条（节选）　物业服务人应当服从政府统一指挥，执行政府依法实施的应急处置措施和其他管理措施，积极配合社区居民委员会、村民委员会开展工作。
明确要求的主语或事项与履行记录
-/
def check_a02c5e47175c_7 : Rule :=
  ⟨"物业服务人", .subject, "应当服从政府统一指挥，执行政府依法实施的应急处置措施和其他管理措施，积极配合社区居民委员会、村民委员会开展工作"⟩
theorem rule_a02c5e47175c_7 (e : Evidence) :
    review check_a02c5e47175c_7 e = .supports ↔ e.scope check_a02c5e47175c_7.lead = .yes ∧
      e.subject check_a02c5e47175c_7.lead = .yes ∧ frameMatches check_a02c5e47175c_7 e = .yes ∧ e.excepted = .no ∧
      found check_a02c5e47175c_7 e true = true ∧ found check_a02c5e47175c_7 e false = false :=
  support_iff check_a02c5e47175c_7 e
example : tests check_a02c5e47175c_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
