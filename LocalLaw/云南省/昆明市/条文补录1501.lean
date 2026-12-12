import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第七条（节选）　鼓励公共体育场馆和运动设施向学校免费开放、向学生优惠开放。
鼓励事项
-/
def check_72f7661f52a4_7 : Rule := ⟨.encourage, "", none, "公共体育场馆和运动设施向学校免费开放、向学生优惠开放"⟩
theorem rule_72f7661f52a4_7 (e : Evidence) (c : Claim) :
    review check_72f7661f52a4_7 e c = .matchesText ↔ applies check_72f7661f52a4_7 e c :=
  matches_iff check_72f7661f52a4_7 e c
example : tests check_72f7661f52a4_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第七条（节选）　鼓励和支持公共汽车客运经营者推广应用新技术、新能源运营车辆。
鼓励与支持事项
-/
def check_d63762267307_7 : Rule := ⟨.both, "", none, "公共汽车客运经营者推广应用新技术、新能源运营车辆"⟩
theorem rule_d63762267307_7 (e : Evidence) (c : Claim) :
    review check_d63762267307_7 e c = .matchesText ↔ applies check_d63762267307_7 e c :=
  matches_iff check_d63762267307_7 e c
example : tests check_d63762267307_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第十六条（节选）　鼓励和支持在社区（村）设立居家养老服务中心（站）、老年人日间照料中心等养老服务组织。
鼓励与支持事项
-/
def check_314241a8136c_16 : Rule := ⟨.both, "", none, "在社区（村）设立居家养老服务中心（站）、老年人日间照料中心等养老服务组织"⟩
theorem rule_314241a8136c_16 (e : Evidence) (c : Claim) :
    review check_314241a8136c_16 e c = .matchesText ↔ applies check_314241a8136c_16 e c :=
  matches_iff check_314241a8136c_16 e c
example : tests check_314241a8136c_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第十七条（节选）　鼓励养老服务机构、居家和社区（村）养老服务组织在有需求的失能老年人家中设置家庭养老床位。
鼓励事项
-/
def check_314241a8136c_17 : Rule := ⟨.encourage, "", none, "养老服务机构、居家和社区（村）养老服务组织在有需求的失能老年人家中设置家庭养老床位"⟩
theorem rule_314241a8136c_17 (e : Evidence) (c : Claim) :
    review check_314241a8136c_17 e c = .matchesText ↔ applies check_314241a8136c_17 e c :=
  matches_iff check_314241a8136c_17 e c
example : tests check_314241a8136c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第四十三条（节选）　鼓励社会力量投资、建设和改造养老服务设施。
鼓励事项
-/
def check_314241a8136c_43 : Rule := ⟨.encourage, "", none, "社会力量投资、建设和改造养老服务设施"⟩
theorem rule_314241a8136c_43 (e : Evidence) (c : Claim) :
    review check_314241a8136c_43 e c = .matchesText ↔ applies check_314241a8136c_43 e c :=
  matches_iff check_314241a8136c_43 e c
example : tests check_314241a8136c_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第九条（节选）　鼓励企业、事业单位、社会团体和个人以捐赠、捐助、投资、提供保护线索和服务等形式参与历史文化名城的保护、传承、利用工作。
鼓励事项
-/
def check_1fb030bb8a9d_9 : Rule := ⟨.encourage, "", none, "企业、事业单位、社会团体和个人以捐赠、捐助、投资、提供保护线索和服务等形式参与历史文化名城的保护、传承、利用工作"⟩
theorem rule_1fb030bb8a9d_9 (e : Evidence) (c : Claim) :
    review check_1fb030bb8a9d_9 e c = .matchesText ↔ applies check_1fb030bb8a9d_9 e c :=
  matches_iff check_1fb030bb8a9d_9 e c
example : tests check_1fb030bb8a9d_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第四条（节选）　鼓励多渠道筹集资金对供水设施设备进行建设、改造。
鼓励事项
-/
def check_bc9b53592022_4 : Rule := ⟨.encourage, "", none, "多渠道筹集资金对供水设施设备进行建设、改造"⟩
theorem rule_bc9b53592022_4 (e : Evidence) (c : Claim) :
    review check_bc9b53592022_4 e c = .matchesText ↔ applies check_bc9b53592022_4 e c :=
  matches_iff check_bc9b53592022_4 e c
example : tests check_bc9b53592022_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第四十条（节选）　鼓励单位和个人以独资、合资、合作等方式建设再生水利用设施和从事再生水经营活动。
鼓励事项
-/
def check_07a174633bef_40 : Rule := ⟨.encourage, "", none, "单位和个人以独资、合资、合作等方式建设再生水利用设施和从事再生水经营活动"⟩
theorem rule_07a174633bef_40 (e : Evidence) (c : Claim) :
    review check_07a174633bef_40 e c = .matchesText ↔ applies check_07a174633bef_40 e c :=
  matches_iff check_07a174633bef_40 e c
example : tests check_07a174633bef_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第九条（节选）　鼓励单位和个人开展扶贫、济困、扶老、救孤、恤病、助学、助残等慈善公益活动。
鼓励事项
-/
def check_7299504fe63b_9 : Rule := ⟨.encourage, "", none, "单位和个人开展扶贫、济困、扶老、救孤、恤病、助学、助残等慈善公益活动"⟩
theorem rule_7299504fe63b_9 (e : Evidence) (c : Claim) :
    review check_7299504fe63b_9 e c = .matchesText ↔ applies check_7299504fe63b_9 e c :=
  matches_iff check_7299504fe63b_9 e c
example : tests check_7299504fe63b_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第十二条（节选）　鼓励和支持公民参加志愿服务活动。
鼓励与支持事项
-/
def check_7299504fe63b_12 : Rule := ⟨.both, "", none, "公民参加志愿服务活动"⟩
theorem rule_7299504fe63b_12 (e : Evidence) (c : Claim) :
    review check_7299504fe63b_12 e c = .matchesText ↔ applies check_7299504fe63b_12 e c :=
  matches_iff check_7299504fe63b_12 e c
example : tests check_7299504fe63b_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第十三条（节选）　鼓励和支持有条件的国家机关、基层自治组织、企业事业单位和社会团体向社会开放停车场、食堂、厕所、文化体育和科教等内部设施。
鼓励与支持事项
-/
def check_7299504fe63b_13 : Rule := ⟨.both, "", some "有条件的", "国家机关、基层自治组织、企业事业单位和社会团体向社会开放停车场、食堂、厕所、文化体育和科教等内部设施"⟩
theorem rule_7299504fe63b_13 (e : Evidence) (c : Claim) :
    review check_7299504fe63b_13 e c = .matchesText ↔ applies check_7299504fe63b_13 e c :=
  matches_iff check_7299504fe63b_13 e c
example : tests check_7299504fe63b_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第十五条（节选）　鼓励企业对本单位职工文明行为进行表彰、奖励。
鼓励事项
-/
def check_7299504fe63b_15 : Rule := ⟨.encourage, "", none, "企业对本单位职工文明行为进行表彰、奖励"⟩
theorem rule_7299504fe63b_15 (e : Evidence) (c : Claim) :
    review check_7299504fe63b_15 e c = .matchesText ↔ applies check_7299504fe63b_15 e c :=
  matches_iff check_7299504fe63b_15 e c
example : tests check_7299504fe63b_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第三十一条（节选）　鼓励和支持企业、社会团体和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传。
鼓励与支持事项
-/
def check_7299504fe63b_31 : Rule := ⟨.both, "", none, "企业、社会团体和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传"⟩
theorem rule_7299504fe63b_31 (e : Evidence) (c : Claim) :
    review check_7299504fe63b_31 e c = .matchesText ↔ applies check_7299504fe63b_31 e c :=
  matches_iff check_7299504fe63b_31 e c
example : tests check_7299504fe63b_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第十九条（节选）　鼓励和支持国有不可移动文物的使用人迁出文物保护单位。
鼓励与支持事项
-/
def check_1205c19a06f3_19 : Rule := ⟨.both, "", none, "国有不可移动文物的使用人迁出文物保护单位"⟩
theorem rule_1205c19a06f3_19 (e : Evidence) (c : Claim) :
    review check_1205c19a06f3_19 e c = .matchesText ↔ applies check_1205c19a06f3_19 e c :=
  matches_iff check_1205c19a06f3_19 e c
example : tests check_1205c19a06f3_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第二十八条（节选）　鼓励公民、法人和其他组织设立与本市历史文化相关的、具有地方特色的博物馆。
鼓励事项
-/
def check_1205c19a06f3_28 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织设立与本市历史文化相关的、具有地方特色的博物馆"⟩
theorem rule_1205c19a06f3_28 (e : Evidence) (c : Claim) :
    review check_1205c19a06f3_28 e c = .matchesText ↔ applies check_1205c19a06f3_28 e c :=
  matches_iff check_1205c19a06f3_28 e c
example : tests check_1205c19a06f3_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第十七条（节选）　鼓励单位和个人向各级国家综合档案馆捐赠、出卖不属于国家所有的、对国家和社会具有保存价值的档案。
鼓励事项
-/
def check_89fe06818301_17 : Rule := ⟨.encourage, "", none, "单位和个人向各级国家综合档案馆捐赠、出卖不属于国家所有的、对国家和社会具有保存价值的档案"⟩
theorem rule_89fe06818301_17 (e : Evidence) (c : Claim) :
    review check_89fe06818301_17 e c = .matchesText ↔ applies check_89fe06818301_17 e c :=
  matches_iff check_89fe06818301_17 e c
example : tests check_89fe06818301_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第七条（节选）　鼓励社会各界为残疾人事业捐献资金或者实物、免费为残疾人传授技术技能；
鼓励事项
-/
def check_dce70bc5af7f_7 : Rule := ⟨.encourage, "", none, "社会各界为残疾人事业捐献资金或者实物、免费为残疾人传授技术技能"⟩
theorem rule_dce70bc5af7f_7 (e : Evidence) (c : Claim) :
    review check_dce70bc5af7f_7 e c = .matchesText ↔ applies check_dce70bc5af7f_7 e c :=
  matches_iff check_dce70bc5af7f_7 e c
example : tests check_dce70bc5af7f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第十四条（节选）　鼓励民办就业服务机构免费为残疾人提供职业培训和岗位推荐。
鼓励事项
-/
def check_dce70bc5af7f_14 : Rule := ⟨.encourage, "", none, "民办就业服务机构免费为残疾人提供职业培训和岗位推荐"⟩
theorem rule_dce70bc5af7f_14 (e : Evidence) (c : Claim) :
    review check_dce70bc5af7f_14 e c = .matchesText ↔ applies check_dce70bc5af7f_14 e c :=
  matches_iff check_dce70bc5af7f_14 e c
example : tests check_dce70bc5af7f_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第二十一条（节选）　鼓励通信、广播电视服务单位对听力、言语和视力残疾人给予信息费优惠或者减免。
鼓励事项
-/
def check_dce70bc5af7f_21 : Rule := ⟨.encourage, "", none, "通信、广播电视服务单位对听力、言语和视力残疾人给予信息费优惠或者减免"⟩
theorem rule_dce70bc5af7f_21 (e : Evidence) (c : Claim) :
    review check_dce70bc5af7f_21 e c = .matchesText ↔ applies check_dce70bc5af7f_21 e c :=
  matches_iff check_dce70bc5af7f_21 e c
example : tests check_dce70bc5af7f_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第十三条（节选）　鼓励公民捐献遗体供科研、教学使用。
鼓励事项
-/
def check_966939bbf22f_13 : Rule := ⟨.encourage, "", none, "公民捐献遗体供科研、教学使用"⟩
theorem rule_966939bbf22f_13 (e : Evidence) (c : Claim) :
    review check_966939bbf22f_13 e c = .matchesText ↔ applies check_966939bbf22f_13 e c :=
  matches_iff check_966939bbf22f_13 e c
example : tests check_966939bbf22f_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第十六条（节选）　鼓励和支持民营企业通过上市、发债、资产证券化等方式直接融资。
鼓励与支持事项
-/
def check_f4e1f81339bd_16 : Rule := ⟨.both, "", none, "民营企业通过上市、发债、资产证券化等方式直接融资"⟩
theorem rule_f4e1f81339bd_16 (e : Evidence) (c : Claim) :
    review check_f4e1f81339bd_16 e c = .matchesText ↔ applies check_f4e1f81339bd_16 e c :=
  matches_iff check_f4e1f81339bd_16 e c
example : tests check_f4e1f81339bd_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第十九条（节选）　鼓励行业协会、商会和调解组织、仲裁机构、中介服务机构等建立知识产权快速协同保护机制、维权援助机制和知识产权纠纷多元化解决机制。
鼓励事项
-/
def check_f4e1f81339bd_19 : Rule := ⟨.encourage, "", none, "行业协会、商会和调解组织、仲裁机构、中介服务机构等建立知识产权快速协同保护机制、维权援助机制和知识产权纠纷多元化解决机制"⟩
theorem rule_f4e1f81339bd_19 (e : Evidence) (c : Claim) :
    review check_f4e1f81339bd_19 e c = .matchesText ↔ applies check_f4e1f81339bd_19 e c :=
  matches_iff check_f4e1f81339bd_19 e c
example : tests check_f4e1f81339bd_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二十二条（节选）　支持民营经济组织培育守法、诚信、廉洁的经营文化。
支持事项
-/
def check_f4e1f81339bd_22 : Rule := ⟨.support, "", none, "民营经济组织培育守法、诚信、廉洁的经营文化"⟩
theorem rule_f4e1f81339bd_22 (e : Evidence) (c : Claim) :
    review check_f4e1f81339bd_22 e c = .matchesText ↔ applies check_f4e1f81339bd_22 e c :=
  matches_iff check_f4e1f81339bd_22 e c
example : tests check_f4e1f81339bd_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二十三条（节选）　鼓励各类服务机构为民营经济组织发展提供服务。
鼓励事项
-/
def check_f4e1f81339bd_23 : Rule := ⟨.encourage, "", none, "各类服务机构为民营经济组织发展提供服务"⟩
theorem rule_f4e1f81339bd_23 (e : Evidence) (c : Claim) :
    review check_f4e1f81339bd_23 e c = .matchesText ↔ applies check_f4e1f81339bd_23 e c :=
  matches_iff check_f4e1f81339bd_23 e c
example : tests check_f4e1f81339bd_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第五条（节选）　鼓励和支持志愿服务组织和志愿者参与爱国卫生活动。
鼓励与支持事项
-/
def check_52a38d29d67c_5 : Rule := ⟨.both, "", none, "志愿服务组织和志愿者参与爱国卫生活动"⟩
theorem rule_52a38d29d67c_5 (e : Evidence) (c : Claim) :
    review check_52a38d29d67c_5 e c = .matchesText ↔ applies check_52a38d29d67c_5 e c :=
  matches_iff check_52a38d29d67c_5 e c
example : tests check_52a38d29d67c_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第十四条（节选）　鼓励单位和个人申请国外专利、商标国际注册。
鼓励事项
-/
def check_6932ab7639aa_14 : Rule := ⟨.encourage, "", none, "单位和个人申请国外专利、商标国际注册"⟩
theorem rule_6932ab7639aa_14 (e : Evidence) (c : Claim) :
    review check_6932ab7639aa_14 e c = .matchesText ↔ applies check_6932ab7639aa_14 e c :=
  matches_iff check_6932ab7639aa_14 e c
example : tests check_6932ab7639aa_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第十七条（节选）　鼓励和支持金融机构开展知识产权质押贷款业务；
鼓励与支持事项
-/
def check_6932ab7639aa_17 : Rule := ⟨.both, "", none, "金融机构开展知识产权质押贷款业务"⟩
theorem rule_6932ab7639aa_17 (e : Evidence) (c : Claim) :
    review check_6932ab7639aa_17 e c = .matchesText ↔ applies check_6932ab7639aa_17 e c :=
  matches_iff check_6932ab7639aa_17 e c
example : tests check_6932ab7639aa_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第二十一条（节选）　鼓励有条件的单位和个人采取知识产权交叉许可等方式开展国际国内知识产权合作。
鼓励事项
-/
def check_6932ab7639aa_21 : Rule := ⟨.encourage, "", some "有条件的", "单位和个人采取知识产权交叉许可等方式开展国际国内知识产权合作"⟩
theorem rule_6932ab7639aa_21 (e : Evidence) (c : Claim) :
    review check_6932ab7639aa_21 e c = .matchesText ↔ applies check_6932ab7639aa_21 e c :=
  matches_iff check_6932ab7639aa_21 e c
example : tests check_6932ab7639aa_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第二十二条（节选）　鼓励社会力量依法参与石寨山国家考古遗址公园建设运行、文旅产品开发等工作。
鼓励事项
-/
def check_f78206499c73_22 : Rule := ⟨.encourage, "", none, "社会力量依法参与石寨山国家考古遗址公园建设运行、文旅产品开发等工作"⟩
theorem rule_f78206499c73_22 (e : Evidence) (c : Claim) :
    review check_f78206499c73_22 e c = .matchesText ↔ applies check_f78206499c73_22 e c :=
  matches_iff check_f78206499c73_22 e c
example : tests check_f78206499c73_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第十九条（节选）　鼓励参保人员到基层医疗卫生服务机构就诊。
鼓励事项
-/
def check_b32455d340b4_19 : Rule := ⟨.encourage, "", none, "参保人员到基层医疗卫生服务机构就诊"⟩
theorem rule_b32455d340b4_19 (e : Evidence) (c : Claim) :
    review check_b32455d340b4_19 e c = .matchesText ↔ applies check_b32455d340b4_19 e c :=
  matches_iff check_b32455d340b4_19 e c
example : tests check_b32455d340b4_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第二十八条（节选）　支持企业和职业院校联合建设职业教育基地、产学研实训基地和高技能人才培训基地。
支持事项
-/
def check_9a320f1e1525_28 : Rule := ⟨.support, "", none, "企业和职业院校联合建设职业教育基地、产学研实训基地和高技能人才培训基地"⟩
theorem rule_9a320f1e1525_28 (e : Evidence) (c : Claim) :
    review check_9a320f1e1525_28 e c = .matchesText ↔ applies check_9a320f1e1525_28 e c :=
  matches_iff check_9a320f1e1525_28 e c
example : tests check_9a320f1e1525_28 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第三十条（节选）　鼓励有创新实践经验的企业家和企业科学技术人员到高等学校、科学技术研究开发机构兼职从事教学和科研工作。
鼓励事项
-/
def check_9a320f1e1525_30 : Rule := ⟨.encourage, "", none, "有创新实践经验的企业家和企业科学技术人员到高等学校、科学技术研究开发机构兼职从事教学和科研工作"⟩
theorem rule_9a320f1e1525_30 (e : Evidence) (c : Claim) :
    review check_9a320f1e1525_30 e c = .matchesText ↔ applies check_9a320f1e1525_30 e c :=
  matches_iff check_9a320f1e1525_30 e c
example : tests check_9a320f1e1525_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第三十二条（节选）　鼓励科学技术研究开发机构、高等学校、企业等创新主体建立科研人员收入与岗位职责、工作业绩、实际贡献紧密相关的薪酬激励机制。
鼓励事项
-/
def check_9a320f1e1525_32 : Rule := ⟨.encourage, "", none, "科学技术研究开发机构、高等学校、企业等创新主体建立科研人员收入与岗位职责、工作业绩、实际贡献紧密相关的薪酬激励机制"⟩
theorem rule_9a320f1e1525_32 (e : Evidence) (c : Claim) :
    review check_9a320f1e1525_32 e c = .matchesText ↔ applies check_9a320f1e1525_32 e c :=
  matches_iff check_9a320f1e1525_32 e c
example : tests check_9a320f1e1525_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第三十八条（节选）　鼓励科技型企业利用研发投入、科技人才、科研平台等创新要素向资本市场融资。
鼓励事项
-/
def check_9a320f1e1525_38 : Rule := ⟨.encourage, "", none, "科技型企业利用研发投入、科技人才、科研平台等创新要素向资本市场融资"⟩
theorem rule_9a320f1e1525_38 (e : Evidence) (c : Claim) :
    review check_9a320f1e1525_38 e c = .matchesText ↔ applies check_9a320f1e1525_38 e c :=
  matches_iff check_9a320f1e1525_38 e c
example : tests check_9a320f1e1525_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第六条（节选）　鼓励城乡集体经济组织安排一定比例的集体经济收入用于老龄事业。
鼓励事项
-/
def check_5e3c948f57b0_6 : Rule := ⟨.encourage, "", none, "城乡集体经济组织安排一定比例的集体经济收入用于老龄事业"⟩
theorem rule_5e3c948f57b0_6 (e : Evidence) (c : Claim) :
    review check_5e3c948f57b0_6 e c = .matchesText ↔ applies check_5e3c948f57b0_6 e c :=
  matches_iff check_5e3c948f57b0_6 e c
example : tests check_5e3c948f57b0_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第二十五条（节选）　鼓励用人单位依照规定为职工办理补充商业养老和补充商业医疗保险。
鼓励事项
-/
def check_5e3c948f57b0_25 : Rule := ⟨.encourage, "", none, "用人单位依照规定为职工办理补充商业养老和补充商业医疗保险"⟩
theorem rule_5e3c948f57b0_25 (e : Evidence) (c : Claim) :
    review check_5e3c948f57b0_25 e c = .matchesText ↔ applies check_5e3c948f57b0_25 e c :=
  matches_iff check_5e3c948f57b0_25 e c
example : tests check_5e3c948f57b0_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第三十九条（节选）　鼓励和支持社会力量兴办养老机构和其他养老服务组织。
鼓励与支持事项
-/
def check_5e3c948f57b0_39 : Rule := ⟨.both, "", none, "社会力量兴办养老机构和其他养老服务组织"⟩
theorem rule_5e3c948f57b0_39 (e : Evidence) (c : Claim) :
    review check_5e3c948f57b0_39 e c = .matchesText ↔ applies check_5e3c948f57b0_39 e c :=
  matches_iff check_5e3c948f57b0_39 e c
example : tests check_5e3c948f57b0_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第四十六条（节选）　支持符合条件的养老机构开办老年病医院、康复医院、护理院、中医医院和安宁疗护机构（病区）。
支持事项
-/
def check_5e3c948f57b0_46 : Rule := ⟨.support, "", some "符合条件的", "养老机构开办老年病医院、康复医院、护理院、中医医院和安宁疗护机构（病区）"⟩
theorem rule_5e3c948f57b0_46 (e : Evidence) (c : Claim) :
    review check_5e3c948f57b0_46 e c = .matchesText ↔ applies check_5e3c948f57b0_46 e c :=
  matches_iff check_5e3c948f57b0_46 e c
example : tests check_5e3c948f57b0_46 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第六条（节选）　鼓励单位和个人在公安机关交通管理部门的统一组织下参与维护道路交通秩序的志愿服务。
鼓励事项
-/
def check_fbea430a187b_6 : Rule := ⟨.encourage, "", none, "单位和个人在公安机关交通管理部门的统一组织下参与维护道路交通秩序的志愿服务"⟩
theorem rule_fbea430a187b_6 (e : Evidence) (c : Claim) :
    review check_fbea430a187b_6 e c = .matchesText ↔ applies check_fbea430a187b_6 e c :=
  matches_iff check_fbea430a187b_6 e c
example : tests check_fbea430a187b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第二十一条（节选）　鼓励和支持非物质文化遗产项目代表性传承人开展知识产权创造和运用工作。
鼓励与支持事项
-/
def check_7574ffbe1e09_21 : Rule := ⟨.both, "", none, "非物质文化遗产项目代表性传承人开展知识产权创造和运用工作"⟩
theorem rule_7574ffbe1e09_21 (e : Evidence) (c : Claim) :
    review check_7574ffbe1e09_21 e c = .matchesText ↔ applies check_7574ffbe1e09_21 e c :=
  matches_iff check_7574ffbe1e09_21 e c
example : tests check_7574ffbe1e09_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第二十三条（节选）　鼓励高等院校、学术研究机构、社会团体开展非物质文化遗产的调查研究和学术交流。
鼓励事项
-/
def check_7574ffbe1e09_23 : Rule := ⟨.encourage, "", none, "高等院校、学术研究机构、社会团体开展非物质文化遗产的调查研究和学术交流"⟩
theorem rule_7574ffbe1e09_23 (e : Evidence) (c : Claim) :
    review check_7574ffbe1e09_23 e c = .matchesText ↔ applies check_7574ffbe1e09_23 e c :=
  matches_iff check_7574ffbe1e09_23 e c
example : tests check_7574ffbe1e09_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第十六条（节选）　鼓励单位和个人以多种方式参与度假区的基础设施、公共设施建设。
鼓励事项
-/
def check_673143c14a88_16 : Rule := ⟨.encourage, "", none, "单位和个人以多种方式参与度假区的基础设施、公共设施建设"⟩
theorem rule_673143c14a88_16 (e : Evidence) (c : Claim) :
    review check_673143c14a88_16 e c = .matchesText ↔ applies check_673143c14a88_16 e c :=
  matches_iff check_673143c14a88_16 e c
example : tests check_673143c14a88_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第十七条（节选）　鼓励企业、高等院校、科研机构以及其他单位和个人以资金、实物、技术、知识产权等形式在度假区投资创业。
鼓励事项
-/
def check_673143c14a88_17 : Rule := ⟨.encourage, "", none, "企业、高等院校、科研机构以及其他单位和个人以资金、实物、技术、知识产权等形式在度假区投资创业"⟩
theorem rule_673143c14a88_17 (e : Evidence) (c : Claim) :
    review check_673143c14a88_17 e c = .matchesText ↔ applies check_673143c14a88_17 e c :=
  matches_iff check_673143c14a88_17 e c
example : tests check_673143c14a88_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第十八条（节选）　鼓励度假区内的单位引进高层次专业人才；
鼓励事项
-/
def check_673143c14a88_18 : Rule := ⟨.encourage, "", none, "度假区内的单位引进高层次专业人才"⟩
theorem rule_673143c14a88_18 (e : Evidence) (c : Claim) :
    review check_673143c14a88_18 e c = .matchesText ↔ applies check_673143c14a88_18 e c :=
  matches_iff check_673143c14a88_18 e c
example : tests check_673143c14a88_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第二十三条（节选）　鼓励国内外组织和个人依法参与经开区的基础设施、公共设施的投资、建设、运营。
鼓励事项
-/
def check_757eb7f43d28_23 : Rule := ⟨.encourage, "", none, "国内外组织和个人依法参与经开区的基础设施、公共设施的投资、建设、运营"⟩
theorem rule_757eb7f43d28_23 (e : Evidence) (c : Claim) :
    review check_757eb7f43d28_23 e c = .matchesText ↔ applies check_757eb7f43d28_23 e c :=
  matches_iff check_757eb7f43d28_23 e c
example : tests check_757eb7f43d28_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第二十五条（节选）　鼓励经开区的用人单位引进国内外的高层次、高技能人才。
鼓励事项
-/
def check_757eb7f43d28_25 : Rule := ⟨.encourage, "", none, "经开区的用人单位引进国内外的高层次、高技能人才"⟩
theorem rule_757eb7f43d28_25 (e : Evidence) (c : Claim) :
    review check_757eb7f43d28_25 e c = .matchesText ↔ applies check_757eb7f43d28_25 e c :=
  matches_iff check_757eb7f43d28_25 e c
example : tests check_757eb7f43d28_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第二十五条（节选）　鼓励境内外专家在高新区从事技术创新、学术交流活动；
鼓励事项
-/
def check_6603e1f86389_25 : Rule := ⟨.encourage, "", none, "境内外专家在高新区从事技术创新、学术交流活动"⟩
theorem rule_6603e1f86389_25 (e : Evidence) (c : Claim) :
    review check_6603e1f86389_25 e c = .matchesText ↔ applies check_6603e1f86389_25 e c :=
  matches_iff check_6603e1f86389_25 e c
example : tests check_6603e1f86389_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
