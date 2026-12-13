import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第十五条（节选）　建设项目附属绿化工程应当与主体工程同时规划、设计、施工、验收和交付使用。
主语或事项与履行记录
-/
def check_a7dab256e405_15 : Rule :=
  ⟨"建设项目附属绿化工程", .subject, "应当与主体工程同时规划、设计、施工、验收和交付使用"⟩
theorem rule_a7dab256e405_15 (e : Evidence) :
    review check_a7dab256e405_15 e = .supports ↔ e.scope check_a7dab256e405_15.lead = .yes ∧
      e.subject check_a7dab256e405_15.lead = .yes ∧ frameMatches check_a7dab256e405_15 e = .yes ∧ e.excepted = .no ∧
      found check_a7dab256e405_15 e true = true ∧ found check_a7dab256e405_15 e false = false :=
  support_iff check_a7dab256e405_15 e
example : tests check_a7dab256e405_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第二十九条（节选）　市、县（市、区）精神文明建设指导委员会、人民政府及其有关部门应当深化文明创建活动，将社会主义核心价值观、中华民族传统美德贯穿到文明城市、文明村镇、文明单位、文明校园、文明家庭等文明创建活动和道德模范评选全过程。
主语或事项与履行记录
-/
def check_bc072e6bf9dd_29 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会、人民政府及其有关部门", .subject, "应当深化文明创建活动，将社会主义核心价值观、中华民族传统美德贯穿到文明城市、文明村镇、文明单位、文明校园、文明家庭等文明创建活动和道德模范评选全过程"⟩
theorem rule_bc072e6bf9dd_29 (e : Evidence) :
    review check_bc072e6bf9dd_29 e = .supports ↔ e.scope check_bc072e6bf9dd_29.lead = .yes ∧
      e.subject check_bc072e6bf9dd_29.lead = .yes ∧ frameMatches check_bc072e6bf9dd_29 e = .yes ∧ e.excepted = .no ∧
      found check_bc072e6bf9dd_29 e true = true ∧ found check_bc072e6bf9dd_29 e false = false :=
  support_iff check_bc072e6bf9dd_29 e
example : tests check_bc072e6bf9dd_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第二十二条（节选）　市、县（市、区）文化主管部门应当会同人力资源和社会保障、教育等部门，制定非物质文化遗产人才培养计划，支持学校开设相关专业或者课程和建立教学、传承基地，普及非物质文化遗产传统技艺，培养非物质文化遗产后继人才。
主语或事项与履行记录
-/
def check_ee9e0fdf7f8b_22 : Rule :=
  ⟨"市、县（市、区）文化主管部门", .subject, "应当会同人力资源和社会保障、教育等部门，制定非物质文化遗产人才培养计划，支持学校开设相关专业或者课程和建立教学、传承基地，普及非物质文化遗产传统技艺，培养非物质文化遗产后继人才"⟩
theorem rule_ee9e0fdf7f8b_22 (e : Evidence) :
    review check_ee9e0fdf7f8b_22 e = .supports ↔ e.scope check_ee9e0fdf7f8b_22.lead = .yes ∧
      e.subject check_ee9e0fdf7f8b_22.lead = .yes ∧ frameMatches check_ee9e0fdf7f8b_22 e = .yes ∧ e.excepted = .no ∧
      found check_ee9e0fdf7f8b_22 e true = true ∧ found check_ee9e0fdf7f8b_22 e false = false :=
  support_iff check_ee9e0fdf7f8b_22 e
example : tests check_ee9e0fdf7f8b_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
