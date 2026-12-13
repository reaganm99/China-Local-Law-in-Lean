import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第二十二条（节选）　职工代表调离本企业、退休或者与企业解除、终止劳动关系后，其代表资格自行终止，缺额应由原选举企业按规定程序和结构要求补选。
单字义务词与办理场合与履行记录
-/
def check_b25e711425e5_22 : Rule :=
  ⟨"职工代表调离本企业、退休或者与企业解除、终止劳动关系后，其代表资格自行终止，缺额", .event, "应由原选举企业按规定程序和结构要求补选"⟩
theorem rule_b25e711425e5_22 (e : Evidence) :
    review check_b25e711425e5_22 e = .supports ↔ e.scope check_b25e711425e5_22.lead = .yes ∧
      e.subject check_b25e711425e5_22.lead = .yes ∧ frameMatches check_b25e711425e5_22 e = .yes ∧ e.excepted = .no ∧
      found check_b25e711425e5_22 e true = true ∧ found check_b25e711425e5_22 e false = false :=
  support_iff check_b25e711425e5_22 e
example : tests check_b25e711425e5_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第五条（节选）　受理举报机关对受理的举报案件，一般应在三个月内将调查情况告知举报人。
单字义务词与主语或事项与履行记录
-/
def check_971a5fdc17ba_5 : Rule :=
  ⟨"受理举报机关对受理的举报案件，一般", .subject, "应在三个月内将调查情况告知举报人"⟩
theorem rule_971a5fdc17ba_5 (e : Evidence) :
    review check_971a5fdc17ba_5 e = .supports ↔ e.scope check_971a5fdc17ba_5.lead = .yes ∧
      e.subject check_971a5fdc17ba_5.lead = .yes ∧ frameMatches check_971a5fdc17ba_5 e = .yes ∧ e.excepted = .no ∧
      found check_971a5fdc17ba_5 e true = true ∧ found check_971a5fdc17ba_5 e false = false :=
  support_iff check_971a5fdc17ba_5 e
example : tests check_971a5fdc17ba_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第十一条（节选）　农业环境监督员应从熟悉农业环境保护业务和环境保护法规的人员中选任。
单字义务词与主语或事项与履行记录
-/
def check_38c2bb4ab0e1_11 : Rule :=
  ⟨"农业环境监督员", .subject, "应从熟悉农业环境保护业务和环境保护法规的人员中选任"⟩
theorem rule_38c2bb4ab0e1_11 (e : Evidence) :
    review check_38c2bb4ab0e1_11 e = .supports ↔ e.scope check_38c2bb4ab0e1_11.lead = .yes ∧
      e.subject check_38c2bb4ab0e1_11.lead = .yes ∧ frameMatches check_38c2bb4ab0e1_11 e = .yes ∧ e.excepted = .no ∧
      found check_38c2bb4ab0e1_11 e true = true ∧ found check_38c2bb4ab0e1_11 e false = false :=
  support_iff check_38c2bb4ab0e1_11 e
example : tests check_38c2bb4ab0e1_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第十六条（节选）　农村能源技术推广应与科研单位、大专院校以及群众性科技组织、技术人员相结合，建立、健全社会化的技术推广服务网络。
单字义务词与主语或事项与履行记录
-/
def check_81c1f7a66fad_16 : Rule :=
  ⟨"农村能源技术推广", .subject, "应与科研单位、大专院校以及群众性科技组织、技术人员相结合，建立、健全社会化的技术推广服务网络"⟩
theorem rule_81c1f7a66fad_16 (e : Evidence) :
    review check_81c1f7a66fad_16 e = .supports ↔ e.scope check_81c1f7a66fad_16.lead = .yes ∧
      e.subject check_81c1f7a66fad_16.lead = .yes ∧ frameMatches check_81c1f7a66fad_16 e = .yes ∧ e.excepted = .no ∧
      found check_81c1f7a66fad_16 e true = true ∧ found check_81c1f7a66fad_16 e false = false :=
  support_iff check_81c1f7a66fad_16 e
example : tests check_81c1f7a66fad_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第十五条（节选）　各级人民政府及其教育行政部门、有关部门、单位都应加强对教师的思想政治教育和业务培训，把教师培养培训工作列入本级政府、本部门、本单位教育事业发展长期规划和年度工作计划，多渠道、多层次、多形式培养培训教师。
单字义务词与主语或事项与履行记录
-/
def check_dc5ccb12a94a_15 : Rule :=
  ⟨"各级人民政府及其教育行政部门、有关部门、单位都", .subject, "应加强对教师的思想政治教育和业务培训，把教师培养培训工作列入本级政府、本部门、本单位教育事业发展长期规划和年度工作计划，多渠道、多层次、多形式培养培训教师"⟩
theorem rule_dc5ccb12a94a_15 (e : Evidence) :
    review check_dc5ccb12a94a_15 e = .supports ↔ e.scope check_dc5ccb12a94a_15.lead = .yes ∧
      e.subject check_dc5ccb12a94a_15.lead = .yes ∧ frameMatches check_dc5ccb12a94a_15 e = .yes ∧ e.excepted = .no ∧
      found check_dc5ccb12a94a_15 e true = true ∧ found check_dc5ccb12a94a_15 e false = false :=
  support_iff check_dc5ccb12a94a_15 e
example : tests check_dc5ccb12a94a_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
