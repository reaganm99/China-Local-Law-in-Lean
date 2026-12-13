import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第八条（节选）　依法提出申请举行集会、游行、示威，必须有负责人。
主语或事项与履行记录
-/
def check_e270f298d61e_8 : Rule :=
  ⟨"依法提出申请举行集会、游行、示威，", .subject, "必须有负责人"⟩
theorem rule_e270f298d61e_8 (e : Evidence) :
    review check_e270f298d61e_8 e = .supports ↔ e.scope check_e270f298d61e_8.lead = .yes ∧
      e.subject check_e270f298d61e_8.lead = .yes ∧ frameMatches check_e270f298d61e_8 e = .yes ∧ e.excepted = .no ∧
      found check_e270f298d61e_8 e true = true ∧ found check_e270f298d61e_8 e false = false :=
  support_iff check_e270f298d61e_8 e
example : tests check_e270f298d61e_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第二条（节选）　本省行政区域内政府数据共享开放及其相关管理活动，应当遵守本条例。
主语或事项与履行记录
-/
def check_edf5d9e01731_2 : Rule :=
  ⟨"本省行政区域内政府数据共享开放及其相关管理活动，", .subject, "应当遵守本条例"⟩
theorem rule_edf5d9e01731_2 (e : Evidence) :
    review check_edf5d9e01731_2 e = .supports ↔ e.scope check_edf5d9e01731_2.lead = .yes ∧
      e.subject check_edf5d9e01731_2.lead = .yes ∧ frameMatches check_edf5d9e01731_2 e = .yes ∧ e.excepted = .no ∧
      found check_edf5d9e01731_2 e true = true ∧ found check_edf5d9e01731_2 e false = false :=
  support_iff check_edf5d9e01731_2 e
example : tests check_edf5d9e01731_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
