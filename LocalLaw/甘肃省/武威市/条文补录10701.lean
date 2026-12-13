import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第十三条（节选）　市人民政府有关部门起草的法规草案中涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，市人民政府在提出法规案前应当负责做好协调工作。
前件与履行记录
-/
def check_2655412843ea_13 : Rule :=
  ⟨"市人民政府有关部门起草的法规草案中涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，市人民政府在提出法规案前", .condition, "应当负责做好协调工作"⟩
theorem rule_2655412843ea_13 (e : Evidence) :
    review check_2655412843ea_13 e = .supports ↔ e.scope check_2655412843ea_13.lead = .yes ∧
      e.subject check_2655412843ea_13.lead = .yes ∧ frameMatches check_2655412843ea_13 e = .yes ∧ e.excepted = .no ∧
      found check_2655412843ea_13 e true = true ∧ found check_2655412843ea_13 e false = false :=
  support_iff check_2655412843ea_13 e
example : tests check_2655412843ea_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第四十条（节选）　城市道路、公园、广场和其他公共场所的清扫保洁工作，应当推广机械化清扫、高压冲洗、洒水、喷雾等低尘作业方式，并根据扬尘控制实际情况，合理安排作业时间，适时增加作业频次，提高作业质量，降低地面积尘负荷，防治扬尘污染。
主语或事项与履行记录
-/
def check_ded606e038a1_40 : Rule :=
  ⟨"城市道路、公园、广场和其他公共场所的清扫保洁工作，", .subject, "应当推广机械化清扫、高压冲洗、洒水、喷雾等低尘作业方式，并根据扬尘控制实际情况，合理安排作业时间，适时增加作业频次，提高作业质量，降低地面积尘负荷，防治扬尘污染"⟩
theorem rule_ded606e038a1_40 (e : Evidence) :
    review check_ded606e038a1_40 e = .supports ↔ e.scope check_ded606e038a1_40.lead = .yes ∧
      e.subject check_ded606e038a1_40.lead = .yes ∧ frameMatches check_ded606e038a1_40 e = .yes ∧ e.excepted = .no ∧
      found check_ded606e038a1_40 e true = true ∧ found check_ded606e038a1_40 e false = false :=
  support_iff check_ded606e038a1_40 e
example : tests check_ded606e038a1_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第二十条（节选）　市、县（区）精神文明建设指导委员会办事机构应当深化群众性精神文明创建活动，将文明行为促进工作贯穿文明城市、文明单位、文明村镇、文明校园、文明家庭等文明创建全过程。
主语或事项与履行记录
-/
def check_1b3c8297760d_20 : Rule :=
  ⟨"市、县（区）精神文明建设指导委员会办事机构", .subject, "应当深化群众性精神文明创建活动，将文明行为促进工作贯穿文明城市、文明单位、文明村镇、文明校园、文明家庭等文明创建全过程"⟩
theorem rule_1b3c8297760d_20 (e : Evidence) :
    review check_1b3c8297760d_20 e = .supports ↔ e.scope check_1b3c8297760d_20.lead = .yes ∧
      e.subject check_1b3c8297760d_20.lead = .yes ∧ frameMatches check_1b3c8297760d_20 e = .yes ∧ e.excepted = .no ∧
      found check_1b3c8297760d_20 e true = true ∧ found check_1b3c8297760d_20 e false = false :=
  support_iff check_1b3c8297760d_20 e
example : tests check_1b3c8297760d_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第十七条（节选）　市、县（区）人民政府水行政主管部门应当对取水总量接近用水总量控制指标区域的新建、改建、扩建项目以及新增用水规模的取水许可申请限制审批。
主语或事项与履行记录
-/
def check_4e54edfe860c_17 : Rule :=
  ⟨"市、县（区）人民政府水行政主管部门", .subject, "应当对取水总量接近用水总量控制指标区域的新建、改建、扩建项目以及新增用水规模的取水许可申请限制审批"⟩
theorem rule_4e54edfe860c_17 (e : Evidence) :
    review check_4e54edfe860c_17 e = .supports ↔ e.scope check_4e54edfe860c_17.lead = .yes ∧
      e.subject check_4e54edfe860c_17.lead = .yes ∧ frameMatches check_4e54edfe860c_17 e = .yes ∧ e.excepted = .no ∧
      found check_4e54edfe860c_17 e true = true ∧ found check_4e54edfe860c_17 e false = false :=
  support_iff check_4e54edfe860c_17 e
example : tests check_4e54edfe860c_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第三十八条（节选）　城镇绿化应当选用耐旱型树种和草种，推广应用树盘覆膜、喷灌、滴灌、小管出流等高效节水灌溉方式。
主语或事项与履行记录
-/
def check_4e54edfe860c_38 : Rule :=
  ⟨"城镇绿化", .subject, "应当选用耐旱型树种和草种，推广应用树盘覆膜、喷灌、滴灌、小管出流等高效节水灌溉方式"⟩
theorem rule_4e54edfe860c_38 (e : Evidence) :
    review check_4e54edfe860c_38 e = .supports ↔ e.scope check_4e54edfe860c_38.lead = .yes ∧
      e.subject check_4e54edfe860c_38.lead = .yes ∧ frameMatches check_4e54edfe860c_38 e = .yes ∧ e.excepted = .no ∧
      found check_4e54edfe860c_38 e true = true ∧ found check_4e54edfe860c_38 e false = false :=
  support_iff check_4e54edfe860c_38 e
example : tests check_4e54edfe860c_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
