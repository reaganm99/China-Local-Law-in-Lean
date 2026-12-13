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
第二十七条（节选）　物业服务企业主要负责人是安全管理第一责任人，应当组织制定并实施各项安全管理制度和物业安全管理操作手册，明确物业安全作业标准。
主语或事项与履行记录
-/
def check_6bddf5aebdfd_27 : Rule :=
  ⟨"物业服务企业主要负责人是安全管理第一责任人，", .subject, "应当组织制定并实施各项安全管理制度和物业安全管理操作手册，明确物业安全作业标准"⟩
theorem rule_6bddf5aebdfd_27 (e : Evidence) :
    review check_6bddf5aebdfd_27 e = .supports ↔ e.scope check_6bddf5aebdfd_27.lead = .yes ∧
      e.subject check_6bddf5aebdfd_27.lead = .yes ∧ frameMatches check_6bddf5aebdfd_27 e = .yes ∧ e.excepted = .no ∧
      found check_6bddf5aebdfd_27 e true = true ∧ found check_6bddf5aebdfd_27 e false = false :=
  support_iff check_6bddf5aebdfd_27 e
example : tests check_6bddf5aebdfd_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
