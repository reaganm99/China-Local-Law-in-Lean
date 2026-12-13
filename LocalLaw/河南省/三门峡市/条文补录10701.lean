import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第十五条（节选）　市、县（市、区）和乡（镇）人民政府、街道办事处应当按照要求将本行政区划分为一定数量的网格，明确网格责任单位、具体责任人和工作职责，建立工作制度，保障工作经费，加强监督管理。
主语或事项与履行记录
-/
def check_6706978b09b5_15 : Rule :=
  ⟨"市、县（市、区）和乡（镇）人民政府、街道办事处", .subject, "应当按照要求将本行政区划分为一定数量的网格，明确网格责任单位、具体责任人和工作职责，建立工作制度，保障工作经费，加强监督管理"⟩
theorem rule_6706978b09b5_15 (e : Evidence) :
    review check_6706978b09b5_15 e = .supports ↔ e.scope check_6706978b09b5_15.lead = .yes ∧
      e.subject check_6706978b09b5_15.lead = .yes ∧ frameMatches check_6706978b09b5_15 e = .yes ∧ e.excepted = .no ∧
      found check_6706978b09b5_15 e true = true ∧ found check_6706978b09b5_15 e false = false :=
  support_iff check_6706978b09b5_15 e
example : tests check_6706978b09b5_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第二十一条（节选）　对新建或者扩建钢铁冶炼、水泥、有色金属冶炼、平板玻璃、化工、建筑陶瓷等行业的高排放、高污染项目，市、县（市、区）人民政府应当严格控制。
主语或事项与履行记录
-/
def check_6706978b09b5_21 : Rule :=
  ⟨"对新建或者扩建钢铁冶炼、水泥、有色金属冶炼、平板玻璃、化工、建筑陶瓷等行业的高排放、高污染项目，市、县（市、区）人民政府", .subject, "应当严格控制"⟩
theorem rule_6706978b09b5_21 (e : Evidence) :
    review check_6706978b09b5_21 e = .supports ↔ e.scope check_6706978b09b5_21.lead = .yes ∧
      e.subject check_6706978b09b5_21.lead = .yes ∧ frameMatches check_6706978b09b5_21 e = .yes ∧ e.excepted = .no ∧
      found check_6706978b09b5_21 e true = true ∧ found check_6706978b09b5_21 e false = false :=
  support_iff check_6706978b09b5_21 e
example : tests check_6706978b09b5_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第八条（节选）　市、县（市）、区应当成立由多部门、多学科相关领域专业人员组成的红色资源保护利用专家委员会，对红色资源调查认定、保护管理、传承利用等事项提供咨询、论证、评审等意见。
主语或事项与履行记录
-/
def check_481235dcac19_8 : Rule :=
  ⟨"市、县（市）、区", .subject, "应当成立由多部门、多学科相关领域专业人员组成的红色资源保护利用专家委员会，对红色资源调查认定、保护管理、传承利用等事项提供咨询、论证、评审等意见"⟩
theorem rule_481235dcac19_8 (e : Evidence) :
    review check_481235dcac19_8 e = .supports ↔ e.scope check_481235dcac19_8.lead = .yes ∧
      e.subject check_481235dcac19_8.lead = .yes ∧ frameMatches check_481235dcac19_8 e = .yes ∧ e.excepted = .no ∧
      found check_481235dcac19_8 e true = true ∧ found check_481235dcac19_8 e false = false :=
  support_iff check_481235dcac19_8 e
example : tests check_481235dcac19_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
