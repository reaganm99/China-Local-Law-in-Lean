import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第九条（节选）　专业技术人员参加继续教育主要包括下列形式：（一）参加高等院校、科研单位、社会团体或者继续教育管理部门，以及本单位举办的进修、培训、研修班和讲座；（二）到教学、科研、生产单位工作和学习；
列举前两项归类核对
-/
def check_a0da3fb73045_9 : Rule :=
  ⟨"专业技术人员参加继续教育主要包括下列形式", .member, "参加高等院校、科研单位、社会团体或者继续教育管理部门，以及本单位举办的进修、培训、研修班和讲座", "到教学、科研、生产单位工作和学习"⟩
theorem rule_a0da3fb73045_9 (e : Evidence) (i : Position) :
    review check_a0da3fb73045_9 e i = .listed ↔
    e.applies check_a0da3fb73045_9 i (words check_a0da3fb73045_9 i) = .yes ∧
    e.fact check_a0da3fb73045_9 i (words check_a0da3fb73045_9 i) = .yes :=
  positive_iff check_a0da3fb73045_9 e i
example : tests check_a0da3fb73045_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第三十五条（节选）　乡、民族乡、镇人民代表大会主席的职责是：（一）宣传贯彻宪法、法律、行政法规、地方性法规以及本级人民代表大会和上级人民代表大会及其常务委员会的决议、决定；（二）召集并主持主席团会议；
列举前两项归类核对
-/
def check_2469a33f4d6e_35 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席的职责是", .member, "宣传贯彻宪法、法律、行政法规、地方性法规以及本级人民代表大会和上级人民代表大会及其常务委员会的决议、决定", "召集并主持主席团会议"⟩
theorem rule_2469a33f4d6e_35 (e : Evidence) (i : Position) :
    review check_2469a33f4d6e_35 e i = .listed ↔
    e.applies check_2469a33f4d6e_35 i (words check_2469a33f4d6e_35 i) = .yes ∧
    e.fact check_2469a33f4d6e_35 i (words check_2469a33f4d6e_35 i) = .yes :=
  positive_iff check_2469a33f4d6e_35 e i
example : tests check_2469a33f4d6e_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第三十条（节选）　检验、判定产品质量的依据包括：（一）国家标准、行业标准、地方标准或者企业标准；（二）产品或者其包装上明示的内容，或者以产品说明、实物样品等方式表明的质量状况；
列举前两项归类核对
-/
def check_0dd2d8b7571c_30 : Rule :=
  ⟨"检验、判定产品质量的依据包括", .member, "国家标准、行业标准、地方标准或者企业标准", "产品或者其包装上明示的内容，或者以产品说明、实物样品等方式表明的质量状况"⟩
theorem rule_0dd2d8b7571c_30 (e : Evidence) (i : Position) :
    review check_0dd2d8b7571c_30 e i = .listed ↔
    e.applies check_0dd2d8b7571c_30 i (words check_0dd2d8b7571c_30 i) = .yes ∧
    e.fact check_0dd2d8b7571c_30 i (words check_0dd2d8b7571c_30 i) = .yes :=
  positive_iff check_0dd2d8b7571c_30 e i
example : tests check_0dd2d8b7571c_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第十二条（节选）　代表团团长的主要职责是：（一）召集并主持本代表团全体会议；（二）组织本代表团审议会议议案和有关报告；
列举前两项归类核对
-/
def check_d51fe30272d4_12 : Rule :=
  ⟨"代表团团长的主要职责是", .member, "召集并主持本代表团全体会议", "组织本代表团审议会议议案和有关报告"⟩
theorem rule_d51fe30272d4_12 (e : Evidence) (i : Position) :
    review check_d51fe30272d4_12 e i = .listed ↔
    e.applies check_d51fe30272d4_12 i (words check_d51fe30272d4_12 i) = .yes ∧
    e.fact check_d51fe30272d4_12 i (words check_d51fe30272d4_12 i) = .yes :=
  positive_iff check_d51fe30272d4_12 e i
example : tests check_d51fe30272d4_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第十九条（节选）　主席团的职责是：（一）主持市人民代表大会会议；（二）领导大会秘书处和市人民代表大会各专门委员会的工作；
列举前两项归类核对
-/
def check_d51fe30272d4_19 : Rule :=
  ⟨"主席团的职责是", .member, "主持市人民代表大会会议", "领导大会秘书处和市人民代表大会各专门委员会的工作"⟩
theorem rule_d51fe30272d4_19 (e : Evidence) (i : Position) :
    review check_d51fe30272d4_19 e i = .listed ↔
    e.applies check_d51fe30272d4_19 i (words check_d51fe30272d4_19 i) = .yes ∧
    e.fact check_d51fe30272d4_19 i (words check_d51fe30272d4_19 i) = .yes :=
  positive_iff check_d51fe30272d4_19 e i
example : tests check_d51fe30272d4_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第十条（节选）　市、区县（自治县）人民政府及其体育主管部门和其他有关部门、企业事业单位和其他组织应当在全民健身日、全民健身月开展以下活动：（一）加强全民健身宣传，组织开展全民健身展演、展示、咨询、体质监测等主题活动；（二）组织开展科学健身指导等全民健身志愿服务活动；
列举前两项分别核对
-/
def check_324ff434fc20_10 : Rule :=
  ⟨"市、区县（自治县）人民政府及其体育主管部门和其他有关部门、企业事业单位和其他组织应当在全民健身日、全民健身月开展以下活动", .must, "加强全民健身宣传，组织开展全民健身展演、展示、咨询、体质监测等主题活动", "组织开展科学健身指导等全民健身志愿服务活动"⟩
theorem rule_324ff434fc20_10 (e : Evidence) (i : Position) :
    review check_324ff434fc20_10 e i = .fulfilled ↔
    e.applies check_324ff434fc20_10 i (words check_324ff434fc20_10 i) = .yes ∧
    e.fact check_324ff434fc20_10 i (words check_324ff434fc20_10 i) = .yes :=
  positive_iff check_324ff434fc20_10 e i
example : tests check_324ff434fc20_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第二十八条（节选）　将线路经营权交与其他单位或者个人经营的行为包括：（一）公共汽车客运车辆实际由其他单位或者个人经营、管理；（二）公共汽车客运车辆未纳入经营企业统一管理、调度；
列举前两项归类核对
-/
def check_e8bbcef12b25_28 : Rule :=
  ⟨"将线路经营权交与其他单位或者个人经营的行为包括", .member, "公共汽车客运车辆实际由其他单位或者个人经营、管理", "公共汽车客运车辆未纳入经营企业统一管理、调度"⟩
theorem rule_e8bbcef12b25_28 (e : Evidence) (i : Position) :
    review check_e8bbcef12b25_28 e i = .listed ↔
    e.applies check_e8bbcef12b25_28 i (words check_e8bbcef12b25_28 i) = .yes ∧
    e.fact check_e8bbcef12b25_28 i (words check_e8bbcef12b25_28 i) = .yes :=
  positive_iff check_e8bbcef12b25_28 e i
example : tests check_e8bbcef12b25_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第三条（节选）　本条例所称农村集体资产，是指农村集体经济组织成员集体所有的资产，主要包括：（一）集体所有的土地和森林、山岭、草原、荒地、滩涂；（二）集体所有的建筑物、生产设施、农田水利设施；
列举前两项归类核对
-/
def check_10fd189dace9_3 : Rule :=
  ⟨"本条例所称农村集体资产，是指农村集体经济组织成员集体所有的资产，主要包括", .member, "集体所有的土地和森林、山岭、草原、荒地、滩涂", "集体所有的建筑物、生产设施、农田水利设施"⟩
theorem rule_10fd189dace9_3 (e : Evidence) (i : Position) :
    review check_10fd189dace9_3 e i = .listed ↔
    e.applies check_10fd189dace9_3 i (words check_10fd189dace9_3 i) = .yes ∧
    e.fact check_10fd189dace9_3 i (words check_10fd189dace9_3 i) = .yes :=
  positive_iff check_10fd189dace9_3 e i
example : tests check_10fd189dace9_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第三十七条（节选）　司法鉴定机构不得有以下行为：（一）擅自设立分支机构；（二）擅自在登记的执业场所以外开展受理、代办等活动；
列举前两项禁止核对
-/
def check_7ec003e486ca_37 : Rule :=
  ⟨"司法鉴定机构不得有以下行为", .ban, "擅自设立分支机构", "擅自在登记的执业场所以外开展受理、代办等活动"⟩
theorem rule_7ec003e486ca_37 (e : Evidence) (i : Position) :
    review check_7ec003e486ca_37 e i = .prohibited ↔
    e.applies check_7ec003e486ca_37 i (words check_7ec003e486ca_37 i) = .yes ∧
    e.fact check_7ec003e486ca_37 i (words check_7ec003e486ca_37 i) = .yes :=
  positive_iff check_7ec003e486ca_37 e i
example : tests check_7ec003e486ca_37 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第三十八条（节选）　司法鉴定人不得有以下行为：（一）在执业机构以外的司法鉴定机构担任法定代表人或者机构负责人；（二）在执业机构以外的司法鉴定机构领取固定薪酬提供技术咨询或者从事相关司法鉴定业务；
列举前两项禁止核对
-/
def check_7ec003e486ca_38 : Rule :=
  ⟨"司法鉴定人不得有以下行为", .ban, "在执业机构以外的司法鉴定机构担任法定代表人或者机构负责人", "在执业机构以外的司法鉴定机构领取固定薪酬提供技术咨询或者从事相关司法鉴定业务"⟩
theorem rule_7ec003e486ca_38 (e : Evidence) (i : Position) :
    review check_7ec003e486ca_38 e i = .prohibited ↔
    e.applies check_7ec003e486ca_38 i (words check_7ec003e486ca_38 i) = .yes ∧
    e.fact check_7ec003e486ca_38 i (words check_7ec003e486ca_38 i) = .yes :=
  positive_iff check_7ec003e486ca_38 e i
example : tests check_7ec003e486ca_38 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第九条（节选）　下列规范性文件，应当报送市人大常委会备案：（一）市人民政府制定的规章，市人民政府及其办公厅制定的其他行政规范性文件；（二）市监察委员会制定的监察规范性文件；
列举前两项分别核对
-/
def check_db50c4654fe3_9 : Rule :=
  ⟨"下列规范性文件，应当报送市人大常委会备案", .must, "市人民政府制定的规章，市人民政府及其办公厅制定的其他行政规范性文件", "市监察委员会制定的监察规范性文件"⟩
theorem rule_db50c4654fe3_9 (e : Evidence) (i : Position) :
    review check_db50c4654fe3_9 e i = .fulfilled ↔
    e.applies check_db50c4654fe3_9 i (words check_db50c4654fe3_9 i) = .yes ∧
    e.fact check_db50c4654fe3_9 i (words check_db50c4654fe3_9 i) = .yes :=
  positive_iff check_db50c4654fe3_9 e i
example : tests check_db50c4654fe3_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第二十一条（节选）　各类高等学校和中等学校应当协助教育考试机构做好以下工作：（一）按照教育考试机构要求选派人员参与命题、巡考、督考、监考和试卷评判等工作；（二）按照教育考试机构的要求，做好考点、考场和评卷场的相关保障工作；
列举前两项分别核对
-/
def check_dcc49163d979_21 : Rule :=
  ⟨"各类高等学校和中等学校应当协助教育考试机构做好以下工作", .must, "按照教育考试机构要求选派人员参与命题、巡考、督考、监考和试卷评判等工作", "按照教育考试机构的要求，做好考点、考场和评卷场的相关保障工作"⟩
theorem rule_dcc49163d979_21 (e : Evidence) (i : Position) :
    review check_dcc49163d979_21 e i = .fulfilled ↔
    e.applies check_dcc49163d979_21 i (words check_dcc49163d979_21 i) = .yes ∧
    e.fact check_dcc49163d979_21 i (words check_dcc49163d979_21 i) = .yes :=
  positive_iff check_dcc49163d979_21 e i
example : tests check_dcc49163d979_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第二十六条（节选）　作出房屋征收决定的区县（自治县）人民政府对被征收人给予的补偿包括：（一）被征收房屋价值的补偿；（二）因征收房屋造成的搬迁、临时安置、装饰装修以及相关设施设备损失等的补偿；
列举前两项归类核对
-/
def check_5ece454ddfa6_26 : Rule :=
  ⟨"作出房屋征收决定的区县（自治县）人民政府对被征收人给予的补偿包括", .member, "被征收房屋价值的补偿", "因征收房屋造成的搬迁、临时安置、装饰装修以及相关设施设备损失等的补偿"⟩
theorem rule_5ece454ddfa6_26 (e : Evidence) (i : Position) :
    review check_5ece454ddfa6_26 e i = .listed ↔
    e.applies check_5ece454ddfa6_26 i (words check_5ece454ddfa6_26 i) = .yes ∧
    e.fact check_5ece454ddfa6_26 i (words check_5ece454ddfa6_26 i) = .yes :=
  positive_iff check_5ece454ddfa6_26 e i
example : tests check_5ece454ddfa6_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第三条（节选）　本条例所称地名包括：（一）自然地理实体名称；（二）行政区划名称；
列举前两项归类核对
-/
def check_57ba35863e8a_3 : Rule :=
  ⟨"本条例所称地名包括", .member, "自然地理实体名称", "行政区划名称"⟩
theorem rule_57ba35863e8a_3 (e : Evidence) (i : Position) :
    review check_57ba35863e8a_3 e i = .listed ↔
    e.applies check_57ba35863e8a_3 i (words check_57ba35863e8a_3 i) = .yes ∧
    e.fact check_57ba35863e8a_3 i (words check_57ba35863e8a_3 i) = .yes :=
  positive_iff check_57ba35863e8a_3 e i
example : tests check_57ba35863e8a_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第十七条（节选）　地质灾害防治规划包括以下内容：（一）地质灾害现状和发展趋势预测；（二）地质灾害防治原则和目标；
列举前两项归类核对
-/
def check_f7dc296989df_17 : Rule :=
  ⟨"地质灾害防治规划包括以下内容", .member, "地质灾害现状和发展趋势预测", "地质灾害防治原则和目标"⟩
theorem rule_f7dc296989df_17 (e : Evidence) (i : Position) :
    review check_f7dc296989df_17 e i = .listed ↔
    e.applies check_f7dc296989df_17 i (words check_f7dc296989df_17 i) = .yes ∧
    e.fact check_f7dc296989df_17 i (words check_f7dc296989df_17 i) = .yes :=
  positive_iff check_f7dc296989df_17 e i
example : tests check_f7dc296989df_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第十九条（节选）　年度地质灾害防治方案包括下列内容：（一）主要灾害点的分布及本年度地质灾害发展趋势预测；（二）根据水文、气象等预测情况确定重点防范期；
列举前两项归类核对
-/
def check_f7dc296989df_19 : Rule :=
  ⟨"年度地质灾害防治方案包括下列内容", .member, "主要灾害点的分布及本年度地质灾害发展趋势预测", "根据水文、气象等预测情况确定重点防范期"⟩
theorem rule_f7dc296989df_19 (e : Evidence) (i : Position) :
    review check_f7dc296989df_19 e i = .listed ↔
    e.applies check_f7dc296989df_19 i (words check_f7dc296989df_19 i) = .yes ∧
    e.fact check_f7dc296989df_19 i (words check_f7dc296989df_19 i) = .yes :=
  positive_iff check_f7dc296989df_19 e i
example : tests check_f7dc296989df_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第十一条（节选）　房地产开发企业应当按照核定的资质等级承担相应规模的房地产开发项目：（一）一级资质开发项目规模不受限制；（二）二级资质开发单个项目建筑面积不得超过二十五万平方米。
列举前两项分别核对
-/
def check_3f74a22250d8_11 : Rule :=
  ⟨"房地产开发企业应当按照核定的资质等级承担相应规模的房地产开发项目", .must, "一级资质开发项目规模不受限制", "二级资质开发单个项目建筑面积不得超过二十五万平方米"⟩
theorem rule_3f74a22250d8_11 (e : Evidence) (i : Position) :
    review check_3f74a22250d8_11 e i = .fulfilled ↔
    e.applies check_3f74a22250d8_11 i (words check_3f74a22250d8_11 i) = .yes ∧
    e.fact check_3f74a22250d8_11 i (words check_3f74a22250d8_11 i) = .yes :=
  positive_iff check_3f74a22250d8_11 e i
example : tests check_3f74a22250d8_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第六条（节选）　房地产转让包括：（一）买卖；（二）赠与；
列举前两项归类核对
-/
def check_5ac1555f3637_6 : Rule :=
  ⟨"房地产转让包括", .member, "买卖", "赠与"⟩
theorem rule_5ac1555f3637_6 (e : Evidence) (i : Position) :
    review check_5ac1555f3637_6 e i = .listed ↔
    e.applies check_5ac1555f3637_6 i (words check_5ac1555f3637_6 i) = .yes ∧
    e.fact check_5ac1555f3637_6 i (words check_5ac1555f3637_6 i) = .yes :=
  positive_iff check_5ac1555f3637_6 e i
example : tests check_5ac1555f3637_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第十二条（节选）　乡、镇农业技术推广机构的主要职责：（一）参与制订农业技术推广计划并组织实施；（二）组织农业技术的宣传培训；
列举前两项归类核对
-/
def check_103868b70616_12 : Rule :=
  ⟨"乡、镇农业技术推广机构的主要职责", .member, "参与制订农业技术推广计划并组织实施", "组织农业技术的宣传培训"⟩
theorem rule_103868b70616_12 (e : Evidence) (i : Position) :
    review check_103868b70616_12 e i = .listed ↔
    e.applies check_103868b70616_12 i (words check_103868b70616_12 i) = .yes ∧
    e.fact check_103868b70616_12 i (words check_103868b70616_12 i) = .yes :=
  positive_iff check_103868b70616_12 e i
example : tests check_103868b70616_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第三十四条（节选）　村务监督委员会的主要职责：（一）监督村级重大事项决策程序和落实情况；（二）监督村务公开；
列举前两项归类核对
-/
def check_ec5f7c1f0bbc_34 : Rule :=
  ⟨"村务监督委员会的主要职责", .member, "监督村级重大事项决策程序和落实情况", "监督村务公开"⟩
theorem rule_ec5f7c1f0bbc_34 (e : Evidence) (i : Position) :
    review check_ec5f7c1f0bbc_34 e i = .listed ↔
    e.applies check_ec5f7c1f0bbc_34 i (words check_ec5f7c1f0bbc_34 i) = .yes ∧
    e.fact check_ec5f7c1f0bbc_34 i (words check_ec5f7c1f0bbc_34 i) = .yes :=
  positive_iff check_ec5f7c1f0bbc_34 e i
example : tests check_ec5f7c1f0bbc_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第十五条（节选）　应当实行招标发包的下列建设工程勘察、设计应当实行公开招标发包：（一）全部使用国有资金投资或者国有资金投资控股或占主导地位的建设工程；（二）市重点建设工程。
列举前两项分别核对
-/
def check_5bd4a108cdc1_15 : Rule :=
  ⟨"应当实行招标发包的下列建设工程勘察、设计应当实行公开招标发包", .must, "全部使用国有资金投资或者国有资金投资控股或占主导地位的建设工程", "市重点建设工程"⟩
theorem rule_5bd4a108cdc1_15 (e : Evidence) (i : Position) :
    review check_5bd4a108cdc1_15 e i = .fulfilled ↔
    e.applies check_5bd4a108cdc1_15 i (words check_5bd4a108cdc1_15 i) = .yes ∧
    e.fact check_5bd4a108cdc1_15 i (words check_5bd4a108cdc1_15 i) = .yes :=
  positive_iff check_5bd4a108cdc1_15 e i
example : tests check_5bd4a108cdc1_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第三十四条（节选）　申请超限高层建筑工程抗震设防设计专项审查的单位，应当向市住房城乡建设主管部门提交下列材料：（一）申请表；（二）工程勘察报告；
列举前两项分别核对
-/
def check_5bd4a108cdc1_34 : Rule :=
  ⟨"申请超限高层建筑工程抗震设防设计专项审查的单位，应当向市住房城乡建设主管部门提交下列材料", .must, "申请表", "工程勘察报告"⟩
theorem rule_5bd4a108cdc1_34 (e : Evidence) (i : Position) :
    review check_5bd4a108cdc1_34 e i = .fulfilled ↔
    e.applies check_5bd4a108cdc1_34 i (words check_5bd4a108cdc1_34 i) = .yes ∧
    e.fact check_5bd4a108cdc1_34 i (words check_5bd4a108cdc1_34 i) = .yes :=
  positive_iff check_5bd4a108cdc1_34 e i
example : tests check_5bd4a108cdc1_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第二十二条（节选）　志愿服务协议包括下列主要内容：（一）提供和接受志愿服务的组织和人员；（二）志愿服务的时间、地点和内容；
列举前两项归类核对
-/
def check_b0e86174e2ee_22 : Rule :=
  ⟨"志愿服务协议包括下列主要内容", .member, "提供和接受志愿服务的组织和人员", "志愿服务的时间、地点和内容"⟩
theorem rule_b0e86174e2ee_22 (e : Evidence) (i : Position) :
    review check_b0e86174e2ee_22 e i = .listed ↔
    e.applies check_b0e86174e2ee_22 i (words check_b0e86174e2ee_22 i) = .yes ∧
    e.fact check_b0e86174e2ee_22 i (words check_b0e86174e2ee_22 i) = .yes :=
  positive_iff check_b0e86174e2ee_22 e i
example : tests check_b0e86174e2ee_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第三条（节选）　本条例所称户外广告，是指利用户外空间、场地、设施或者建（构）筑物等设置发布的商业广告、公益广告，主要包括：（一）利用展示牌、电子显示装置、电子翻板装置、投影、灯箱、霓虹灯、外墙体等设置发布的广告；（二）利用模型、充气装置、布幅、招贴等形式放置、印（绘）制、张贴、悬挂的广告；
列举前两项归类核对
-/
def check_48c03fe9e630_3 : Rule :=
  ⟨"本条例所称户外广告，是指利用户外空间、场地、设施或者建（构）筑物等设置发布的商业广告、公益广告，主要包括", .member, "利用展示牌、电子显示装置、电子翻板装置、投影、灯箱、霓虹灯、外墙体等设置发布的广告", "利用模型、充气装置、布幅、招贴等形式放置、印（绘）制、张贴、悬挂的广告"⟩
theorem rule_48c03fe9e630_3 (e : Evidence) (i : Position) :
    review check_48c03fe9e630_3 e i = .listed ↔
    e.applies check_48c03fe9e630_3 i (words check_48c03fe9e630_3 i) = .yes ∧
    e.fact check_48c03fe9e630_3 i (words check_48c03fe9e630_3 i) = .yes :=
  positive_iff check_48c03fe9e630_3 e i
example : tests check_48c03fe9e630_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第七条（节选）　其职责是：（一）宣传、贯彻技术市场有关的法律、法规和政策；（二）组织实施本条例；
列举前两项归类核对
-/
def check_a3e27370ee86_7 : Rule :=
  ⟨"其职责是", .member, "宣传、贯彻技术市场有关的法律、法规和政策", "组织实施本条例"⟩
theorem rule_a3e27370ee86_7 (e : Evidence) (i : Position) :
    review check_a3e27370ee86_7 e i = .listed ↔
    e.applies check_a3e27370ee86_7 i (words check_a3e27370ee86_7 i) = .yes ∧
    e.fact check_a3e27370ee86_7 i (words check_a3e27370ee86_7 i) = .yes :=
  positive_iff check_a3e27370ee86_7 e i
example : tests check_a3e27370ee86_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第四十六条（节选）　评标委员会应当在评标报告中如实记载以下内容：（一）基本情况；（二）评标委员会成员名单；
列举前两项分别核对
-/
def check_52e643524797_46 : Rule :=
  ⟨"评标委员会应当在评标报告中如实记载以下内容", .must, "基本情况", "评标委员会成员名单"⟩
theorem rule_52e643524797_46 (e : Evidence) (i : Position) :
    review check_52e643524797_46 e i = .fulfilled ↔
    e.applies check_52e643524797_46 i (words check_52e643524797_46 i) = .yes ∧
    e.fact check_52e643524797_46 i (words check_52e643524797_46 i) = .yes :=
  positive_iff check_52e643524797_46 e i
example : tests check_52e643524797_46 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第十四条（节选）　对政府及其有关部门落实教育法律、法规和国家教育方针、政策的教育督导包括以下事项：（一）各级各类教育的规划布局、协调发展，办学条件改善、提供公共教育服务情况；（二）义务教育普及水平和均衡发展情况；
列举前两项归类核对
-/
def check_c2f43f6bf354_14 : Rule :=
  ⟨"对政府及其有关部门落实教育法律、法规和国家教育方针、政策的教育督导包括以下事项", .member, "各级各类教育的规划布局、协调发展，办学条件改善、提供公共教育服务情况", "义务教育普及水平和均衡发展情况"⟩
theorem rule_c2f43f6bf354_14 (e : Evidence) (i : Position) :
    review check_c2f43f6bf354_14 e i = .listed ↔
    e.applies check_c2f43f6bf354_14 i (words check_c2f43f6bf354_14 i) = .yes ∧
    e.fact check_c2f43f6bf354_14 i (words check_c2f43f6bf354_14 i) = .yes :=
  positive_iff check_c2f43f6bf354_14 e i
example : tests check_c2f43f6bf354_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第十五条（节选）　对学校的教育督导包括以下事项：（一）依法治校，实施素质教育、提高教育教学质量和推进教育教学改革等情况；（二）教师队伍建设、招生、学籍管理、学校的安全和卫生等制度建立和执行情况；
列举前两项归类核对
-/
def check_c2f43f6bf354_15 : Rule :=
  ⟨"对学校的教育督导包括以下事项", .member, "依法治校，实施素质教育、提高教育教学质量和推进教育教学改革等情况", "教师队伍建设、招生、学籍管理、学校的安全和卫生等制度建立和执行情况"⟩
theorem rule_c2f43f6bf354_15 (e : Evidence) (i : Position) :
    review check_c2f43f6bf354_15 e i = .listed ↔
    e.applies check_c2f43f6bf354_15 i (words check_c2f43f6bf354_15 i) = .yes ∧
    e.fact check_c2f43f6bf354_15 i (words check_c2f43f6bf354_15 i) = .yes :=
  positive_iff check_c2f43f6bf354_15 e i
example : tests check_c2f43f6bf354_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第六条（节选）　林业主管部门负责林地的保护和利用管理，其主要职责是：（一）宣传、贯彻执行国家有关林地保护和利用管理的法律、法规、规章和政策；（二）编制林地的保护和利用规划及年度计划，并组织实施；
列举前两项归类核对
-/
def check_2e959ad86fb5_6 : Rule :=
  ⟨"林业主管部门负责林地的保护和利用管理，其主要职责是", .member, "宣传、贯彻执行国家有关林地保护和利用管理的法律、法规、规章和政策", "编制林地的保护和利用规划及年度计划，并组织实施"⟩
theorem rule_2e959ad86fb5_6 (e : Evidence) (i : Position) :
    review check_2e959ad86fb5_6 e i = .listed ↔
    e.applies check_2e959ad86fb5_6 i (words check_2e959ad86fb5_6 i) = .yes ∧
    e.fact check_2e959ad86fb5_6 i (words check_2e959ad86fb5_6 i) = .yes :=
  positive_iff check_2e959ad86fb5_6 e i
example : tests check_2e959ad86fb5_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第五条（节选）　为地方经济和社会发展服务的气象事业项目属地方气象事业，主要包括：（一）灾害性天气监测预警系统、辅助气象通信系统和气象卫星遥感监测系统；（二）为农业和农村经济发展建立的气象科技服务体系；
列举前两项归类核对
-/
def check_bedca01ab4e9_5 : Rule :=
  ⟨"为地方经济和社会发展服务的气象事业项目属地方气象事业，主要包括", .member, "灾害性天气监测预警系统、辅助气象通信系统和气象卫星遥感监测系统", "为农业和农村经济发展建立的气象科技服务体系"⟩
theorem rule_bedca01ab4e9_5 (e : Evidence) (i : Position) :
    review check_bedca01ab4e9_5 e i = .listed ↔
    e.applies check_bedca01ab4e9_5 i (words check_bedca01ab4e9_5 i) = .yes ∧
    e.fact check_bedca01ab4e9_5 i (words check_bedca01ab4e9_5 i) = .yes :=
  positive_iff check_bedca01ab4e9_5 e i
example : tests check_bedca01ab4e9_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第五条（节选）　市水文机构的职责是：（一）负责组织实施水文法律法规和技术标准、规范，指导、监督和管理本市范围内水文活动；（二）具体承担本市水文事业发展规划的编制和组织实施；
列举前两项归类核对
-/
def check_0a720ed8e961_5 : Rule :=
  ⟨"市水文机构的职责是", .member, "负责组织实施水文法律法规和技术标准、规范，指导、监督和管理本市范围内水文活动", "具体承担本市水文事业发展规划的编制和组织实施"⟩
theorem rule_0a720ed8e961_5 (e : Evidence) (i : Position) :
    review check_0a720ed8e961_5 e i = .listed ↔
    e.applies check_0a720ed8e961_5 i (words check_0a720ed8e961_5 i) = .yes ∧
    e.fact check_0a720ed8e961_5 i (words check_0a720ed8e961_5 i) = .yes :=
  positive_iff check_0a720ed8e961_5 e i
example : tests check_0a720ed8e961_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第二十三条（节选）　水文监测汇交资料包括：（一）地表水的水位、流量、水质、水温、泥沙、冰情、水下地形；（二）地下水的水位、水量、水压、水温、水质；
列举前两项归类核对
-/
def check_0a720ed8e961_23 : Rule :=
  ⟨"水文监测汇交资料包括", .member, "地表水的水位、流量、水质、水温、泥沙、冰情、水下地形", "地下水的水位、水量、水压、水温、水质"⟩
theorem rule_0a720ed8e961_23 (e : Evidence) (i : Position) :
    review check_0a720ed8e961_23 e i = .listed ↔
    e.applies check_0a720ed8e961_23 i (words check_0a720ed8e961_23 i) = .yes ∧
    e.fact check_0a720ed8e961_23 i (words check_0a720ed8e961_23 i) = .yes :=
  positive_iff check_0a720ed8e961_23 e i
example : tests check_0a720ed8e961_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第十七条（节选）　各级河长办公室履行以下主要职责：（一）落实本级总河长决策事项，拟定河长制年度工作任务；（二）拟定工作制度并推动实施；
列举前两项归类核对
-/
def check_f39c581669da_17 : Rule :=
  ⟨"各级河长办公室履行以下主要职责", .member, "落实本级总河长决策事项，拟定河长制年度工作任务", "拟定工作制度并推动实施"⟩
theorem rule_f39c581669da_17 (e : Evidence) (i : Position) :
    review check_f39c581669da_17 e i = .listed ↔
    e.applies check_f39c581669da_17 i (words check_f39c581669da_17 i) = .yes ∧
    e.fact check_f39c581669da_17 i (words check_f39c581669da_17 i) = .yes :=
  positive_iff check_f39c581669da_17 e i
example : tests check_f39c581669da_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第九条（节选）　测绘地理信息基础设施包括：（一）永久性测量标志；（二）卫星导航定位基准站；
列举前两项归类核对
-/
def check_df27ece25c7e_9 : Rule :=
  ⟨"测绘地理信息基础设施包括", .member, "永久性测量标志", "卫星导航定位基准站"⟩
theorem rule_df27ece25c7e_9 (e : Evidence) (i : Position) :
    review check_df27ece25c7e_9 e i = .listed ↔
    e.applies check_df27ece25c7e_9 i (words check_df27ece25c7e_9 i) = .yes ∧
    e.fact check_df27ece25c7e_9 i (words check_df27ece25c7e_9 i) = .yes :=
  positive_iff check_df27ece25c7e_9 e i
example : tests check_df27ece25c7e_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第九条（节选）　爱卫会的主要职责是：（一）组织实施有关爱国卫生工作的法律、法规、规章和政策；（二）统一规划、部署和协调本行政区域内的爱国卫生工作；
列举前两项归类核对
-/
def check_bd80839530a4_9 : Rule :=
  ⟨"爱卫会的主要职责是", .member, "组织实施有关爱国卫生工作的法律、法规、规章和政策", "统一规划、部署和协调本行政区域内的爱国卫生工作"⟩
theorem rule_bd80839530a4_9 (e : Evidence) (i : Position) :
    review check_bd80839530a4_9 e i = .listed ↔
    e.applies check_bd80839530a4_9 i (words check_bd80839530a4_9 i) = .yes ∧
    e.fact check_bd80839530a4_9 i (words check_bd80839530a4_9 i) = .yes :=
  positive_iff check_bd80839530a4_9 e i
example : tests check_bd80839530a4_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第九条（节选）　主要内容包括：（一）学习宣传贯彻习近平生态文明思想，推动生态文明建设取得的重大成效；（二）生态文明建设有关决策部署、法律法规和重要管理制度；
列举前两项归类核对
-/
def check_37dd5b3ab33a_9 : Rule :=
  ⟨"主要内容包括", .member, "学习宣传贯彻习近平生态文明思想，推动生态文明建设取得的重大成效", "生态文明建设有关决策部署、法律法规和重要管理制度"⟩
theorem rule_37dd5b3ab33a_9 (e : Evidence) (i : Position) :
    review check_37dd5b3ab33a_9 e i = .listed ↔
    e.applies check_37dd5b3ab33a_9 i (words check_37dd5b3ab33a_9 i) = .yes ∧
    e.fact check_37dd5b3ab33a_9 i (words check_37dd5b3ab33a_9 i) = .yes :=
  positive_iff check_37dd5b3ab33a_9 e i
example : tests check_37dd5b3ab33a_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第五条（节选）　企业负担监督机构履行下列职责：（一）监督检查涉及企业负担的法律、法规、规章以及其他规范性文件的执行情况；（二）受理非法增加企业负担投诉、举报，提出意见移交有关部门处理。
列举前两项归类核对
-/
def check_e2af3ded93f5_5 : Rule :=
  ⟨"企业负担监督机构履行下列职责", .member, "监督检查涉及企业负担的法律、法规、规章以及其他规范性文件的执行情况", "受理非法增加企业负担投诉、举报，提出意见移交有关部门处理"⟩
theorem rule_e2af3ded93f5_5 (e : Evidence) (i : Position) :
    review check_e2af3ded93f5_5 e i = .listed ↔
    e.applies check_e2af3ded93f5_5 i (words check_e2af3ded93f5_5 i) = .yes ∧
    e.fact check_e2af3ded93f5_5 i (words check_e2af3ded93f5_5 i) = .yes :=
  positive_iff check_e2af3ded93f5_5 e i
example : tests check_e2af3ded93f5_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第四条（节选）　行政执法监督的主要内容是：（一）法律、法规、规章的施行情况；（二）规章和规范性文件的合法性；
列举前两项归类核对
-/
def check_aef139b56dc8_4 : Rule :=
  ⟨"行政执法监督的主要内容是", .member, "法律、法规、规章的施行情况", "规章和规范性文件的合法性"⟩
theorem rule_aef139b56dc8_4 (e : Evidence) (i : Position) :
    review check_aef139b56dc8_4 e i = .listed ↔
    e.applies check_aef139b56dc8_4 i (words check_aef139b56dc8_4 i) = .yes ∧
    e.fact check_aef139b56dc8_4 i (words check_aef139b56dc8_4 i) = .yes :=
  positive_iff check_aef139b56dc8_4 e i
example : tests check_aef139b56dc8_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第二十四条（节选）　见义勇为基金的来源包括：（一）财政拨款；（二）社会捐赠；
列举前两项归类核对
-/
def check_96d0ed89e8f3_24 : Rule :=
  ⟨"见义勇为基金的来源包括", .member, "财政拨款", "社会捐赠"⟩
theorem rule_96d0ed89e8f3_24 (e : Evidence) (i : Position) :
    review check_96d0ed89e8f3_24 e i = .listed ↔
    e.applies check_96d0ed89e8f3_24 i (words check_96d0ed89e8f3_24 i) = .yes ∧
    e.fact check_96d0ed89e8f3_24 i (words check_96d0ed89e8f3_24 i) = .yes :=
  positive_iff check_96d0ed89e8f3_24 e i
example : tests check_96d0ed89e8f3_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第三十六条（节选）　集体协商双方订立女职工权益保护专项集体合同的，主要包括以下内容：（一）女职工禁忌从事的劳动；（二）女职工的教育和培训；
列举前两项归类核对
-/
def check_eb6d09f35f2d_36 : Rule :=
  ⟨"集体协商双方订立女职工权益保护专项集体合同的，主要包括以下内容", .member, "女职工禁忌从事的劳动", "女职工的教育和培训"⟩
theorem rule_eb6d09f35f2d_36 (e : Evidence) (i : Position) :
    review check_eb6d09f35f2d_36 e i = .listed ↔
    e.applies check_eb6d09f35f2d_36 i (words check_eb6d09f35f2d_36 i) = .yes ∧
    e.fact check_eb6d09f35f2d_36 i (words check_eb6d09f35f2d_36 i) = .yes :=
  positive_iff check_eb6d09f35f2d_36 e i
example : tests check_eb6d09f35f2d_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第四十七条（节选）　集体协商和订立集体合同发生的争议包括：（一）对协商代表资格有异议的；（二）对集体合同约定的劳动条件、劳动报酬等标准有异议的；
列举前两项归类核对
-/
def check_eb6d09f35f2d_47 : Rule :=
  ⟨"集体协商和订立集体合同发生的争议包括", .member, "对协商代表资格有异议的", "对集体合同约定的劳动条件、劳动报酬等标准有异议的"⟩
theorem rule_eb6d09f35f2d_47 (e : Evidence) (i : Position) :
    review check_eb6d09f35f2d_47 e i = .listed ↔
    e.applies check_eb6d09f35f2d_47 i (words check_eb6d09f35f2d_47 i) = .yes ∧
    e.fact check_eb6d09f35f2d_47 i (words check_eb6d09f35f2d_47 i) = .yes :=
  positive_iff check_eb6d09f35f2d_47 e i
example : tests check_eb6d09f35f2d_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第二十九条（节选）　市、区县（自治县）人大常委会预算调整方案的审查包括下列重点内容：（一）调整的理由和依据；（二）调整的项目、数额；
列举前两项归类核对
-/
def check_cba3fcc5f6a4_29 : Rule :=
  ⟨"市、区县（自治县）人大常委会预算调整方案的审查包括下列重点内容", .member, "调整的理由和依据", "调整的项目、数额"⟩
theorem rule_cba3fcc5f6a4_29 (e : Evidence) (i : Position) :
    review check_cba3fcc5f6a4_29 e i = .listed ↔
    e.applies check_cba3fcc5f6a4_29 i (words check_cba3fcc5f6a4_29 i) = .yes ∧
    e.fact check_cba3fcc5f6a4_29 i (words check_cba3fcc5f6a4_29 i) = .yes :=
  positive_iff check_cba3fcc5f6a4_29 e i
example : tests check_cba3fcc5f6a4_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
