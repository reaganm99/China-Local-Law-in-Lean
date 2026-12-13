import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第二十八条（节选）　产业类引导基金应当有一定比例的经费用于相关领域人才项目的引进和实施。
主语或事项与履行记录
-/
def check_dc288d5eb02b_28 : Rule :=
  ⟨"产业类引导基金", .subject, "应当有一定比例的经费用于相关领域人才项目的引进和实施"⟩
theorem rule_dc288d5eb02b_28 (e : Evidence) :
    review check_dc288d5eb02b_28 e = .supports ↔ e.scope check_dc288d5eb02b_28.lead = .yes ∧
      e.subject check_dc288d5eb02b_28.lead = .yes ∧ frameMatches check_dc288d5eb02b_28 e = .yes ∧ e.excepted = .no ∧
      found check_dc288d5eb02b_28 e true = true ∧ found check_dc288d5eb02b_28 e false = false :=
  support_iff check_dc288d5eb02b_28 e
example : tests check_dc288d5eb02b_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第八条（节选）　国家工作人员、人大代表、政协委员、先进模范人物、教育工作者、社会公众人物等，应当在文明行为促进工作中发挥示范表率作用。
主语或事项与履行记录
-/
def check_1aff33edb91e_8 : Rule :=
  ⟨"国家工作人员、人大代表、政协委员、先进模范人物、教育工作者、社会公众人物等，", .subject, "应当在文明行为促进工作中发挥示范表率作用"⟩
theorem rule_1aff33edb91e_8 (e : Evidence) :
    review check_1aff33edb91e_8 e = .supports ↔ e.scope check_1aff33edb91e_8.lead = .yes ∧
      e.subject check_1aff33edb91e_8.lead = .yes ∧ frameMatches check_1aff33edb91e_8 e = .yes ∧ e.excepted = .no ∧
      found check_1aff33edb91e_8 e true = true ∧ found check_1aff33edb91e_8 e false = false :=
  support_iff check_1aff33edb91e_8 e
example : tests check_1aff33edb91e_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门，精神文明建设指导委员会及其工作机构，应当深化群众性精神文明创建活动，建立完善文明城市长效管理工作机制，深入开展创建文明城市、文明村镇、文明单位、文明家庭、文明校园等活动，培育精神文明建设特色品牌。
主语或事项与履行记录
-/
def check_1aff33edb91e_25 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门，精神文明建设指导委员会及其工作机构，", .subject, "应当深化群众性精神文明创建活动，建立完善文明城市长效管理工作机制，深入开展创建文明城市、文明村镇、文明单位、文明家庭、文明校园等活动，培育精神文明建设特色品牌"⟩
theorem rule_1aff33edb91e_25 (e : Evidence) :
    review check_1aff33edb91e_25 e = .supports ↔ e.scope check_1aff33edb91e_25.lead = .yes ∧
      e.subject check_1aff33edb91e_25.lead = .yes ∧ frameMatches check_1aff33edb91e_25 e = .yes ∧ e.excepted = .no ∧
      found check_1aff33edb91e_25 e true = true ∧ found check_1aff33edb91e_25 e false = false :=
  support_iff check_1aff33edb91e_25 e
example : tests check_1aff33edb91e_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第十二条（节选）　市、县（市、区）、镇人民政府（街道办事处）应当根据水利工程的规模，按照有关规定，遵循精简高效原则，明确水利工程管理与养护主体，落实管理、养护责任。
主语或事项与履行记录
-/
def check_39f3af7ad3ce_12 : Rule :=
  ⟨"市、县（市、区）、镇人民政府（街道办事处）", .subject, "应当根据水利工程的规模，按照有关规定，遵循精简高效原则，明确水利工程管理与养护主体，落实管理、养护责任"⟩
theorem rule_39f3af7ad3ce_12 (e : Evidence) :
    review check_39f3af7ad3ce_12 e = .supports ↔ e.scope check_39f3af7ad3ce_12.lead = .yes ∧
      e.subject check_39f3af7ad3ce_12.lead = .yes ∧ frameMatches check_39f3af7ad3ce_12 e = .yes ∧ e.excepted = .no ∧
      found check_39f3af7ad3ce_12 e true = true ∧ found check_39f3af7ad3ce_12 e false = false :=
  support_iff check_39f3af7ad3ce_12 e
example : tests check_39f3af7ad3ce_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
