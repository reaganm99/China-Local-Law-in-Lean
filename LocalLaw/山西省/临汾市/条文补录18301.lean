import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第十三条（节选）　在岩溶泉域保护范围内新建、改建、扩建建设项目，建设单位在开工前须编制泉域水资源影响评价报告，并经行政审批部门批准。
单字义务词与主语或事项与履行记录
-/
def check_d0f08edf5771_13 : Rule :=
  ⟨"在岩溶泉域保护范围内新建、改建、扩建建设项目，建设单位在开工前", .subject, "须编制泉域水资源影响评价报告，并经行政审批部门批准"⟩
theorem rule_d0f08edf5771_13 (e : Evidence) :
    review check_d0f08edf5771_13 e = .supports ↔ e.scope check_d0f08edf5771_13.lead = .yes ∧
      e.subject check_d0f08edf5771_13.lead = .yes ∧ frameMatches check_d0f08edf5771_13 e = .yes ∧ e.excepted = .no ∧
      found check_d0f08edf5771_13 e true = true ∧ found check_d0f08edf5771_13 e false = false :=
  support_iff check_d0f08edf5771_13 e
example : tests check_d0f08edf5771_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第十二条（节选）　符合划拨用地目录的建设项目，规划和自然资源主管部门应在选址意见书中明确其海绵城市设施建设基本要求。
单字义务词与主语或事项与履行记录
-/
def check_8fd637efd0d6_12 : Rule :=
  ⟨"符合划拨用地目录的建设项目，规划和自然资源主管部门", .subject, "应在选址意见书中明确其海绵城市设施建设基本要求"⟩
theorem rule_8fd637efd0d6_12 (e : Evidence) :
    review check_8fd637efd0d6_12 e = .supports ↔ e.scope check_8fd637efd0d6_12.lead = .yes ∧
      e.subject check_8fd637efd0d6_12.lead = .yes ∧ frameMatches check_8fd637efd0d6_12 e = .yes ∧ e.excepted = .no ∧
      found check_8fd637efd0d6_12 e true = true ∧ found check_8fd637efd0d6_12 e false = false :=
  support_iff check_8fd637efd0d6_12 e
example : tests check_8fd637efd0d6_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
