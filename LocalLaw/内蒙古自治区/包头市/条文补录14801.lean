import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第二十九条（节选）　城市的建设和发展，应当优先安排基础设施和公共服务设施的建设，注重保护和改善生态环境，妥善处理新区开发与旧区改建、城市建设与旗县区发展的关系，统筹兼顾进城务工人员生活和周边农村牧区经济社会发展、农牧民生产与生活的需要。
主语或事项与履行记录
-/
def check_4bcc27febdad_29 : Rule :=
  ⟨"城市的建设和发展，", .subject, "应当优先安排基础设施和公共服务设施的建设，注重保护和改善生态环境，妥善处理新区开发与旧区改建、城市建设与旗县区发展的关系，统筹兼顾进城务工人员生活和周边农村牧区经济社会发展、农牧民生产与生活的需要"⟩
theorem rule_4bcc27febdad_29 (e : Evidence) :
    review check_4bcc27febdad_29 e = .supports ↔ e.scope check_4bcc27febdad_29.lead = .yes ∧
      e.subject check_4bcc27febdad_29.lead = .yes ∧ frameMatches check_4bcc27febdad_29 e = .yes ∧ e.excepted = .no ∧
      found check_4bcc27febdad_29 e true = true ∧ found check_4bcc27febdad_29 e false = false :=
  support_iff check_4bcc27febdad_29 e
example : tests check_4bcc27febdad_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
