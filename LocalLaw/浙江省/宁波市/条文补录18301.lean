import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第十四条（节选）　在开发区内投资兴办企业、事业单位，投资者应向开发区管委会提出申请，依法办理土地使用、工商登记、税务登记等手续。
单字义务词与主语或事项与履行记录
-/
def check_aaf19dfc6b17_14 : Rule :=
  ⟨"在开发区内投资兴办企业、事业单位，投资者", .subject, "应向开发区管委会提出申请，依法办理土地使用、工商登记、税务登记等手续"⟩
theorem rule_aaf19dfc6b17_14 (e : Evidence) :
    review check_aaf19dfc6b17_14 e = .supports ↔ e.scope check_aaf19dfc6b17_14.lead = .yes ∧
      e.subject check_aaf19dfc6b17_14.lead = .yes ∧ frameMatches check_aaf19dfc6b17_14 e = .yes ∧ e.excepted = .no ∧
      found check_aaf19dfc6b17_14 e true = true ∧ found check_aaf19dfc6b17_14 e false = false :=
  support_iff check_aaf19dfc6b17_14 e
example : tests check_aaf19dfc6b17_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第三条（节选）　市、县（市）人民政府应将中等职业教育纳入国民经济和社会发展计划，统筹规划，合理布局，保证质量，积极发展。
单字义务词与主语或事项与履行记录
-/
def check_a89cd1c9031c_3 : Rule :=
  ⟨"市、县（市）人民政府", .subject, "应将中等职业教育纳入国民经济和社会发展计划，统筹规划，合理布局，保证质量，积极发展"⟩
theorem rule_a89cd1c9031c_3 (e : Evidence) :
    review check_a89cd1c9031c_3 e = .supports ↔ e.scope check_a89cd1c9031c_3.lead = .yes ∧
      e.subject check_a89cd1c9031c_3.lead = .yes ∧ frameMatches check_a89cd1c9031c_3 e = .yes ∧ e.excepted = .no ∧
      found check_a89cd1c9031c_3 e true = true ∧ found check_a89cd1c9031c_3 e false = false :=
  support_iff check_a89cd1c9031c_3 e
example : tests check_a89cd1c9031c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第十条（节选）　联合办学的各方应签订联合办学协议，严格履行协议的规定。
单字义务词与主语或事项与履行记录
-/
def check_a89cd1c9031c_10 : Rule :=
  ⟨"联合办学的各方", .subject, "应签订联合办学协议，严格履行协议的规定"⟩
theorem rule_a89cd1c9031c_10 (e : Evidence) :
    review check_a89cd1c9031c_10 e = .supports ↔ e.scope check_a89cd1c9031c_10.lead = .yes ∧
      e.subject check_a89cd1c9031c_10.lead = .yes ∧ frameMatches check_a89cd1c9031c_10 e = .yes ∧ e.excepted = .no ∧
      found check_a89cd1c9031c_10 e true = true ∧ found check_a89cd1c9031c_10 e false = false :=
  support_iff check_a89cd1c9031c_10 e
example : tests check_a89cd1c9031c_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第十九条（节选）　中等职业学校校长应坚持四项基本原则，热爱职业教育事业，有教育工作经历，熟悉专业，掌握一定的教育理论，有较强的组织管理能力。
单字义务词与主语或事项与履行记录
-/
def check_a89cd1c9031c_19 : Rule :=
  ⟨"中等职业学校校长", .subject, "应坚持四项基本原则，热爱职业教育事业，有教育工作经历，熟悉专业，掌握一定的教育理论，有较强的组织管理能力"⟩
theorem rule_a89cd1c9031c_19 (e : Evidence) :
    review check_a89cd1c9031c_19 e = .supports ↔ e.scope check_a89cd1c9031c_19.lead = .yes ∧
      e.subject check_a89cd1c9031c_19.lead = .yes ∧ frameMatches check_a89cd1c9031c_19 e = .yes ∧ e.excepted = .no ∧
      found check_a89cd1c9031c_19 e true = true ∧ found check_a89cd1c9031c_19 e false = false :=
  support_iff check_a89cd1c9031c_19 e
example : tests check_a89cd1c9031c_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第二十五条（节选）　办学单位和学校应为教师的在职学习和进修、培训提供必要条件。
单字义务词与主语或事项与履行记录
-/
def check_a89cd1c9031c_25 : Rule :=
  ⟨"办学单位和学校", .subject, "应为教师的在职学习和进修、培训提供必要条件"⟩
theorem rule_a89cd1c9031c_25 (e : Evidence) :
    review check_a89cd1c9031c_25 e = .supports ↔ e.scope check_a89cd1c9031c_25.lead = .yes ∧
      e.subject check_a89cd1c9031c_25.lead = .yes ∧ frameMatches check_a89cd1c9031c_25 e = .yes ∧ e.excepted = .no ∧
      found check_a89cd1c9031c_25 e true = true ∧ found check_a89cd1c9031c_25 e false = false :=
  support_iff check_a89cd1c9031c_25 e
example : tests check_a89cd1c9031c_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第二十九条（节选）　有关部门和单位对面向农村的中等职业学校毕（结）业生，应在承包土地，发放贷款，获得农业生产资料，领取工商营业执照等方面予以优先照顾。
单字义务词与主语或事项与履行记录
-/
def check_a89cd1c9031c_29 : Rule :=
  ⟨"有关部门和单位对面向农村的中等职业学校毕（结）业生，", .subject, "应在承包土地，发放贷款，获得农业生产资料，领取工商营业执照等方面予以优先照顾"⟩
theorem rule_a89cd1c9031c_29 (e : Evidence) :
    review check_a89cd1c9031c_29 e = .supports ↔ e.scope check_a89cd1c9031c_29.lead = .yes ∧
      e.subject check_a89cd1c9031c_29.lead = .yes ∧ frameMatches check_a89cd1c9031c_29 e = .yes ∧ e.excepted = .no ∧
      found check_a89cd1c9031c_29 e true = true ∧ found check_a89cd1c9031c_29 e false = false :=
  support_iff check_a89cd1c9031c_29 e
example : tests check_a89cd1c9031c_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第三条（节选）　本市行政区域内的国家机关、社会团体、企业事业单位及其他组织和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_6189c2d16e07_3 : Rule :=
  ⟨"本市行政区域内的国家机关、社会团体、企业事业单位及其他组织和个人，均", .subject, "应遵守本条例"⟩
theorem rule_6189c2d16e07_3 (e : Evidence) :
    review check_6189c2d16e07_3 e = .supports ↔ e.scope check_6189c2d16e07_3.lead = .yes ∧
      e.subject check_6189c2d16e07_3.lead = .yes ∧ frameMatches check_6189c2d16e07_3 e = .yes ∧ e.excepted = .no ∧
      found check_6189c2d16e07_3 e true = true ∧ found check_6189c2d16e07_3 e false = false :=
  support_iff check_6189c2d16e07_3 e
example : tests check_6189c2d16e07_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
