import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第二十五条（节选）　投资者在开发区内投资享受下列优惠：（一）民族区域自治政策；（二）西部大开发政策；
按引导语核对前两项的归属
-/
def check_da0d7566ae59_25 : Rule :=
  ⟨"投资者在开发区内投资享受下列优惠", .member, "民族区域自治政策", "西部大开发政策"⟩
theorem rule_da0d7566ae59_25 (e : Evidence) (i : Position) :
    review check_da0d7566ae59_25 e i = .listed ↔
    e.applies check_da0d7566ae59_25 i (words check_da0d7566ae59_25 i) = .yes ∧
    e.fact check_da0d7566ae59_25 i (words check_da0d7566ae59_25 i) = .yes :=
  positive_iff check_da0d7566ae59_25 e i
example : tests check_da0d7566ae59_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第二十四条（节选）　公益林专项资金应当用于下列支出：（一）公益林规划、区划、界定；（二）公益林林地造林、公益林护林基础设施建设；
按引导语核对前两项的归属
-/
def check_849f0217b32c_24 : Rule :=
  ⟨"公益林专项资金应当用于下列支出", .member, "公益林规划、区划、界定", "公益林林地造林、公益林护林基础设施建设"⟩
theorem rule_849f0217b32c_24 (e : Evidence) (i : Position) :
    review check_849f0217b32c_24 e i = .listed ↔
    e.applies check_849f0217b32c_24 i (words check_849f0217b32c_24 i) = .yes ∧
    e.fact check_849f0217b32c_24 i (words check_849f0217b32c_24 i) = .yes :=
  positive_iff check_849f0217b32c_24 e i
example : tests check_849f0217b32c_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第十六条（节选）　市场开办者应当建立健全农贸市场经营服务、诚信经营、投诉处理等制度，履行下列市场经营秩序管理责任：（一）按照农贸市场建设规范对经营区域进行合理布局、划分；（二）对农贸市场内道路、通风采光、给排水、用电等设施设备进行维修、维护，确保设施设备完好有效；
按引导语核对前两项义务
-/
def check_2a2244430007_16 : Rule :=
  ⟨"市场开办者应当建立健全农贸市场经营服务、诚信经营、投诉处理等制度，履行下列市场经营秩序管理责任", .must, "按照农贸市场建设规范对经营区域进行合理布局、划分", "对农贸市场内道路、通风采光、给排水、用电等设施设备进行维修、维护，确保设施设备完好有效"⟩
theorem rule_2a2244430007_16 (e : Evidence) (i : Position) :
    review check_2a2244430007_16 e i = .fulfilled ↔
    e.applies check_2a2244430007_16 i (words check_2a2244430007_16 i) = .yes ∧
    e.fact check_2a2244430007_16 i (words check_2a2244430007_16 i) = .yes :=
  positive_iff check_2a2244430007_16 e i
example : tests check_2a2244430007_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第三十九条（节选）　网约车企业应当加强安全管理，遵守以下规定：（一）实时录入网约车企业、车辆、驾驶员相关许可信息；（二）将网约车平台相关静态信息以及订单信息、经营信息、定位信息、服务质量信息等营运数据，实时传输至市交通运输主管部门的行业监管平台；
按引导语核对前两项义务
-/
def check_402b60b11e76_39 : Rule :=
  ⟨"网约车企业应当加强安全管理，遵守以下规定", .must, "实时录入网约车企业、车辆、驾驶员相关许可信息", "将网约车平台相关静态信息以及订单信息、经营信息、定位信息、服务质量信息等营运数据，实时传输至市交通运输主管部门的行业监管平台"⟩
theorem rule_402b60b11e76_39 (e : Evidence) (i : Position) :
    review check_402b60b11e76_39 e i = .fulfilled ↔
    e.applies check_402b60b11e76_39 i (words check_402b60b11e76_39 i) = .yes ∧
    e.fact check_402b60b11e76_39 i (words check_402b60b11e76_39 i) = .yes :=
  positive_iff check_402b60b11e76_39 e i
example : tests check_402b60b11e76_39 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第五十七条（节选）　本条例下列用语的含义：（一）异地经营，是指巡游车、网约车超出批准的经营区域经营，起讫点均不在许可的经营区域内。（二）拒载，是指巡游车驾驶员所驾驶的车辆开启空车待租标志灯后，遇乘客扬招，停车问询目的地后不载客，在停靠站或者路边待租时拒绝载客；巡游车、网约车在尚未到达乘客指定的目的地之前，无正当理由中断或者停止营运；巡游车、网约车接受电话或者网约车平台的服务预约后，未按照承诺营运等行为。
按引导语核对前两项的归属
-/
def check_402b60b11e76_57 : Rule :=
  ⟨"本条例下列用语的含义", .member, "异地经营，是指巡游车、网约车超出批准的经营区域经营，起讫点均不在许可的经营区域内", "拒载，是指巡游车驾驶员所驾驶的车辆开启空车待租标志灯后，遇乘客扬招，停车问询目的地后不载客，在停靠站或者路边待租时拒绝载客；巡游车、网约车在尚未到达乘客指定的目的地之前，无正当理由中断或者停止营运；巡游车、网约车接受电话或者网约车平台的服务预约后，未按照承诺营运等行为"⟩
theorem rule_402b60b11e76_57 (e : Evidence) (i : Position) :
    review check_402b60b11e76_57 e i = .listed ↔
    e.applies check_402b60b11e76_57 i (words check_402b60b11e76_57 i) = .yes ∧
    e.fact check_402b60b11e76_57 i (words check_402b60b11e76_57 i) = .yes :=
  positive_iff check_402b60b11e76_57 e i
example : tests check_402b60b11e76_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第二十二条（节选）　在历史文化街区保护范围内禁止进行下列活动：（一）大拆大建、拆真建假或者无序开发等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_341b2698eb44_22 : Rule :=
  ⟨"在历史文化街区保护范围内禁止进行下列活动", .ban, "大拆大建、拆真建假或者无序开发等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_341b2698eb44_22 (e : Evidence) (i : Position) :
    review check_341b2698eb44_22 e i = .prohibited ↔
    e.applies check_341b2698eb44_22 i (words check_341b2698eb44_22 i) = .yes ∧
    e.fact check_341b2698eb44_22 i (words check_341b2698eb44_22 i) = .yes :=
  positive_iff check_341b2698eb44_22 e i
example : tests check_341b2698eb44_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第二十八条（节选）　历史建筑保护责任人按照下列规定确定：（一）国有历史建筑，其管理人为保护责任人。（二）非国有历史建筑，其所有权人或者管理人为保护责任人；所有权人和管理人不能确定的，其实际使用人为保护责任人。
按引导语核对前两项的归属
-/
def check_341b2698eb44_28 : Rule :=
  ⟨"历史建筑保护责任人按照下列规定确定", .member, "国有历史建筑，其管理人为保护责任人", "非国有历史建筑，其所有权人或者管理人为保护责任人；所有权人和管理人不能确定的，其实际使用人为保护责任人"⟩
theorem rule_341b2698eb44_28 (e : Evidence) (i : Position) :
    review check_341b2698eb44_28 e i = .listed ↔
    e.applies check_341b2698eb44_28 i (words check_341b2698eb44_28 i) = .yes ∧
    e.fact check_341b2698eb44_28 i (words check_341b2698eb44_28 i) = .yes :=
  positive_iff check_341b2698eb44_28 e i
example : tests check_341b2698eb44_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第十五条（节选）　下列情形除外：（一）根据国家标准或者规范无法入廊的；（二）管廊空间满负荷无法继续容纳的；
按引导语核对前两项的归属
-/
def check_a61a62e2ed06_15 : Rule :=
  ⟨"下列情形除外", .member, "根据国家标准或者规范无法入廊的", "管廊空间满负荷无法继续容纳的"⟩
theorem rule_a61a62e2ed06_15 (e : Evidence) (i : Position) :
    review check_a61a62e2ed06_15 e i = .listed ↔
    e.applies check_a61a62e2ed06_15 i (words check_a61a62e2ed06_15 i) = .yes ∧
    e.fact check_a61a62e2ed06_15 i (words check_a61a62e2ed06_15 i) = .yes :=
  positive_iff check_a61a62e2ed06_15 e i
example : tests check_a61a62e2ed06_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第五十条（节选）　本条例下列用语的含义：（一）大明山国家级自然保护区，前身是1958年成立的大明山林场，1981年经自治区人民政府批准建立保护区，2002年经国务院批准建立森林生态系统类型的国家级自然保护区，总面积为16994公顷，以保护多样性山地森林生态系统以及珍稀濒危特有动植物资源为主要保护对象。（二）龙山自治区级自然保护区，2003年经自治区人民政府批准建立森林生态系统类型的自治区级自然保护区，总面积10749公顷，包括大明山片区（8342公顷）和东红湿地片区（2407公顷），以猕猴和珍贵药用植物等野生动植物及石灰岩生态系统为主要保护对象。
按引导语核对前两项的归属
-/
def check_594d0714b7a3_50 : Rule :=
  ⟨"本条例下列用语的含义", .member, "大明山国家级自然保护区，前身是1958年成立的大明山林场，1981年经自治区人民政府批准建立保护区，2002年经国务院批准建立森林生态系统类型的国家级自然保护区，总面积为16994公顷，以保护多样性山地森林生态系统以及珍稀濒危特有动植物资源为主要保护对象", "龙山自治区级自然保护区，2003年经自治区人民政府批准建立森林生态系统类型的自治区级自然保护区，总面积10749公顷，包括大明山片区（8342公顷）和东红湿地片区（2407公顷），以猕猴和珍贵药用植物等野生动植物及石灰岩生态系统为主要保护对象"⟩
theorem rule_594d0714b7a3_50 (e : Evidence) (i : Position) :
    review check_594d0714b7a3_50 e i = .listed ↔
    e.applies check_594d0714b7a3_50 i (words check_594d0714b7a3_50 i) = .yes ∧
    e.fact check_594d0714b7a3_50 i (words check_594d0714b7a3_50 i) = .yes :=
  positive_iff check_594d0714b7a3_50 e i
example : tests check_594d0714b7a3_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第八条（节选）　施工单位在建设工程施工中应当采取下列防尘措施：（一）施工工地周围设置硬质、连续的密闭围挡，不具备条件设置的，应当采取其他有效的防尘措施；（二）对施工现场的车辆出入口、场内主要道路和物料堆放场地进行硬化，并辅以喷淋、洒水、冲洗等抑尘措施，对其他裸露场地进行覆盖或者临时绿化；车辆出入口还应当设置车辆冲洗设施，配套设置排水、泥浆沉淀设施；
按引导语核对前两项义务
-/
def check_24ad716a342c_8 : Rule :=
  ⟨"施工单位在建设工程施工中应当采取下列防尘措施", .must, "施工工地周围设置硬质、连续的密闭围挡，不具备条件设置的，应当采取其他有效的防尘措施", "对施工现场的车辆出入口、场内主要道路和物料堆放场地进行硬化，并辅以喷淋、洒水、冲洗等抑尘措施，对其他裸露场地进行覆盖或者临时绿化；车辆出入口还应当设置车辆冲洗设施，配套设置排水、泥浆沉淀设施"⟩
theorem rule_24ad716a342c_8 (e : Evidence) (i : Position) :
    review check_24ad716a342c_8 e i = .fulfilled ↔
    e.applies check_24ad716a342c_8 i (words check_24ad716a342c_8 i) = .yes ∧
    e.fact check_24ad716a342c_8 i (words check_24ad716a342c_8 i) = .yes :=
  positive_iff check_24ad716a342c_8 e i
example : tests check_24ad716a342c_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第九条（节选）　依法免予编制水土保持方案的生产建设项目、建筑垃圾消纳场和专门存放地以及其他生产建设活动，生产建设单位或者经营管理单位应当按照水土保持技术规范、标准，采取下列水土保持措施，预防和治理水土流失：（一）布设截水沟、排水沟、拦挡、护坡、沉沙池等；（二）将产生的泥浆、废弃的砂、石、土、矸石、尾矿、废渣等存放于建筑垃圾消纳场或者专门存放地；
按引导语核对前两项的归属
-/
def check_760497c8118b_9 : Rule :=
  ⟨"依法免予编制水土保持方案的生产建设项目、建筑垃圾消纳场和专门存放地以及其他生产建设活动，生产建设单位或者经营管理单位应当按照水土保持技术规范、标准，采取下列水土保持措施，预防和治理水土流失", .member, "布设截水沟、排水沟、拦挡、护坡、沉沙池等", "将产生的泥浆、废弃的砂、石、土、矸石、尾矿、废渣等存放于建筑垃圾消纳场或者专门存放地"⟩
theorem rule_760497c8118b_9 (e : Evidence) (i : Position) :
    review check_760497c8118b_9 e i = .listed ↔
    e.applies check_760497c8118b_9 i (words check_760497c8118b_9 i) = .yes ∧
    e.fact check_760497c8118b_9 i (words check_760497c8118b_9 i) = .yes :=
  positive_iff check_760497c8118b_9 e i
example : tests check_760497c8118b_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第三十八条（节选）　本条例中下列用语的含义是：（一）“午间”是指北京时间十二时至十四时三十分。（二）“夜间”是指北京时间二十二时至次日六时。
按引导语核对前两项的归属
-/
def check_19822b9404c3_38 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "“午间”是指北京时间十二时至十四时三十分", "“夜间”是指北京时间二十二时至次日六时"⟩
theorem rule_19822b9404c3_38 (e : Evidence) (i : Position) :
    review check_19822b9404c3_38 e i = .listed ↔
    e.applies check_19822b9404c3_38 i (words check_19822b9404c3_38 i) = .yes ∧
    e.fact check_19822b9404c3_38 i (words check_19822b9404c3_38 i) = .yes :=
  positive_iff check_19822b9404c3_38 e i
example : tests check_19822b9404c3_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第四条（节选）　本市生活垃圾分为以下四类：（一）可回收物，是指适宜回收和可循环再利用的废弃物，包括纸张、塑料、金属、织物、玻璃、电器电子产品等；（二）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
按引导语核对前两项的归属
-/
def check_6a263c1c4962_4 : Rule :=
  ⟨"本市生活垃圾分为以下四类", .member, "可回收物，是指适宜回收和可循环再利用的废弃物，包括纸张、塑料、金属、织物、玻璃、电器电子产品等", "厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等"⟩
theorem rule_6a263c1c4962_4 (e : Evidence) (i : Position) :
    review check_6a263c1c4962_4 e i = .listed ↔
    e.applies check_6a263c1c4962_4 i (words check_6a263c1c4962_4 i) = .yes ∧
    e.fact check_6a263c1c4962_4 i (words check_6a263c1c4962_4 i) = .yes :=
  positive_iff check_6a263c1c4962_4 e i
example : tests check_6a263c1c4962_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第十条（节选）　电动自行车的销售者、维修者、配件销售者和品牌售后服务提供者等单位和人员不得对电动自行车实施下列行为或者为其提供服务：（一）非法拼装电动自行车；（二）改装或者改动电动机，使其超过原车出厂设置的额定功率；
按引导语核对前两项禁止事项
-/
def check_35a80e532b79_10 : Rule :=
  ⟨"电动自行车的销售者、维修者、配件销售者和品牌售后服务提供者等单位和人员不得对电动自行车实施下列行为或者为其提供服务", .ban, "非法拼装电动自行车", "改装或者改动电动机，使其超过原车出厂设置的额定功率"⟩
theorem rule_35a80e532b79_10 (e : Evidence) (i : Position) :
    review check_35a80e532b79_10 e i = .prohibited ↔
    e.applies check_35a80e532b79_10 i (words check_35a80e532b79_10 i) = .yes ∧
    e.fact check_35a80e532b79_10 i (words check_35a80e532b79_10 i) = .yes :=
  positive_iff check_35a80e532b79_10 e i
example : tests check_35a80e532b79_10 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第十六条（节选）　地下水集中式供水水源保护区范围是：（一）水源地上游不小于1000米，下游不小于100米，两侧一定宽度的区域为地下河水源地一级保护区；取水口和地下水井口周围半径不小于30米范围内的区域为其他类型的地下水源地一级保护区；（二）取水口和地下水井口周围半径不小于300米范围内的区域（一级保护区除外）为其他类型的地下水源地二级保护区。
按引导语核对前两项的归属
-/
def check_0c6ee43ad832_16 : Rule :=
  ⟨"地下水集中式供水水源保护区范围是", .member, "水源地上游不小于1000米，下游不小于100米，两侧一定宽度的区域为地下河水源地一级保护区；取水口和地下水井口周围半径不小于30米范围内的区域为其他类型的地下水源地一级保护区", "取水口和地下水井口周围半径不小于300米范围内的区域（一级保护区除外）为其他类型的地下水源地二级保护区"⟩
theorem rule_0c6ee43ad832_16 (e : Evidence) (i : Position) :
    review check_0c6ee43ad832_16 e i = .listed ↔
    e.applies check_0c6ee43ad832_16 i (words check_0c6ee43ad832_16 i) = .yes ∧
    e.fact check_0c6ee43ad832_16 i (words check_0c6ee43ad832_16 i) = .yes :=
  positive_iff check_0c6ee43ad832_16 e i
example : tests check_0c6ee43ad832_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
