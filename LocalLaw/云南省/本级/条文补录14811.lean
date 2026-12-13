import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第三十一条（节选）　快递企业运输快件的车辆应当经过邮政管理机构核定，喷涂快递企业专用标识，依法办理道路运输许可证。
主语或事项与履行记录
-/
def check_5332dcce0624_31 : Rule :=
  ⟨"快递企业运输快件的车辆", .subject, "应当经过邮政管理机构核定，喷涂快递企业专用标识，依法办理道路运输许可证"⟩
theorem rule_5332dcce0624_31 (e : Evidence) :
    review check_5332dcce0624_31 e = .supports ↔ e.scope check_5332dcce0624_31.lead = .yes ∧
      e.subject check_5332dcce0624_31.lead = .yes ∧ frameMatches check_5332dcce0624_31 e = .yes ∧ e.excepted = .no ∧
      found check_5332dcce0624_31 e true = true ∧ found check_5332dcce0624_31 e false = false :=
  support_iff check_5332dcce0624_31 e
example : tests check_5332dcce0624_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
