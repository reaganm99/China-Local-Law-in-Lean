import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第二十一条（节选）　有限空间内盛装或者残留的物料对作业存在危害的，应当进行清空、清洗或者置换；
明确要求的前件与履行记录
-/
def check_6bddf5aebdfd_21 : Rule :=
  ⟨"有限空间内盛装或者残留的物料对作业存在危害的，", .condition, "应当进行清空、清洗或者置换"⟩
theorem rule_6bddf5aebdfd_21 (e : Evidence) :
    review check_6bddf5aebdfd_21 e = .supports ↔ e.scope check_6bddf5aebdfd_21.lead = .yes ∧
      e.subject check_6bddf5aebdfd_21.lead = .yes ∧ frameMatches check_6bddf5aebdfd_21 e = .yes ∧ e.excepted = .no ∧
      found check_6bddf5aebdfd_21 e true = true ∧ found check_6bddf5aebdfd_21 e false = false :=
  support_iff check_6bddf5aebdfd_21 e
example : tests check_6bddf5aebdfd_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第三十二条（节选）　组织集体活动、校外活动应当制定应急措施。
明确要求的主语或事项与履行记录
-/
def check_6bddf5aebdfd_32 : Rule :=
  ⟨"组织集体活动、校外活动", .subject, "应当制定应急措施"⟩
theorem rule_6bddf5aebdfd_32 (e : Evidence) :
    review check_6bddf5aebdfd_32 e = .supports ↔ e.scope check_6bddf5aebdfd_32.lead = .yes ∧
      e.subject check_6bddf5aebdfd_32.lead = .yes ∧ frameMatches check_6bddf5aebdfd_32 e = .yes ∧ e.excepted = .no ∧
      found check_6bddf5aebdfd_32 e true = true ∧ found check_6bddf5aebdfd_32 e false = false :=
  support_iff check_6bddf5aebdfd_32 e
example : tests check_6bddf5aebdfd_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
