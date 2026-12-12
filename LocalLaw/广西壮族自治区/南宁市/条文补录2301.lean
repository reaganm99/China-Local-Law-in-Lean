import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第三十三条（节选）　道路停车位应当根据有关技术规范和标准设置停车标志、标线、公示牌，并确保设施整洁、完好。
并列行为核对
-/
def check_22daafd5699d_33 : Rule := ⟨"道路停车位", "根据有关技术规范和标准设置停车标志、标线、公示牌", .none, "确保设施整洁、完好"⟩
theorem rule_22daafd5699d_33 (e : Evidence) :
    review check_22daafd5699d_33 e = .met ↔ fulfilled check_22daafd5699d_33 e :=
  met_iff check_22daafd5699d_33 e
example : tests check_22daafd5699d_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第十条（节选）　市、县（市、区）人民政府应当坚持可持续开发利用原则，按照全域旅游发展要求，组织编制全域旅游发展规划，并向社会公布。
并列公开核对
-/
def check_3a54d505a63c_10 : Rule := ⟨"市、县（市、区）人民政府", "坚持可持续开发利用原则，按照全域旅游发展要求，组织编制全域旅游发展规划", .audience "向社会", "公布"⟩
theorem rule_3a54d505a63c_10 (e : Evidence) :
    review check_3a54d505a63c_10 e = .met ↔ fulfilled check_3a54d505a63c_10 e :=
  met_iff check_3a54d505a63c_10 e
example : tests check_3a54d505a63c_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第三十六条（节选）　公园内的游乐项目应当按规定经有关部门检验合格，并配备完备的营救装备和急救物品。
并列行为核对
-/
def check_53f630ee850d_36 : Rule := ⟨"公园内的游乐项目", "按规定经有关部门检验合格", .none, "配备完备的营救装备和急救物品"⟩
theorem rule_53f630ee850d_36 (e : Evidence) :
    review check_53f630ee850d_36 e = .met ↔ fulfilled check_53f630ee850d_36 e :=
  met_iff check_53f630ee850d_36 e
example : tests check_53f630ee850d_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第十三条（节选）　集中连片的公益林林地造林、培育、林分改造和森林保护等工程项目的规划、设计、施工应当按有关规定实行招标投标，并委托有相应资质的单位实施监理。
并列行为核对
-/
def check_849f0217b32c_13 : Rule := ⟨"集中连片的公益林林地造林、培育、林分改造和森林保护等工程项目的规划、设计、施工", "按有关规定实行招标投标", .none, "委托有相应资质的单位实施监理"⟩
theorem rule_849f0217b32c_13 (e : Evidence) :
    review check_849f0217b32c_13 e = .met ↔ fulfilled check_849f0217b32c_13 e :=
  met_iff check_849f0217b32c_13 e
example : tests check_849f0217b32c_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第三十七条（节选）　价格主管部门应当会同交通运输主管部门，综合巡游车行业定位、营运成本、交通状况、服务质量等因素，制定巡游车运价，并建立巡游车运价动态调整机制。
并列行为核对
-/
def check_402b60b11e76_37 : Rule := ⟨"价格主管部门", "会同交通运输主管部门，综合巡游车行业定位、营运成本、交通状况、服务质量等因素，制定巡游车运价", .none, "建立巡游车运价动态调整机制"⟩
theorem rule_402b60b11e76_37 (e : Evidence) :
    review check_402b60b11e76_37 e = .met ↔ fulfilled check_402b60b11e76_37 e :=
  met_iff check_402b60b11e76_37 e
example : tests check_402b60b11e76_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第四十条（节选）　机场、火车站等交通枢纽所有者、经营者、管理者应当设置网约车停靠区域，方便网约车上下客使用，并维护现场秩序。
并列行为核对
-/
def check_402b60b11e76_40 : Rule := ⟨"机场、火车站等交通枢纽所有者、经营者、管理者", "设置网约车停靠区域，方便网约车上下客使用", .none, "维护现场秩序"⟩
theorem rule_402b60b11e76_40 (e : Evidence) :
    review check_402b60b11e76_40 e = .met ↔ fulfilled check_402b60b11e76_40 e :=
  met_iff check_402b60b11e76_40 e
example : tests check_402b60b11e76_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第十条（节选）　有关主管部门应当建立健全影响城乡容貌和环境卫生行为的监督举报制度，设立并公布举报信箱、投诉电话和其他联系方式，
并列行为核对
-/
def check_51533e75f860_10 : Rule := ⟨"有关主管部门", "建立健全影响城乡容貌和环境卫生行为的监督举报制度，设立", .none, "公布举报信箱、投诉电话和其他联系方式"⟩
theorem rule_51533e75f860_10 (e : Evidence) :
    review check_51533e75f860_10 e = .met ↔ fulfilled check_51533e75f860_10 e :=
  met_iff check_51533e75f860_10 e
example : tests check_51533e75f860_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第三十六条（节选）　生活垃圾应当按照有关规定分类收集，定时、定点运送，并做到日产日清。
并列行为核对
-/
def check_51533e75f860_36 : Rule := ⟨"生活垃圾", "按照有关规定分类收集，定时、定点运送", .none, "做到日产日清"⟩
theorem rule_51533e75f860_36 (e : Evidence) :
    review check_51533e75f860_36 e = .met ↔ fulfilled check_51533e75f860_36 e :=
  met_iff check_51533e75f860_36 e
example : tests check_51533e75f860_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第四十七条（节选）　市、县（区）城乡容貌环境卫生行政主管部门应当会同规划、发展改革、环保、卫生等部门，制定环境卫生设施专项规划，并在年度城市建设计划中予以安排。
并列行为核对
-/
def check_51533e75f860_47 : Rule := ⟨"市、县（区）城乡容貌环境卫生行政主管部门", "会同规划、发展改革、环保、卫生等部门，制定环境卫生设施专项规划", .none, "在年度城市建设计划中予以安排"⟩
theorem rule_51533e75f860_47 (e : Evidence) :
    review check_51533e75f860_47 e = .met ↔ fulfilled check_51533e75f860_47 e :=
  met_iff check_51533e75f860_47 e
example : tests check_51533e75f860_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第十条（节选）　编制城市轨道交通规划应当征求相关县（区）人民政府、开发区管委会、沿线有关单位和社会公众的意见，并组织专家论证。
并列行为核对
-/
def check_809b243de5be_10 : Rule := ⟨"编制城市轨道交通规划", "征求相关县（区）人民政府、开发区管委会、沿线有关单位和社会公众的意见", .none, "组织专家论证"⟩
theorem rule_809b243de5be_10 (e : Evidence) :
    review check_809b243de5be_10 e = .met ↔ fulfilled check_809b243de5be_10 e :=
  met_iff check_809b243de5be_10 e
example : tests check_809b243de5be_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第十六条（节选）　从事美容美发、洗车、汽车修理、加油站、屠宰场、农贸市场等经营项目以及建设项目施工的排水单位和个人，应当按照相关技术规范建设相应的隔油池、毛发收集池、沉砂池等预处理设施，并定期清疏，
并列时效核对
-/
def check_67da9d6cf326_16 : Rule := ⟨"从事美容美发、洗车、汽车修理、加油站、屠宰场、农贸市场等经营项目以及建设项目施工的排水单位和个人，", "按照相关技术规范建设相应的隔油池、毛发收集池、沉砂池等预处理设施", .timing "定期", "清疏"⟩
theorem rule_67da9d6cf326_16 (e : Evidence) :
    review check_67da9d6cf326_16 e = .met ↔ fulfilled check_67da9d6cf326_16 e :=
  met_iff check_67da9d6cf326_16 e
example : tests check_67da9d6cf326_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第三十条（节选）　进入旅游景区（点）的机动车辆，应当按照指定线路行驶，并在规定地点停放。
并列行为核对
-/
def check_594d0714b7a3_30 : Rule := ⟨"进入旅游景区（点）的机动车辆，", "按照指定线路行驶", .none, "在规定地点停放"⟩
theorem rule_594d0714b7a3_30 (e : Evidence) :
    review check_594d0714b7a3_30 e = .met ↔ fulfilled check_594d0714b7a3_30 e :=
  met_iff check_594d0714b7a3_30 e
example : tests check_594d0714b7a3_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第十五条（节选）　湿地公园内的配套服务设施、服务网点应当统一规划、合理布局、规范设置，并符合生态环境保护的要求。
并列行为核对
-/
def check_73f5c7c48a90_15 : Rule := ⟨"湿地公园内的配套服务设施、服务网点", "统一规划、合理布局、规范设置", .none, "符合生态环境保护的要求"⟩
theorem rule_73f5c7c48a90_15 (e : Evidence) :
    review check_73f5c7c48a90_15 e = .met ↔ fulfilled check_73f5c7c48a90_15 e :=
  met_iff check_73f5c7c48a90_15 e
example : tests check_73f5c7c48a90_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第三十六条（节选）　任何单位或个人在损坏道路照明设施后，应当保护事故现场，并立即通知市政照明设施管理部门进行处理，
并列时效核对
-/
def check_8307063fe04e_36 : Rule := ⟨"任何单位或个人在损坏道路照明设施后，", "保护事故现场", .timing "立即", "通知市政照明设施管理部门进行处理"⟩
theorem rule_8307063fe04e_36 (e : Evidence) :
    review check_8307063fe04e_36 e = .met ↔ fulfilled check_8307063fe04e_36 e :=
  met_iff check_8307063fe04e_36 e
example : tests check_8307063fe04e_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第十五条（节选）　城市园林绿化作业应当符合有关扬尘污染防治规范，并按照规定采取有效的吸尘、降尘及防尘措施，
并列行为核对
-/
def check_24ad716a342c_15 : Rule := ⟨"城市园林绿化作业", "符合有关扬尘污染防治规范", .none, "按照规定采取有效的吸尘、降尘及防尘措施"⟩
theorem rule_24ad716a342c_15 (e : Evidence) :
    review check_24ad716a342c_15 e = .met ↔ fulfilled check_24ad716a342c_15 e :=
  met_iff check_24ad716a342c_15 e
example : tests check_24ad716a342c_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第八条（节选）　电动自行车销售者应当向消费者提供产品合格证和购车发票，并在发票中载明所销售的电动自行车的品牌、型号、整车编码、电动机编码。
并列行为核对
-/
def check_35a80e532b79_8 : Rule := ⟨"电动自行车销售者", "向消费者提供产品合格证和购车发票", .none, "在发票中载明所销售的电动自行车的品牌、型号、整车编码、电动机编码"⟩
theorem rule_35a80e532b79_8 (e : Evidence) :
    review check_35a80e532b79_8 e = .met ↔ fulfilled check_35a80e532b79_8 e :=
  met_iff check_35a80e532b79_8 e
example : tests check_35a80e532b79_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第二十八条（节选）　可能发生水污染事故的企业事业单位，应当依法制定本单位的水污染事故应急预案，并报所在地环境保护行政主管部门备案。
并列行为核对
-/
def check_04302eb74247_28 : Rule := ⟨"可能发生水污染事故的企业事业单位，", "依法制定本单位的水污染事故应急预案", .none, "报所在地环境保护行政主管部门备案"⟩
theorem rule_04302eb74247_28 (e : Evidence) :
    review check_04302eb74247_28 e = .met ↔ fulfilled check_04302eb74247_28 e :=
  met_iff check_04302eb74247_28 e
example : tests check_04302eb74247_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第二十三条（节选）　经济技术开发区的企业应当依法设置会计账簿，并向管理委员会报送会计报表和统计报表，
并列行为核对
-/
def check_be165f0c0486_23 : Rule := ⟨"经济技术开发区的企业", "依法设置会计账簿", .none, "向管理委员会报送会计报表和统计报表"⟩
theorem rule_be165f0c0486_23 (e : Evidence) :
    review check_be165f0c0486_23 e = .met ↔ fulfilled check_be165f0c0486_23 e :=
  met_iff check_be165f0c0486_23 e
example : tests check_be165f0c0486_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第二十六条（节选）　经济技术开发区内的企业终止，应当依法进行清算，并办理有关注销登记手续。
并列行为核对
-/
def check_be165f0c0486_26 : Rule := ⟨"经济技术开发区内的企业终止，", "依法进行清算", .none, "办理有关注销登记手续"⟩
theorem rule_be165f0c0486_26 (e : Evidence) :
    review check_be165f0c0486_26 e = .met ↔ fulfilled check_be165f0c0486_26 e :=
  met_iff check_be165f0c0486_26 e
example : tests check_be165f0c0486_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
