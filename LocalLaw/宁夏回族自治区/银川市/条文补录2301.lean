import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第三十二条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_008ac7551bd8_32 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_008ac7551bd8_32 (e : Evidence) :
    review check_008ac7551bd8_32 e = .met ↔ fulfilled check_008ac7551bd8_32 e :=
  met_iff check_008ac7551bd8_32 e
example : tests check_008ac7551bd8_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第七条（节选）　制定价格应当遵循利民惠民的原则，充分听取公众意见，动态调整并向社会公布。
并列公开核对
-/
def check_ed070bb04c60_7 : Rule := ⟨"制定价格", "遵循利民惠民的原则，充分听取公众意见，动态调整", .audience "向社会", "公布"⟩
theorem rule_ed070bb04c60_7 (e : Evidence) :
    review check_ed070bb04c60_7 e = .met ↔ fulfilled check_ed070bb04c60_7 e :=
  met_iff check_ed070bb04c60_7 e
example : tests check_ed070bb04c60_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二十一条（节选）　转让、出租历史建筑的，出让人、出租人应当将保护修缮要求告知受让人、承租人，在合同中约定保护及修缮义务，并报历史建筑所在地县（市）区自然资源主管部门备案。
并列行为核对
-/
def check_c0619fd4103b_21 : Rule := ⟨"转让、出租历史建筑的，出让人、出租人", "将保护修缮要求告知受让人、承租人，在合同中约定保护及修缮义务", .none, "报历史建筑所在地县（市）区自然资源主管部门备案"⟩
theorem rule_c0619fd4103b_21 (e : Evidence) :
    review check_c0619fd4103b_21 e = .met ↔ fulfilled check_c0619fd4103b_21 e :=
  met_iff check_c0619fd4103b_21 e
example : tests check_c0619fd4103b_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第七条（节选）　从事房地产开发经营业务的房地产开发企业应当依法取得房地产企业开发资质证书，并在规定的业务范围内从事房地产开发经营业务。
并列行为核对
-/
def check_1b968d79ad37_7 : Rule := ⟨"从事房地产开发经营业务的房地产开发企业", "依法取得房地产企业开发资质证书", .none, "在规定的业务范围内从事房地产开发经营业务"⟩
theorem rule_1b968d79ad37_7 (e : Evidence) :
    review check_1b968d79ad37_7 e = .met ↔ fulfilled check_1b968d79ad37_7 e :=
  met_iff check_1b968d79ad37_7 e
example : tests check_1b968d79ad37_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第十三条（节选）　市、县（市）区城市更新主管部门应当会同发展改革、财政、自然资源等部门，根据城市更新专项规划和片区策划方案，建立城市更新项目库，并实行动态调整。
并列行为核对
-/
def check_919a965d6b6f_13 : Rule := ⟨"市、县（市）区城市更新主管部门", "会同发展改革、财政、自然资源等部门，根据城市更新专项规划和片区策划方案，建立城市更新项目库", .none, "实行动态调整"⟩
theorem rule_919a965d6b6f_13 (e : Evidence) :
    review check_919a965d6b6f_13 e = .met ↔ fulfilled check_919a965d6b6f_13 e :=
  met_iff check_919a965d6b6f_13 e
example : tests check_919a965d6b6f_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第四十四条（节选）　市政设施养护、维修作业应当避开交通高峰时间，并在规定的期限内完工。
并列行为核对
-/
def check_bf4c1a855f11_44 : Rule := ⟨"市政设施养护、维修作业", "避开交通高峰时间", .none, "在规定的期限内完工"⟩
theorem rule_bf4c1a855f11_44 (e : Evidence) :
    review check_bf4c1a855f11_44 e = .met ↔ fulfilled check_bf4c1a855f11_44 e :=
  met_iff check_bf4c1a855f11_44 e
example : tests check_bf4c1a855f11_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第十条（节选）　从事建筑节能检测和建筑能源利用效率测评的机构，必须具备国家规定的相关资质及专业人员、检测设备等条件，在其资质许可的范围内从事建筑节能检测和建筑能源利用效率测评活动，并对其出具的检测结果负责。
并列行为核对
-/
def check_7a9044e63150_10 : Rule := ⟨"从事建筑节能检测和建筑能源利用效率测评的机构，", "具备国家规定的相关资质及专业人员、检测设备等条件，在其资质许可的范围内从事建筑节能检测和建筑能源利用效率测评活动", .none, "对其出具的检测结果负责"⟩
theorem rule_7a9044e63150_10 (e : Evidence) :
    review check_7a9044e63150_10 e = .met ↔ fulfilled check_7a9044e63150_10 e :=
  met_iff check_7a9044e63150_10 e
example : tests check_7a9044e63150_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第二十九条（节选）　新建居住建筑和有集中热水需求的医院、学校、宾馆等，建设单位应当采用太阳能热水系统与建筑一体化技术设计，并按照相关规定和技术标准配置太阳能热水系统。
并列行为核对
-/
def check_7a9044e63150_29 : Rule := ⟨"新建居住建筑和有集中热水需求的医院、学校、宾馆等，建设单位", "采用太阳能热水系统与建筑一体化技术设计", .none, "按照相关规定和技术标准配置太阳能热水系统"⟩
theorem rule_7a9044e63150_29 (e : Evidence) :
    review check_7a9044e63150_29 e = .met ↔ fulfilled check_7a9044e63150_29 e :=
  met_iff check_7a9044e63150_29 e
example : tests check_7a9044e63150_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第二十五条（节选）　旅游景区（点）的经营者，应当按照规定在旅游景区（点）内设置停车场、公共卫生间等服务设施，并加强管理。
并列行为核对
-/
def check_1f28022bcdd8_25 : Rule := ⟨"旅游景区（点）的经营者，", "按照规定在旅游景区（点）内设置停车场、公共卫生间等服务设施", .none, "加强管理"⟩
theorem rule_1f28022bcdd8_25 (e : Evidence) :
    review check_1f28022bcdd8_25 e = .met ↔ fulfilled check_1f28022bcdd8_25 e :=
  met_iff check_1f28022bcdd8_25 e
example : tests check_1f28022bcdd8_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当按照国家规定推行用水产品用水效率标识、节水认证管理，制定并组织实施节水器具推广补贴政策，
并列行为核对
-/
def check_7a952116babf_32 : Rule := ⟨"市、县（市、区）人民政府", "按照国家规定推行用水产品用水效率标识、节水认证管理，制定", .none, "组织实施节水器具推广补贴政策"⟩
theorem rule_7a952116babf_32 (e : Evidence) :
    review check_7a952116babf_32 e = .met ↔ fulfilled check_7a952116babf_32 e :=
  met_iff check_7a952116babf_32 e
example : tests check_7a952116babf_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第三十九条（节选）　开采已探明的矿泉水、地热水的，应当向所在地县（市、区）人民政府水行政主管部门提出取水许可申请，经初审后，报自治区人民政府水行政主管部门审批，并向自治区人民政府自然资源主管部门办理采矿许可证，
并列行为核对
-/
def check_7a952116babf_39 : Rule := ⟨"开采已探明的矿泉水、地热水的，", "向所在地县（市、区）人民政府水行政主管部门提出取水许可申请，经初审后，报自治区人民政府水行政主管部门审批", .none, "向自治区人民政府自然资源主管部门办理采矿许可证"⟩
theorem rule_7a952116babf_39 (e : Evidence) :
    review check_7a952116babf_39 e = .met ↔ fulfilled check_7a952116babf_39 e :=
  met_iff check_7a952116babf_39 e
example : tests check_7a952116babf_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
原文节选
第四条（节选）　县（区、市）人民政府和街道办事处应当在街巷、居民区等公共场所设置信息张贴栏，为发布信息者提供方便，并负责管理。
并列行为核对
-/
def check_c15825dd3461_4 : Rule := ⟨"县（区、市）人民政府和街道办事处", "在街巷、居民区等公共场所设置信息张贴栏，为发布信息者提供方便", .none, "负责管理"⟩
theorem rule_c15825dd3461_4 (e : Evidence) :
    review check_c15825dd3461_4 e = .met ↔ fulfilled check_c15825dd3461_4 e :=
  met_iff check_c15825dd3461_4 e
example : tests check_c15825dd3461_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第七条（节选）　建设单位在销售房屋前，应当根据建设用地规划许可证确定的红线图范围，结合物业共用设施设备、建筑物规模、社区建设等因素划分物业管理区域，并在房屋买卖合同中明示。
并列行为核对
-/
def check_c722dd296872_7 : Rule := ⟨"建设单位在销售房屋前，", "根据建设用地规划许可证确定的红线图范围，结合物业共用设施设备、建筑物规模、社区建设等因素划分物业管理区域", .none, "在房屋买卖合同中明示"⟩
theorem rule_c722dd296872_7 (e : Evidence) :
    review check_c722dd296872_7 e = .met ↔ fulfilled check_c722dd296872_7 e :=
  met_iff check_c722dd296872_7 e
example : tests check_c722dd296872_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第三十二条（节选）　从事生活垃圾收集、运输的企业应当配备相应的贮存设施设备，对不同种类的垃圾分类贮存，并在服务范围内，
并列行为核对
-/
def check_2ca310dfe2c6_32 : Rule := ⟨"从事生活垃圾收集、运输的企业", "配备相应的贮存设施设备，对不同种类的垃圾分类贮存", .none, "在服务范围内"⟩
theorem rule_2ca310dfe2c6_32 (e : Evidence) :
    review check_2ca310dfe2c6_32 e = .met ↔ fulfilled check_2ca310dfe2c6_32 e :=
  met_iff check_2ca310dfe2c6_32 e
example : tests check_2ca310dfe2c6_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第二十条（节选）　发生危及西夏陵安全的自然灾害、事故灾难、社会安全事件时，应当启动应急预案，采取处置措施，并按照规定报告市人民政府、属地人民政府。
并列行为核对
-/
def check_0214f6837fd9_20 : Rule := ⟨"发生危及西夏陵安全的自然灾害、事故灾难、社会安全事件时，", "启动应急预案，采取处置措施", .none, "按照规定报告市人民政府、属地人民政府"⟩
theorem rule_0214f6837fd9_20 (e : Evidence) :
    review check_0214f6837fd9_20 e = .met ↔ fulfilled check_0214f6837fd9_20 e :=
  met_iff check_0214f6837fd9_20 e
example : tests check_0214f6837fd9_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市防空地下室建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
原文节选
第十条（节选）　防空地下室工程应当按照市人防主管部门批准的建设规模、防护要求和使用效能进行设计，并符合国家规定的设计规范和设计标准。
并列行为核对
-/
def check_2057fc132fb9_10 : Rule := ⟨"防空地下室工程", "按照市人防主管部门批准的建设规模、防护要求和使用效能进行设计", .none, "符合国家规定的设计规范和设计标准"⟩
theorem rule_2057fc132fb9_10 (e : Evidence) :
    review check_2057fc132fb9_10 e = .met ↔ fulfilled check_2057fc132fb9_10 e :=
  met_iff check_2057fc132fb9_10 e
example : tests check_2057fc132fb9_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第二十九条（节选）　市、县（市、区）卫生健康主管部门、银川市紧急救援中心和急救网络医院应当设置投诉举报电话并向公众公布，
并列公开核对
-/
def check_ce036b029e1f_29 : Rule := ⟨"市、县（市、区）卫生健康主管部门、银川市紧急救援中心和急救网络医院", "设置投诉举报电话", .audience "向公众", "公布"⟩
theorem rule_ce036b029e1f_29 (e : Evidence) :
    review check_ce036b029e1f_29 e = .met ↔ fulfilled check_ce036b029e1f_29 e :=
  met_iff check_ce036b029e1f_29 e
example : tests check_ce036b029e1f_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
