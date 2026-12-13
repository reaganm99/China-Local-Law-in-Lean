import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第三十四条（节选）　市、县级人民政府水行政、自然资源等主管部门应当积极探索在有条件的区域，科学论证地下水回补可行性，依据有关规定标准，合理开展地下水回补，加强地下水水源涵养，增加地下水战略储备。
主语或事项与履行记录
-/
def check_c03a27a1bde6_34 : Rule :=
  ⟨"市、县级人民政府水行政、自然资源等主管部门", .subject, "应当积极探索在有条件的区域，科学论证地下水回补可行性，依据有关规定标准，合理开展地下水回补，加强地下水水源涵养，增加地下水战略储备"⟩
theorem rule_c03a27a1bde6_34 (e : Evidence) :
    review check_c03a27a1bde6_34 e = .supports ↔ e.scope check_c03a27a1bde6_34.lead = .yes ∧
      e.subject check_c03a27a1bde6_34.lead = .yes ∧ frameMatches check_c03a27a1bde6_34 e = .yes ∧ e.excepted = .no ∧
      found check_c03a27a1bde6_34 e true = true ∧ found check_c03a27a1bde6_34 e false = false :=
  support_iff check_c03a27a1bde6_34 e
example : tests check_c03a27a1bde6_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第八条（节选）　城市供水应当优化水资源配置，优先使用引江水，合理使用地表水，严格控制使用并保护地下水，鼓励使用非常规水。
主语或事项与履行记录
-/
def check_08883c70dd4b_8 : Rule :=
  ⟨"城市供水", .subject, "应当优化水资源配置，优先使用引江水，合理使用地表水，严格控制使用并保护地下水，鼓励使用非常规水"⟩
theorem rule_08883c70dd4b_8 (e : Evidence) :
    review check_08883c70dd4b_8 e = .supports ↔ e.scope check_08883c70dd4b_8.lead = .yes ∧
      e.subject check_08883c70dd4b_8.lead = .yes ∧ frameMatches check_08883c70dd4b_8 e = .yes ∧ e.excepted = .no ∧
      found check_08883c70dd4b_8 e true = true ∧ found check_08883c70dd4b_8 e false = false :=
  support_iff check_08883c70dd4b_8 e
example : tests check_08883c70dd4b_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第三条（节选）　防治大气污染，应当以改善大气环境质量为目标，遵循属地管理、分级负责，源头治理、防治结合，党委领导、政府主导，社会协同、公众参与的原则。
主语或事项与履行记录
-/
def check_9eefe054f758_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当以改善大气环境质量为目标，遵循属地管理、分级负责，源头治理、防治结合，党委领导、政府主导，社会协同、公众参与的原则"⟩
theorem rule_9eefe054f758_3 (e : Evidence) :
    review check_9eefe054f758_3 e = .supports ↔ e.scope check_9eefe054f758_3.lead = .yes ∧
      e.subject check_9eefe054f758_3.lead = .yes ∧ frameMatches check_9eefe054f758_3 e = .yes ∧ e.excepted = .no ∧
      found check_9eefe054f758_3 e true = true ∧ found check_9eefe054f758_3 e false = false :=
  support_iff check_9eefe054f758_3 e
example : tests check_9eefe054f758_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第二十四条（节选）　业主委员会委员候选人应当从热心公益事业、责任心强、具有一定组织能力的业主中确定。
主语或事项与履行记录
-/
def check_56d1cfab6dd6_24 : Rule :=
  ⟨"业主委员会委员候选人", .subject, "应当从热心公益事业、责任心强、具有一定组织能力的业主中确定"⟩
theorem rule_56d1cfab6dd6_24 (e : Evidence) :
    review check_56d1cfab6dd6_24 e = .supports ↔ e.scope check_56d1cfab6dd6_24.lead = .yes ∧
      e.subject check_56d1cfab6dd6_24.lead = .yes ∧ frameMatches check_56d1cfab6dd6_24 e = .yes ∧ e.excepted = .no ∧
      found check_56d1cfab6dd6_24 e true = true ∧ found check_56d1cfab6dd6_24 e false = false :=
  support_iff check_56d1cfab6dd6_24 e
example : tests check_56d1cfab6dd6_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
