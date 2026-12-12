import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第十条（节选）　鼓励在街头绿地、住宅小区、村庄周边、房前屋后等适宜区域开展义务植树活动。
鼓励事项
-/
def check_57a001b8b52d_10 : Rule := ⟨.encourage, "", none, "在街头绿地、住宅小区、村庄周边、房前屋后等适宜区域开展义务植树活动"⟩
theorem rule_57a001b8b52d_10 (e : Evidence) (c : Claim) :
    review check_57a001b8b52d_10 e c = .matchesText ↔ applies check_57a001b8b52d_10 e c :=
  matches_iff check_57a001b8b52d_10 e c
example : tests check_57a001b8b52d_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第六条（节选）　鼓励志愿者组织和志愿者参与养犬宣传教育和监督活动。
鼓励事项
-/
def check_b4919a16664c_6 : Rule := ⟨.encourage, "", none, "志愿者组织和志愿者参与养犬宣传教育和监督活动"⟩
theorem rule_b4919a16664c_6 (e : Evidence) (c : Claim) :
    review check_b4919a16664c_6 e c = .matchesText ↔ applies check_b4919a16664c_6 e c :=
  matches_iff check_b4919a16664c_6 e c
example : tests check_b4919a16664c_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第二十六条（节选）　鼓励养犬人对所养犬只实行绝育手术。
鼓励事项
-/
def check_b4919a16664c_26 : Rule := ⟨.encourage, "", none, "养犬人对所养犬只实行绝育手术"⟩
theorem rule_b4919a16664c_26 (e : Evidence) (c : Claim) :
    review check_b4919a16664c_26 e c = .matchesText ↔ applies check_b4919a16664c_26 e c :=
  matches_iff check_b4919a16664c_26 e c
example : tests check_b4919a16664c_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第三条（节选）　鼓励出租汽车客运行业推广使用环保节能车辆和先进技术装备。
鼓励事项
-/
def check_8dfa612722eb_3 : Rule := ⟨.encourage, "", none, "出租汽车客运行业推广使用环保节能车辆和先进技术装备"⟩
theorem rule_8dfa612722eb_3 (e : Evidence) (c : Claim) :
    review check_8dfa612722eb_3 e c = .matchesText ↔ applies check_8dfa612722eb_3 e c :=
  matches_iff check_8dfa612722eb_3 e c
example : tests check_8dfa612722eb_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第二十六条（节选）　鼓励具备条件的建筑物、构筑物、围栏、墙体、高架道路等发展垂直绿化、屋顶绿化等形式的立体绿化。
鼓励事项
-/
def check_1afd785b7837_26 : Rule := ⟨.encourage, "", some "具备条件的", "建筑物、构筑物、围栏、墙体、高架道路等发展垂直绿化、屋顶绿化等形式的立体绿化"⟩
theorem rule_1afd785b7837_26 (e : Evidence) (c : Claim) :
    review check_1afd785b7837_26 e c = .matchesText ↔ applies check_1afd785b7837_26 e c :=
  matches_iff check_1afd785b7837_26 e c
example : tests check_1afd785b7837_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第十九条（节选）　鼓励管廊运营管理单位、入廊管线单位为管廊、入廊管线购买相关保险。
鼓励事项
-/
def check_fc1a75d9e9cf_19 : Rule := ⟨.encourage, "", none, "管廊运营管理单位、入廊管线单位为管廊、入廊管线购买相关保险"⟩
theorem rule_fc1a75d9e9cf_19 (e : Evidence) (c : Claim) :
    review check_fc1a75d9e9cf_19 e c = .matchesText ↔ applies check_fc1a75d9e9cf_19 e c :=
  matches_iff check_fc1a75d9e9cf_19 e c
example : tests check_fc1a75d9e9cf_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第三十七条（节选）　鼓励发展小排量、低能耗和新能源车与清洁能源车及其配套设施建设。
鼓励事项
-/
def check_28e72d5853b2_37 : Rule := ⟨.encourage, "", none, "发展小排量、低能耗和新能源车与清洁能源车及其配套设施建设"⟩
theorem rule_28e72d5853b2_37 (e : Evidence) (c : Claim) :
    review check_28e72d5853b2_37 e c = .matchesText ↔ applies check_28e72d5853b2_37 e c :=
  matches_iff check_28e72d5853b2_37 e c
example : tests check_28e72d5853b2_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第三十八条（节选）　鼓励高排放机动车、非道路移动机械提前报废。
鼓励事项
-/
def check_28e72d5853b2_38 : Rule := ⟨.encourage, "", none, "高排放机动车、非道路移动机械提前报废"⟩
theorem rule_28e72d5853b2_38 (e : Evidence) (c : Claim) :
    review check_28e72d5853b2_38 e c = .matchesText ↔ applies check_28e72d5853b2_38 e c :=
  matches_iff check_28e72d5853b2_38 e c
example : tests check_28e72d5853b2_38 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第九条（节选）　各级人民政府鼓励单位和个人投资建设环境卫生设施以及从事环境卫生服务工作。
鼓励事项
-/
def check_c1b654bc03ab_9 : Rule := ⟨.encourage, "各级人民政府", none, "单位和个人投资建设环境卫生设施以及从事环境卫生服务工作"⟩
theorem rule_c1b654bc03ab_9 (e : Evidence) (c : Claim) :
    review check_c1b654bc03ab_9 e c = .matchesText ↔ applies check_c1b654bc03ab_9 e c :=
  matches_iff check_c1b654bc03ab_9 e c
example : tests check_c1b654bc03ab_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第七条（节选）　鼓励社会力量投资建设、经营、养护市政设施。
鼓励事项
-/
def check_972e51a6eb71_7 : Rule := ⟨.encourage, "", none, "社会力量投资建设、经营、养护市政设施"⟩
theorem rule_972e51a6eb71_7 (e : Evidence) (c : Claim) :
    review check_972e51a6eb71_7 e c = .matchesText ↔ applies check_972e51a6eb71_7 e c :=
  matches_iff check_972e51a6eb71_7 e c
example : tests check_972e51a6eb71_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第二十六条（节选）　鼓励市政设施管理维护机构、养护维修单位购买市政设施公众责任险。
鼓励事项
-/
def check_972e51a6eb71_26 : Rule := ⟨.encourage, "", none, "市政设施管理维护机构、养护维修单位购买市政设施公众责任险"⟩
theorem rule_972e51a6eb71_26 (e : Evidence) (c : Claim) :
    review check_972e51a6eb71_26 e c = .matchesText ↔ applies check_972e51a6eb71_26 e c :=
  matches_iff check_972e51a6eb71_26 e c
example : tests check_972e51a6eb71_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第十五条（节选）　鼓励和支持符合条件的各类市场经营主体利用公共建筑、工商业建筑、居住建筑和空闲土地等开发分布式光伏项目。
鼓励与支持事项
-/
def check_97d706d20909_15 : Rule := ⟨.both, "", some "符合条件的", "各类市场经营主体利用公共建筑、工商业建筑、居住建筑和空闲土地等开发分布式光伏项目"⟩
theorem rule_97d706d20909_15 (e : Evidence) (c : Claim) :
    review check_97d706d20909_15 e c = .matchesText ↔ applies check_97d706d20909_15 e c :=
  matches_iff check_97d706d20909_15 e c
example : tests check_97d706d20909_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第三十五条（节选）　鼓励企业与高等院校、科研机构联合培养建设示范中心城市专业人才。
鼓励事项
-/
def check_97d706d20909_35 : Rule := ⟨.encourage, "", none, "企业与高等院校、科研机构联合培养建设示范中心城市专业人才"⟩
theorem rule_97d706d20909_35 (e : Evidence) (c : Claim) :
    review check_97d706d20909_35 e c = .matchesText ↔ applies check_97d706d20909_35 e c :=
  matches_iff check_97d706d20909_35 e c
example : tests check_97d706d20909_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第二十一条（节选）　鼓励技术交易当事人向技术合同登记机构申请技术合同的认定登记。
鼓励事项
-/
def check_c66e1fa99fdb_21 : Rule := ⟨.encourage, "", none, "技术交易当事人向技术合同登记机构申请技术合同的认定登记"⟩
theorem rule_c66e1fa99fdb_21 (e : Evidence) (c : Claim) :
    review check_c66e1fa99fdb_21 e c = .matchesText ↔ applies check_c66e1fa99fdb_21 e c :=
  matches_iff check_c66e1fa99fdb_21 e c
example : tests check_c66e1fa99fdb_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第二十一条（节选）　鼓励支持各民族公民相互尊重、相互包容、相互学习、相互帮助。
鼓励与支持事项
-/
def check_c36ce0762149_21 : Rule := ⟨.both, "", none, "各民族公民相互尊重、相互包容、相互学习、相互帮助"⟩
theorem rule_c36ce0762149_21 (e : Evidence) (c : Claim) :
    review check_c36ce0762149_21 e c = .matchesText ↔ applies check_c36ce0762149_21 e c :=
  matches_iff check_c36ce0762149_21 e c
example : tests check_c36ce0762149_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第四十条（节选）　鼓励、支持公众依法对不文明行为进行监督。
鼓励与支持事项
-/
def check_c36ce0762149_40 : Rule := ⟨.both, "", none, "公众依法对不文明行为进行监督"⟩
theorem rule_c36ce0762149_40 (e : Evidence) (c : Claim) :
    review check_c36ce0762149_40 e c = .matchesText ↔ applies check_c36ce0762149_40 e c :=
  matches_iff check_c36ce0762149_40 e c
example : tests check_c36ce0762149_40 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第十二条（节选）　鼓励生活垃圾源头减量、分类投放、分类处理、资源化利用等方面的新技术、新工艺、新材料、新装备的研发和应用。
鼓励事项
-/
def check_31c67b253720_12 : Rule := ⟨.encourage, "", none, "生活垃圾源头减量、分类投放、分类处理、资源化利用等方面的新技术、新工艺、新材料、新装备的研发和应用"⟩
theorem rule_31c67b253720_12 (e : Evidence) (c : Claim) :
    review check_31c67b253720_12 e c = .matchesText ↔ applies check_31c67b253720_12 e c :=
  matches_iff check_31c67b253720_12 e c
example : tests check_31c67b253720_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第八条（节选）　鼓励电梯的安装、改造、修理、维护保养、使用单位投保电梯安全责任保险。
鼓励事项
-/
def check_fa6a11f072a8_8 : Rule := ⟨.encourage, "", none, "电梯的安装、改造、修理、维护保养、使用单位投保电梯安全责任保险"⟩
theorem rule_fa6a11f072a8_8 (e : Evidence) (c : Claim) :
    review check_fa6a11f072a8_8 e c = .matchesText ↔ applies check_fa6a11f072a8_8 e c :=
  matches_iff check_fa6a11f072a8_8 e c
example : tests check_fa6a11f072a8_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
