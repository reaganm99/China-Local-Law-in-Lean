import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第十条（节选）　市级历史文化名镇、名村和传统村落作为储备项目库，应当优先申报国家、省级历史文化名镇、名村和传统村落。
履行方式限定核对
-/
def check_35a9ae37604f_10 : Rule :=
  ⟨"市级历史文化名镇、名村和传统村落作为储备项目库，应当", "申报国家、省级历史文化名镇、名村和传统村落", .priority, none⟩
theorem rule_35a9ae37604f_10 (e : Evidence) :
    review check_35a9ae37604f_10 e = .met ↔ fulfilled check_35a9ae37604f_10 e :=
  met_iff check_35a9ae37604f_10 e
example : tests check_35a9ae37604f_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第六十条（节选）　负有清掏粪便责任的单位应当及时清掏，
履行时间限定核对
-/
def check_2b7615f24642_60 : Rule :=
  ⟨"负有清掏粪便责任的单位应当", "清掏", .timely, none⟩
theorem rule_2b7615f24642_60 (e : Evidence) :
    review check_2b7615f24642_60 e = .met ↔ fulfilled check_2b7615f24642_60 e :=
  met_iff check_2b7615f24642_60 e
example : tests check_2b7615f24642_60 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第十二条（节选）　水网区域内新建、改建或扩建的工矿企业应当优先利用水网水源或再生水,国家和省有规定的从其规定。
履行方式限定核对
-/
def check_f6018a5a9fe2_12 : Rule :=
  ⟨"水网区域内新建、改建或扩建的工矿企业应当", "利用水网水源或再生水,国家和省有规定的从其规定", .priority, none⟩
theorem rule_f6018a5a9fe2_12 (e : Evidence) :
    review check_f6018a5a9fe2_12 e = .met ↔ fulfilled check_f6018a5a9fe2_12 e :=
  met_iff check_f6018a5a9fe2_12 e
example : tests check_f6018a5a9fe2_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第十三条（节选）　企业与职业院校建立校企合作关系的，职业院校应当优先安排合作企业的职工进校接受职业技能培训或者继续教育，
履行方式限定核对
-/
def check_68c7473b2872_13 : Rule :=
  ⟨"企业与职业院校建立校企合作关系的，职业院校应当", "安排合作企业的职工进校接受职业技能培训或者继续教育", .priority, none⟩
theorem rule_68c7473b2872_13 (e : Evidence) :
    review check_68c7473b2872_13 e = .met ↔ fulfilled check_68c7473b2872_13 e :=
  met_iff check_68c7473b2872_13 e
example : tests check_68c7473b2872_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第十条（节选）　见义勇为受益人应当主动向行为发生地的县级承担平安建设职能的领导机构举荐确认见义勇为人员。
履行方式限定核对
-/
def check_4c1e339b97ca_10 : Rule :=
  ⟨"见义勇为受益人应当", "向行为发生地的县级承担平安建设职能的领导机构举荐确认见义勇为人员", .proactive, none⟩
theorem rule_4c1e339b97ca_10 (e : Evidence) :
    review check_4c1e339b97ca_10 e = .met ↔ fulfilled check_4c1e339b97ca_10 e :=
  met_iff check_4c1e339b97ca_10 e
example : tests check_4c1e339b97ca_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
