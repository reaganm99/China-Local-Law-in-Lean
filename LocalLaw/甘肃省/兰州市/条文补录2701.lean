import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第三条（节选）　养老服务事业发展应当与经济社会发展水平相适应，
适应关系核对
-/
def check_e0f019f0edb5_3 : Rule := ⟨"养老服务事业发展", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_e0f019f0edb5_3 (e : Evidence) :
    review check_e0f019f0edb5_3 e = .met ↔ fulfilled check_e0f019f0edb5_3 e :=
  met_iff check_e0f019f0edb5_3 e
example : tests check_e0f019f0edb5_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第十五条（节选）　市、县（区）南北两山绿化主管部门和绿化承包者，应当按照各自职责和承包合同约定，建立责任管理制度，
遵照依据核对
-/
def check_c7b9dc5af577_15 : Rule := ⟨"市、县（区）南北两山绿化主管部门和绿化承包者，", .source, "按照", "各自职责和承包合同约定", "建立责任管理制度"⟩
theorem rule_c7b9dc5af577_15 (e : Evidence) :
    review check_c7b9dc5af577_15 e = .met ↔ fulfilled check_c7b9dc5af577_15 e :=
  met_iff check_c7b9dc5af577_15 e
example : tests check_c7b9dc5af577_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第二十七条（节选）　市、县（区）南北两山绿化主管部门和水务主管部门，应当依照林木生长需求统筹安排用水计划，定期适量灌水，
遵照依据核对
-/
def check_c7b9dc5af577_27 : Rule := ⟨"市、县（区）南北两山绿化主管部门和水务主管部门，", .source, "依照", "林木生长需求统筹安排用水计划", "定期适量灌水"⟩
theorem rule_c7b9dc5af577_27 (e : Evidence) :
    review check_c7b9dc5af577_27 e = .met ↔ fulfilled check_c7b9dc5af577_27 e :=
  met_iff check_c7b9dc5af577_27 e
example : tests check_c7b9dc5af577_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第十一条（节选）　市、县（区）人民政府应急管理部门应当根据国民经济和社会发展规划和城市安全风险管控需要，组织编制应急体系建设规划，
遵照依据核对
-/
def check_8329ec8dcfcf_11 : Rule := ⟨"市、县（区）人民政府应急管理部门", .source, "根据", "国民经济和社会发展规划和城市安全风险管控需要", "组织编制应急体系建设规划"⟩
theorem rule_8329ec8dcfcf_11 (e : Evidence) :
    review check_8329ec8dcfcf_11 e = .met ↔ fulfilled check_8329ec8dcfcf_11 e :=
  met_iff check_8329ec8dcfcf_11 e
example : tests check_8329ec8dcfcf_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第二十六条（节选）　车站、码头、商厦、影剧院、公园等人流集中场所的管理单位应当按规定标准设置对外开放的公共厕所和垃圾容器、废物箱等公共卫生设施；
遵照依据核对
-/
def check_1fa8fa7fea79_26 : Rule := ⟨"车站、码头、商厦、影剧院、公园等人流集中场所的管理单位", .source, "按", "规定标准", "设置对外开放的公共厕所和垃圾容器、废物箱等公共卫生设施"⟩
theorem rule_1fa8fa7fea79_26 (e : Evidence) :
    review check_1fa8fa7fea79_26 e = .met ↔ fulfilled check_1fa8fa7fea79_26 e :=
  met_iff check_1fa8fa7fea79_26 e
example : tests check_1fa8fa7fea79_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第十二条（节选）　用水单位应当按照规定安装计量水表；
遵照依据核对
-/
def check_56c3efcd5cb8_12 : Rule := ⟨"用水单位", .source, "按照", "规定", "安装计量水表"⟩
theorem rule_56c3efcd5cb8_12 (e : Evidence) :
    review check_56c3efcd5cb8_12 e = .met ↔ fulfilled check_56c3efcd5cb8_12 e :=
  met_iff check_56c3efcd5cb8_12 e
example : tests check_56c3efcd5cb8_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第三十九条（节选）　储油储气库、加油加气站、原油成品油码头、原油成品油运输船舶和油罐车、气罐车等，应当按照国家有关规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_50618bb65177_39 : Rule := ⟨"储油储气库、加油加气站、原油成品油码头、原油成品油运输船舶和油罐车、气罐车等，", .source, "按照", "国家有关规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_50618bb65177_39 (e : Evidence) :
    review check_50618bb65177_39 e = .met ↔ fulfilled check_50618bb65177_39 e :=
  met_iff check_50618bb65177_39 e
example : tests check_50618bb65177_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第四十条（节选）　工业生产企业应当采取密闭、围挡、遮盖、清扫、洒水等措施，减少内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放。
明示途径核对
-/
def check_50618bb65177_40 : Rule := ⟨"工业生产企业", .means, "采取", "密闭、围挡、遮盖、清扫、洒水等措施", "减少内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放"⟩
theorem rule_50618bb65177_40 (e : Evidence) :
    review check_50618bb65177_40 e = .met ↔ fulfilled check_50618bb65177_40 e :=
  met_iff check_50618bb65177_40 e
example : tests check_50618bb65177_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第五十五条（节选）　城市及周边道路保洁作业应当按照清扫保洁作业标准和错峰作业要求，实行机械化清扫清洗为主、人工清扫保洁为辅的作业方式，
遵照依据核对
-/
def check_50618bb65177_55 : Rule := ⟨"城市及周边道路保洁作业", .source, "按照", "清扫保洁作业标准和错峰作业要求", "实行机械化清扫清洗为主、人工清扫保洁为辅的作业方式"⟩
theorem rule_50618bb65177_55 (e : Evidence) :
    review check_50618bb65177_55 e = .met ↔ fulfilled check_50618bb65177_55 e :=
  met_iff check_50618bb65177_55 e
example : tests check_50618bb65177_55 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第六十一条（节选）　预警信息发布后，市、县（区）人民政府及其有关部门应当通过电视、广播、网络、短信等途径告知公众采取健康防护措施，
明示途径核对
-/
def check_50618bb65177_61 : Rule := ⟨"预警信息发布后，市、县（区）人民政府及其有关部门", .means, "通过", "电视、广播、网络、短信等途径", "告知公众采取健康防护措施"⟩
theorem rule_50618bb65177_61 (e : Evidence) :
    review check_50618bb65177_61 e = .met ↔ fulfilled check_50618bb65177_61 e :=
  met_iff check_50618bb65177_61 e
example : tests check_50618bb65177_61 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第十三条（节选）　市、县（区）市政设施行政主管部门应当根据市政设施专项规划制定年度建设计划，报同级人民政府批准后组织实施。
遵照依据核对
-/
def check_2d08586e9de8_13 : Rule := ⟨"市、县（区）市政设施行政主管部门", .source, "根据", "市政设施专项规划制定年度建设计划", "报同级人民政府批准后组织实施"⟩
theorem rule_2d08586e9de8_13 (e : Evidence) :
    review check_2d08586e9de8_13 e = .met ↔ fulfilled check_2d08586e9de8_13 e :=
  met_iff check_2d08586e9de8_13 e
example : tests check_2d08586e9de8_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第二十三条（节选）　河道治理与利用应当按照批准的规划进行，
遵照依据核对
-/
def check_f772148ff8c2_23 : Rule := ⟨"河道治理与利用", .source, "按照", "批准的规划", "进行"⟩
theorem rule_f772148ff8c2_23 (e : Evidence) :
    review check_f772148ff8c2_23 e = .met ↔ fulfilled check_f772148ff8c2_23 e :=
  met_iff check_f772148ff8c2_23 e
example : tests check_f772148ff8c2_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第十三条（节选）　市、县（区）人民政府应当根据爱国卫生工作需要，为爱卫办配备与其工作任务相适应的工作人员。
遵照依据核对
-/
def check_8633607682b5_13 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "爱国卫生工作需要", "为爱卫办配备与其工作任务相适应的工作人员"⟩
theorem rule_8633607682b5_13 (e : Evidence) :
    review check_8633607682b5_13 e = .met ↔ fulfilled check_8633607682b5_13 e :=
  met_iff check_8633607682b5_13 e
example : tests check_8633607682b5_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第二十二条（节选）　国家机关、企业事业单位和其他组织应当根据爱国卫生工作相关标准，搞好本单位的爱国卫生工作和卫生创建活动。
遵照依据核对
-/
def check_8633607682b5_22 : Rule := ⟨"国家机关、企业事业单位和其他组织", .source, "根据", "爱国卫生工作相关标准", "搞好本单位的爱国卫生工作和卫生创建活动"⟩
theorem rule_8633607682b5_22 (e : Evidence) :
    review check_8633607682b5_22 e = .met ↔ fulfilled check_8633607682b5_22 e :=
  met_iff check_8633607682b5_22 e
example : tests check_8633607682b5_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第三十一条（节选）　各类公共场所应当采取多种形式，开展健康教育与健康促进活动。
明示途径核对
-/
def check_8633607682b5_31 : Rule := ⟨"各类公共场所", .means, "采取", "多种形式", "开展健康教育与健康促进活动"⟩
theorem rule_8633607682b5_31 (e : Evidence) :
    review check_8633607682b5_31 e = .met ↔ fulfilled check_8633607682b5_31 e :=
  met_iff check_8633607682b5_31 e
example : tests check_8633607682b5_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第六十一条（节选）　业主、物业使用人在使用物业时应当依照有利于使用安全、团结互助和公平合理的原则，正确处理用水、排水、通行、通风、采光、管线铺设和建筑维修、有害物质排放等方面的相邻关系。
遵照依据核对
-/
def check_1688784fbd3c_61 : Rule := ⟨"业主、物业使用人在使用物业时", .source, "依照", "有利于使用安全、团结互助和公平合理的原则", "正确处理用水、排水、通行、通风、采光、管线铺设和建筑维修、有害物质排放等方面的相邻关系"⟩
theorem rule_1688784fbd3c_61 (e : Evidence) :
    review check_1688784fbd3c_61 e = .met ↔ fulfilled check_1688784fbd3c_61 e :=
  met_iff check_1688784fbd3c_61 e
example : tests check_1688784fbd3c_61 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第三十三条（节选）　轨道交通票价应当与本市其他公共交通的票价相协调。
协调关系核对
-/
def check_2472ad7ec116_33 : Rule := ⟨"轨道交通票价", .relation, "与", "本市其他公共交通的票价", "相协调"⟩
theorem rule_2472ad7ec116_33 (e : Evidence) :
    review check_2472ad7ec116_33 e = .met ↔ fulfilled check_2472ad7ec116_33 e :=
  met_iff check_2472ad7ec116_33 e
example : tests check_2472ad7ec116_33 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第二十七条（节选）　市、县（区）人民政府及其有关部门应当通过新建、改造、提升等方式，建设具有黄河文化特色的文物建筑美育空间和休闲街区、旅游景区、村镇、文化展示中心等，
明示途径核对
-/
def check_e5b7f3e671d2_27 : Rule := ⟨"市、县（区）人民政府及其有关部门", .means, "通过", "新建、改造、提升等方式", "建设具有黄河文化特色的文物建筑美育空间和休闲街区、旅游景区、村镇、文化展示中心等"⟩
theorem rule_e5b7f3e671d2_27 (e : Evidence) :
    review check_e5b7f3e671d2_27 e = .met ↔ fulfilled check_e5b7f3e671d2_27 e :=
  met_iff check_e5b7f3e671d2_27 e
example : tests check_e5b7f3e671d2_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
