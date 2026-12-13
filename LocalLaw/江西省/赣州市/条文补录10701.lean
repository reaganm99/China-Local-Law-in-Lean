import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第六十五条（节选）　代表在市人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_f0f6c9e5c15a_65 : Rule :=
  ⟨"代表在市人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_f0f6c9e5c15a_65 (e : Evidence) :
    review check_f0f6c9e5c15a_65 e = .supports ↔ e.scope check_f0f6c9e5c15a_65.lead = .yes ∧
      e.subject check_f0f6c9e5c15a_65.lead = .yes ∧ frameMatches check_f0f6c9e5c15a_65 e = .yes ∧ e.excepted = .no ∧
      found check_f0f6c9e5c15a_65 e true = true ∧ found check_f0f6c9e5c15a_65 e false = false :=
  support_iff check_f0f6c9e5c15a_65 e
example : tests check_f0f6c9e5c15a_65 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第六十九条（节选）　选举和罢免案，应当采用无记名投票方式。
主语或事项与履行记录
-/
def check_f0f6c9e5c15a_69 : Rule :=
  ⟨"选举和罢免案，", .subject, "应当采用无记名投票方式"⟩
theorem rule_f0f6c9e5c15a_69 (e : Evidence) :
    review check_f0f6c9e5c15a_69 e = .supports ↔ e.scope check_f0f6c9e5c15a_69.lead = .yes ∧
      e.subject check_f0f6c9e5c15a_69.lead = .yes ∧ frameMatches check_f0f6c9e5c15a_69 e = .yes ∧ e.excepted = .no ∧
      found check_f0f6c9e5c15a_69 e true = true ∧ found check_f0f6c9e5c15a_69 e false = false :=
  support_iff check_f0f6c9e5c15a_69 e
example : tests check_f0f6c9e5c15a_69 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第十二条（节选）　养犬人应当将超出限养数量的犬只或者放弃饲养的犬只转送他人或者送交犬只收容救助场所。
主语或事项与履行记录
-/
def check_49e04f2055dd_12 : Rule :=
  ⟨"养犬人", .subject, "应当将超出限养数量的犬只或者放弃饲养的犬只转送他人或者送交犬只收容救助场所"⟩
theorem rule_49e04f2055dd_12 (e : Evidence) :
    review check_49e04f2055dd_12 e = .supports ↔ e.scope check_49e04f2055dd_12.lead = .yes ∧
      e.subject check_49e04f2055dd_12.lead = .yes ∧ frameMatches check_49e04f2055dd_12 e = .yes ∧ e.excepted = .no ∧
      found check_49e04f2055dd_12 e true = true ∧ found check_49e04f2055dd_12 e false = false :=
  support_iff check_49e04f2055dd_12 e
example : tests check_49e04f2055dd_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第三十一条（节选）　市、县（市、区）人民政府财政、科学技术主管部门应当会同有关部门，建立健全财政性科技经费预算绩效管理制度，制定预算绩效管理指标和标准体系，加强财政性科技经费全过程预算绩效管理，依法公开预算绩效管理信息。
主语或事项与履行记录
-/
def check_ebc53005dcdc_31 : Rule :=
  ⟨"市、县（市、区）人民政府财政、科学技术主管部门", .subject, "应当会同有关部门，建立健全财政性科技经费预算绩效管理制度，制定预算绩效管理指标和标准体系，加强财政性科技经费全过程预算绩效管理，依法公开预算绩效管理信息"⟩
theorem rule_ebc53005dcdc_31 (e : Evidence) :
    review check_ebc53005dcdc_31 e = .supports ↔ e.scope check_ebc53005dcdc_31.lead = .yes ∧
      e.subject check_ebc53005dcdc_31.lead = .yes ∧ frameMatches check_ebc53005dcdc_31 e = .yes ∧ e.excepted = .no ∧
      found check_ebc53005dcdc_31 e true = true ∧ found check_ebc53005dcdc_31 e false = false :=
  support_iff check_ebc53005dcdc_31 e
example : tests check_ebc53005dcdc_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
