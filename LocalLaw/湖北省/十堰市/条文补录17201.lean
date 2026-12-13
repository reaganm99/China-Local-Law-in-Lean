import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第十五条（节选）　畜禽养殖散户应当建设与饲养规模相适应的畜禽养殖废弃物收集、贮存等设施，采取畜禽养殖废弃物就地就近消纳或者交由专业机构代为处理等措施。
明确要求的主语或事项与履行记录
-/
def check_2fa121d39c19_15 : Rule :=
  ⟨"畜禽养殖散户", .subject, "应当建设与饲养规模相适应的畜禽养殖废弃物收集、贮存等设施，采取畜禽养殖废弃物就地就近消纳或者交由专业机构代为处理等措施"⟩
theorem rule_2fa121d39c19_15 (e : Evidence) :
    review check_2fa121d39c19_15 e = .supports ↔ e.scope check_2fa121d39c19_15.lead = .yes ∧
      e.subject check_2fa121d39c19_15.lead = .yes ∧ frameMatches check_2fa121d39c19_15 e = .yes ∧ e.excepted = .no ∧
      found check_2fa121d39c19_15 e true = true ∧ found check_2fa121d39c19_15 e false = false :=
  support_iff check_2fa121d39c19_15 e
example : tests check_2fa121d39c19_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第二十一条（节选）　商品经营者和服务提供者应当依法诚信经营，不欺诈、诱导或者强制消费，不散发、张贴小广告，不违章出店经营，不违规摆摊设点、占道经营，保持生产经营场所整洁，履行门前三包责任。
明确要求的主语或事项与履行记录
-/
def check_5a029a726531_21 : Rule :=
  ⟨"商品经营者和服务提供者", .subject, "应当依法诚信经营，不欺诈、诱导或者强制消费，不散发、张贴小广告，不违章出店经营，不违规摆摊设点、占道经营，保持生产经营场所整洁，履行门前三包责任"⟩
theorem rule_5a029a726531_21 (e : Evidence) :
    review check_5a029a726531_21 e = .supports ↔ e.scope check_5a029a726531_21.lead = .yes ∧
      e.subject check_5a029a726531_21.lead = .yes ∧ frameMatches check_5a029a726531_21 e = .yes ∧ e.excepted = .no ∧
      found check_5a029a726531_21 e true = true ∧ found check_5a029a726531_21 e false = false :=
  support_iff check_5a029a726531_21 e
example : tests check_5a029a726531_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
