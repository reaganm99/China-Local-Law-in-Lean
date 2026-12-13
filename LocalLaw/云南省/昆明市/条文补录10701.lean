import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第十五条（节选）　学校按照《国家学生体质健康标准》，定期组织学生进行体质健康测试，测试结果应当真实、准确。
主语或事项与履行记录
-/
def check_72f7661f52a4_15 : Rule :=
  ⟨"学校按照《国家学生体质健康标准》，定期组织学生进行体质健康测试，测试结果", .subject, "应当真实、准确"⟩
theorem rule_72f7661f52a4_15 (e : Evidence) :
    review check_72f7661f52a4_15 e = .supports ↔ e.scope check_72f7661f52a4_15.lead = .yes ∧
      e.subject check_72f7661f52a4_15.lead = .yes ∧ frameMatches check_72f7661f52a4_15 e = .yes ∧ e.excepted = .no ∧
      found check_72f7661f52a4_15 e true = true ∧ found check_72f7661f52a4_15 e false = false :=
  support_iff check_72f7661f52a4_15 e
example : tests check_72f7661f52a4_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第十一条（节选）　列入大会议程的代表议案在交付大会表决前，议案提出人要求撤回的，经主席团同意，应当填写《撤回代表议案登记表》，大会对该议案的审议即行终止。
前件与履行记录
-/
def check_d6e0292b4402_11 : Rule :=
  ⟨"列入大会议程的代表议案在交付大会表决前，议案提出人要求撤回的，经主席团同意，", .condition, "应当填写《撤回代表议案登记表》，大会对该议案的审议即行终止"⟩
theorem rule_d6e0292b4402_11 (e : Evidence) :
    review check_d6e0292b4402_11 e = .supports ↔ e.scope check_d6e0292b4402_11.lead = .yes ∧
      e.subject check_d6e0292b4402_11.lead = .yes ∧ frameMatches check_d6e0292b4402_11 e = .yes ∧ e.excepted = .no ∧
      found check_d6e0292b4402_11 e true = true ∧ found check_d6e0292b4402_11 e false = false :=
  support_iff check_d6e0292b4402_11 e
example : tests check_d6e0292b4402_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第四条（节选）　市人民代表大会审议、审查和决定问题，应当充分发扬民主，严格依法办事，按照民主集中制的原则行使职权。
主语或事项与履行记录
-/
def check_2a43a59234a9_4 : Rule :=
  ⟨"市人民代表大会审议、审查和决定问题，", .subject, "应当充分发扬民主，严格依法办事，按照民主集中制的原则行使职权"⟩
theorem rule_2a43a59234a9_4 (e : Evidence) :
    review check_2a43a59234a9_4 e = .supports ↔ e.scope check_2a43a59234a9_4.lead = .yes ∧
      e.subject check_2a43a59234a9_4.lead = .yes ∧ frameMatches check_2a43a59234a9_4 e = .yes ∧ e.excepted = .no ∧
      found check_2a43a59234a9_4 e true = true ∧ found check_2a43a59234a9_4 e false = false :=
  support_iff check_2a43a59234a9_4 e
example : tests check_2a43a59234a9_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第七十二条（节选）　代表在市人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_2a43a59234a9_72 : Rule :=
  ⟨"代表在市人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_2a43a59234a9_72 (e : Evidence) :
    review check_2a43a59234a9_72 e = .supports ↔ e.scope check_2a43a59234a9_72.lead = .yes ∧
      e.subject check_2a43a59234a9_72.lead = .yes ∧ frameMatches check_2a43a59234a9_72 e = .yes ∧ e.excepted = .no ∧
      found check_2a43a59234a9_72 e true = true ∧ found check_2a43a59234a9_72 e false = false :=
  support_iff check_2a43a59234a9_72 e
example : tests check_2a43a59234a9_72 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当对历史建筑的维护和修缮给予补助，具体办法由市人民政府制定。
主语或事项与履行记录
-/
def check_1fb030bb8a9d_34 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当对历史建筑的维护和修缮给予补助，具体办法由市人民政府制定"⟩
theorem rule_1fb030bb8a9d_34 (e : Evidence) :
    review check_1fb030bb8a9d_34 e = .supports ↔ e.scope check_1fb030bb8a9d_34.lead = .yes ∧
      e.subject check_1fb030bb8a9d_34.lead = .yes ∧ frameMatches check_1fb030bb8a9d_34 e = .yes ∧ e.excepted = .no ∧
      found check_1fb030bb8a9d_34 e true = true ∧ found check_1fb030bb8a9d_34 e false = false :=
  support_iff check_1fb030bb8a9d_34 e
example : tests check_1fb030bb8a9d_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第十三条（节选）　市、县（市、区）人民政府水行政主管部门应当会同自然资源、发展改革等主管部门，根据本行政区域内地下水条件、气候状况和水资源储备需要，制定动用地下水储备预案并报本级人民政府批准。
主语或事项与履行记录
-/
def check_f8648c4fb3c6_13 : Rule :=
  ⟨"市、县（市、区）人民政府水行政主管部门", .subject, "应当会同自然资源、发展改革等主管部门，根据本行政区域内地下水条件、气候状况和水资源储备需要，制定动用地下水储备预案并报本级人民政府批准"⟩
theorem rule_f8648c4fb3c6_13 (e : Evidence) :
    review check_f8648c4fb3c6_13 e = .supports ↔ e.scope check_f8648c4fb3c6_13.lead = .yes ∧
      e.subject check_f8648c4fb3c6_13.lead = .yes ∧ frameMatches check_f8648c4fb3c6_13 e = .yes ∧ e.excepted = .no ∧
      found check_f8648c4fb3c6_13 e true = true ∧ found check_f8648c4fb3c6_13 e false = false :=
  support_iff check_f8648c4fb3c6_13 e
example : tests check_f8648c4fb3c6_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第三十条（节选）　在城市、镇规划区内国有建设用地使用权出让前，出让方应当持拟出让地块、地下空间的现状地形图、实地勘测界线图和地下管线资料等，向城乡规划主管部门征询规划条件。
主语或事项与履行记录
-/
def check_56aa018d56cd_30 : Rule :=
  ⟨"在城市、镇规划区内国有建设用地使用权出让前，出让方", .subject, "应当持拟出让地块、地下空间的现状地形图、实地勘测界线图和地下管线资料等，向城乡规划主管部门征询规划条件"⟩
theorem rule_56aa018d56cd_30 (e : Evidence) :
    review check_56aa018d56cd_30 e = .supports ↔ e.scope check_56aa018d56cd_30.lead = .yes ∧
      e.subject check_56aa018d56cd_30.lead = .yes ∧ frameMatches check_56aa018d56cd_30 e = .yes ∧ e.excepted = .no ∧
      found check_56aa018d56cd_30 e true = true ∧ found check_56aa018d56cd_30 e false = false :=
  support_iff check_56aa018d56cd_30 e
example : tests check_56aa018d56cd_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第七条（节选）　城市公共供水工程是城市基础设施的重要组成部分，应当与国土空间总体规划、建设同步实施。
主语或事项与履行记录
-/
def check_bc9b53592022_7 : Rule :=
  ⟨"城市公共供水工程是城市基础设施的重要组成部分，", .subject, "应当与国土空间总体规划、建设同步实施"⟩
theorem rule_bc9b53592022_7 (e : Evidence) :
    review check_bc9b53592022_7 e = .supports ↔ e.scope check_bc9b53592022_7.lead = .yes ∧
      e.subject check_bc9b53592022_7.lead = .yes ∧ frameMatches check_bc9b53592022_7 e = .yes ∧ e.excepted = .no ∧
      found check_bc9b53592022_7 e true = true ∧ found check_bc9b53592022_7 e false = false :=
  support_iff check_bc9b53592022_7 e
example : tests check_bc9b53592022_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第二十三条（节选）　用水应当计量，按照不同的用水类别交纳水费。
主语或事项与履行记录
-/
def check_bc9b53592022_23 : Rule :=
  ⟨"用水", .subject, "应当计量，按照不同的用水类别交纳水费"⟩
theorem rule_bc9b53592022_23 (e : Evidence) :
    review check_bc9b53592022_23 e = .supports ↔ e.scope check_bc9b53592022_23.lead = .yes ∧
      e.subject check_bc9b53592022_23.lead = .yes ∧ frameMatches check_bc9b53592022_23 e = .yes ∧ e.excepted = .no ∧
      found check_bc9b53592022_23 e true = true ∧ found check_bc9b53592022_23 e false = false :=
  support_iff check_bc9b53592022_23 e
example : tests check_bc9b53592022_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第四十五条（节选）　园林、绿化、景观、洗车、环卫及建设施工用水，应当首选使用再生水。
主语或事项与履行记录
-/
def check_07a174633bef_45 : Rule :=
  ⟨"园林、绿化、景观、洗车、环卫及建设施工用水，", .subject, "应当首选使用再生水"⟩
theorem rule_07a174633bef_45 (e : Evidence) :
    review check_07a174633bef_45 e = .supports ↔ e.scope check_07a174633bef_45.lead = .yes ∧
      e.subject check_07a174633bef_45.lead = .yes ∧ frameMatches check_07a174633bef_45 e = .yes ∧ e.excepted = .no ∧
      found check_07a174633bef_45 e true = true ∧ found check_07a174633bef_45 e false = false :=
  support_iff check_07a174633bef_45 e
example : tests check_07a174633bef_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第十九条（节选）　综合开发所获得的收益，应当用于城市轨道交通的建设和运营。
主语或事项与履行记录
-/
def check_9fe057337e06_19 : Rule :=
  ⟨"综合开发所获得的收益，", .subject, "应当用于城市轨道交通的建设和运营"⟩
theorem rule_9fe057337e06_19 (e : Evidence) :
    review check_9fe057337e06_19 e = .supports ↔ e.scope check_9fe057337e06_19.lead = .yes ∧
      e.subject check_9fe057337e06_19.lead = .yes ∧ frameMatches check_9fe057337e06_19 e = .yes ∧ e.excepted = .no ∧
      found check_9fe057337e06_19 e true = true ∧ found check_9fe057337e06_19 e false = false :=
  support_iff check_9fe057337e06_19 e
example : tests check_9fe057337e06_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第九条（节选）　客运出租汽车应当选用节能、环保车型，优先使用新能源汽车。
主语或事项与履行记录
-/
def check_b8e5cba23f30_9 : Rule :=
  ⟨"客运出租汽车", .subject, "应当选用节能、环保车型，优先使用新能源汽车"⟩
theorem rule_b8e5cba23f30_9 (e : Evidence) :
    review check_b8e5cba23f30_9 e = .supports ↔ e.scope check_b8e5cba23f30_9.lead = .yes ∧
      e.subject check_b8e5cba23f30_9.lead = .yes ∧ frameMatches check_b8e5cba23f30_9 e = .yes ∧ e.excepted = .no ∧
      found check_b8e5cba23f30_9 e true = true ∧ found check_b8e5cba23f30_9 e false = false :=
  support_iff check_b8e5cba23f30_9 e
example : tests check_b8e5cba23f30_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第六条（节选）　市、县（市、区）应当成立由文明办、民政、民委、工会、共青团、妇联、科协、残联、红十字会、老龄办等单位组成的志愿服务活动协调小组，负责本行政区域内志愿服务活动的规划和协调指导。
主语或事项与履行记录
-/
def check_1c29325dfb70_6 : Rule :=
  ⟨"市、县（市、区）", .subject, "应当成立由文明办、民政、民委、工会、共青团、妇联、科协、残联、红十字会、老龄办等单位组成的志愿服务活动协调小组，负责本行政区域内志愿服务活动的规划和协调指导"⟩
theorem rule_1c29325dfb70_6 (e : Evidence) :
    review check_1c29325dfb70_6 e = .supports ↔ e.scope check_1c29325dfb70_6.lead = .yes ∧
      e.subject check_1c29325dfb70_6.lead = .yes ∧ frameMatches check_1c29325dfb70_6 e = .yes ∧ e.excepted = .no ∧
      found check_1c29325dfb70_6 e true = true ∧ found check_1c29325dfb70_6 e false = false :=
  support_iff check_1c29325dfb70_6 e
example : tests check_1c29325dfb70_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第十三条（节选）　志愿者组织招募志愿者，应当公布与志愿服务项目有关的真实、准确的信息。
主语或事项与履行记录
-/
def check_1c29325dfb70_13 : Rule :=
  ⟨"志愿者组织招募志愿者，", .subject, "应当公布与志愿服务项目有关的真实、准确的信息"⟩
theorem rule_1c29325dfb70_13 (e : Evidence) :
    review check_1c29325dfb70_13 e = .supports ↔ e.scope check_1c29325dfb70_13.lead = .yes ∧
      e.subject check_1c29325dfb70_13.lead = .yes ∧ frameMatches check_1c29325dfb70_13 e = .yes ∧ e.excepted = .no ∧
      found check_1c29325dfb70_13 e true = true ∧ found check_1c29325dfb70_13 e false = false :=
  support_iff check_1c29325dfb70_13 e
example : tests check_1c29325dfb70_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第四条（节选）　户外广告应当真实、合法，符合社会主义精神文明建设的要求。
主语或事项与履行记录
-/
def check_9ba129a496f0_4 : Rule :=
  ⟨"户外广告", .subject, "应当真实、合法，符合社会主义精神文明建设的要求"⟩
theorem rule_9ba129a496f0_4 (e : Evidence) :
    review check_9ba129a496f0_4 e = .supports ↔ e.scope check_9ba129a496f0_4.lead = .yes ∧
      e.subject check_9ba129a496f0_4.lead = .yes ∧ frameMatches check_9ba129a496f0_4 e = .yes ∧ e.excepted = .no ∧
      found check_9ba129a496f0_4 e true = true ∧ found check_9ba129a496f0_4 e false = false :=
  support_iff check_9ba129a496f0_4 e
example : tests check_9ba129a496f0_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第七条（节选）　发布户外广告，应当向所在地县级以上工商行政管理部门申请登记，取得《户外广告登记证》。
主语或事项与履行记录
-/
def check_9ba129a496f0_7 : Rule :=
  ⟨"发布户外广告，", .subject, "应当向所在地县级以上工商行政管理部门申请登记，取得《户外广告登记证》"⟩
theorem rule_9ba129a496f0_7 (e : Evidence) :
    review check_9ba129a496f0_7 e = .supports ↔ e.scope check_9ba129a496f0_7.lead = .yes ∧
      e.subject check_9ba129a496f0_7.lead = .yes ∧ frameMatches check_9ba129a496f0_7 e = .yes ∧ e.excepted = .no ∧
      found check_9ba129a496f0_7 e true = true ∧ found check_9ba129a496f0_7 e false = false :=
  support_iff check_9ba129a496f0_7 e
example : tests check_9ba129a496f0_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第二十五条（节选）　纳入旅游发展规划或者旅游线路的不可移动文物，应当按照不可移动文物的保护规划进行利用。
主语或事项与履行记录
-/
def check_1205c19a06f3_25 : Rule :=
  ⟨"纳入旅游发展规划或者旅游线路的不可移动文物，", .subject, "应当按照不可移动文物的保护规划进行利用"⟩
theorem rule_1205c19a06f3_25 (e : Evidence) :
    review check_1205c19a06f3_25 e = .supports ↔ e.scope check_1205c19a06f3_25.lead = .yes ∧
      e.subject check_1205c19a06f3_25.lead = .yes ∧ frameMatches check_1205c19a06f3_25 e = .yes ∧ e.excepted = .no ∧
      found check_1205c19a06f3_25 e true = true ∧ found check_1205c19a06f3_25 e false = false :=
  support_iff check_1205c19a06f3_25 e
example : tests check_1205c19a06f3_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第三十七条（节选）　古老、珍贵或利用频繁的档案，档案馆应当用缩微品或者其他形式的复制件代替原件。
主语或事项与履行记录
-/
def check_89fe06818301_37 : Rule :=
  ⟨"古老、珍贵或利用频繁的档案，档案馆", .subject, "应当用缩微品或者其他形式的复制件代替原件"⟩
theorem rule_89fe06818301_37 (e : Evidence) :
    review check_89fe06818301_37 e = .supports ↔ e.scope check_89fe06818301_37.lead = .yes ∧
      e.subject check_89fe06818301_37.lead = .yes ∧ frameMatches check_89fe06818301_37 e = .yes ∧ e.excepted = .no ∧
      found check_89fe06818301_37 e true = true ∧ found check_89fe06818301_37 e false = false :=
  support_iff check_89fe06818301_37 e
example : tests check_89fe06818301_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第九条（节选）　建有农村公益性公墓的地区，遗体应当安葬在公墓内。
主语或事项与履行记录
-/
def check_966939bbf22f_9 : Rule :=
  ⟨"建有农村公益性公墓的地区，遗体", .subject, "应当安葬在公墓内"⟩
theorem rule_966939bbf22f_9 (e : Evidence) :
    review check_966939bbf22f_9 e = .supports ↔ e.scope check_966939bbf22f_9.lead = .yes ∧
      e.subject check_966939bbf22f_9.lead = .yes ∧ frameMatches check_966939bbf22f_9 e = .yes ∧ e.excepted = .no ∧
      found check_966939bbf22f_9 e true = true ∧ found check_966939bbf22f_9 e false = false :=
  support_iff check_966939bbf22f_9 e
example : tests check_966939bbf22f_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第八条（节选）　各民族都应当相互尊重饮食习惯，增进民族团结，促进社会和谐。
主语或事项与履行记录
-/
def check_9134a8b2eaa8_8 : Rule :=
  ⟨"各民族都", .subject, "应当相互尊重饮食习惯，增进民族团结，促进社会和谐"⟩
theorem rule_9134a8b2eaa8_8 (e : Evidence) :
    review check_9134a8b2eaa8_8 e = .supports ↔ e.scope check_9134a8b2eaa8_8.lead = .yes ∧
      e.subject check_9134a8b2eaa8_8.lead = .yes ∧ frameMatches check_9134a8b2eaa8_8 e = .yes ∧ e.excepted = .no ∧
      found check_9134a8b2eaa8_8 e true = true ∧ found check_9134a8b2eaa8_8 e false = false :=
  support_iff check_9134a8b2eaa8_8 e
example : tests check_9134a8b2eaa8_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第四十二条（节选）　乡（镇）人民政府、街道办事处和民政等部门应当依托城乡社区服务机构以及其他社会专业机构，为失能老年人家庭提供临时照顾、护理技能培训、辅助器具租赁等服务。
主语或事项与履行记录
-/
def check_5e3c948f57b0_42 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和民政等部门", .subject, "应当依托城乡社区服务机构以及其他社会专业机构，为失能老年人家庭提供临时照顾、护理技能培训、辅助器具租赁等服务"⟩
theorem rule_5e3c948f57b0_42 (e : Evidence) :
    review check_5e3c948f57b0_42 e = .supports ↔ e.scope check_5e3c948f57b0_42.lead = .yes ∧
      e.subject check_5e3c948f57b0_42.lead = .yes ∧ frameMatches check_5e3c948f57b0_42 e = .yes ∧ e.excepted = .no ∧
      found check_5e3c948f57b0_42 e true = true ∧ found check_5e3c948f57b0_42 e false = false :=
  support_iff check_5e3c948f57b0_42 e
example : tests check_5e3c948f57b0_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第八条（节选）　管委会应当在行政管理体制、人事管理制度、投资融资机制、高新技术产业国际化发展等方面推进改革创新。
主语或事项与履行记录
-/
def check_6603e1f86389_8 : Rule :=
  ⟨"管委会", .subject, "应当在行政管理体制、人事管理制度、投资融资机制、高新技术产业国际化发展等方面推进改革创新"⟩
theorem rule_6603e1f86389_8 (e : Evidence) :
    review check_6603e1f86389_8 e = .supports ↔ e.scope check_6603e1f86389_8.lead = .yes ∧
      e.subject check_6603e1f86389_8.lead = .yes ∧ frameMatches check_6603e1f86389_8 e = .yes ∧ e.excepted = .no ∧
      found check_6603e1f86389_8 e true = true ∧ found check_6603e1f86389_8 e false = false :=
  support_iff check_6603e1f86389_8 e
example : tests check_6603e1f86389_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
