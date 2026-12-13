import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第四十三条（节选）　有下列事迹之一的单位或个人，由各级人民政府或文物行政管理部门给予精神鼓励或物质奖励：（一）认真执行文物法律、法规、政策，保护文物成绩显著的；（二）为保护文物与违法犯罪行为做坚决斗争的；
按引导语核对前两项的归属
-/
def check_12c9344db151_43 : Rule :=
  ⟨"有下列事迹之一的单位或个人，由各级人民政府或文物行政管理部门给予精神鼓励或物质奖励", .member, "认真执行文物法律、法规、政策，保护文物成绩显著的", "为保护文物与违法犯罪行为做坚决斗争的"⟩
theorem rule_12c9344db151_43 (e : Evidence) (i : Position) :
    review check_12c9344db151_43 e i = .listed ↔
    e.applies check_12c9344db151_43 i (words check_12c9344db151_43 i) = .yes ∧
    e.fact check_12c9344db151_43 i (words check_12c9344db151_43 i) = .yes :=
  positive_iff check_12c9344db151_43 e i
example : tests check_12c9344db151_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第四十四条（节选）　有下列行为之一的，给予行政处罚：（一）发现文物隐匿不报，不上交国家的，由公安部门给予罚款或者警告，并追缴非法所得的文物；（二）未经省文物行政管理部门批准和工商行政管理部门登记私自经营文物的，由工商行政管理部门给予警告或者罚款，并可没收其非法所得或追缴非法经营的文物；
按引导语核对前两项的归属
-/
def check_12c9344db151_44 : Rule :=
  ⟨"有下列行为之一的，给予行政处罚", .member, "发现文物隐匿不报，不上交国家的，由公安部门给予罚款或者警告，并追缴非法所得的文物", "未经省文物行政管理部门批准和工商行政管理部门登记私自经营文物的，由工商行政管理部门给予警告或者罚款，并可没收其非法所得或追缴非法经营的文物"⟩
theorem rule_12c9344db151_44 (e : Evidence) (i : Position) :
    review check_12c9344db151_44 e i = .listed ↔
    e.applies check_12c9344db151_44 i (words check_12c9344db151_44 i) = .yes ∧
    e.fact check_12c9344db151_44 i (words check_12c9344db151_44 i) = .yes :=
  positive_iff check_12c9344db151_44 e i
example : tests check_12c9344db151_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第二十三条（节选）　在公园和广场内禁止车辆通行，但下列车辆除外：（一）老年人、残疾人、儿童等使用的手摇、手推轮椅车和儿童车；（二）公园内专用观光车辆；
按引导语核对前两项的归属
-/
def check_9884e0b93c7b_23 : Rule :=
  ⟨"在公园和广场内禁止车辆通行，但下列车辆除外", .member, "老年人、残疾人、儿童等使用的手摇、手推轮椅车和儿童车", "公园内专用观光车辆"⟩
theorem rule_9884e0b93c7b_23 (e : Evidence) (i : Position) :
    review check_9884e0b93c7b_23 e i = .listed ↔
    e.applies check_9884e0b93c7b_23 i (words check_9884e0b93c7b_23 i) = .yes ∧
    e.fact check_9884e0b93c7b_23 i (words check_9884e0b93c7b_23 i) = .yes :=
  positive_iff check_9884e0b93c7b_23 e i
example : tests check_9884e0b93c7b_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第十二条（节选）　县乡公路养护资金的主要来源和使用：（一）市人民政府预算列支的养护资金，全额用于县乡公路养护管理，其养护工程费的比例应不低于60％；（二）国家和省拨付的县乡公路养护补助资金，全部用于县乡公路养护；
按引导语核对前两项的归属
-/
def check_488d2070ba75_12 : Rule :=
  ⟨"县乡公路养护资金的主要来源和使用", .member, "市人民政府预算列支的养护资金，全额用于县乡公路养护管理，其养护工程费的比例应不低于60％", "国家和省拨付的县乡公路养护补助资金，全部用于县乡公路养护"⟩
theorem rule_488d2070ba75_12 (e : Evidence) (i : Position) :
    review check_488d2070ba75_12 e i = .listed ↔
    e.applies check_488d2070ba75_12 i (words check_488d2070ba75_12 i) = .yes ∧
    e.fact check_488d2070ba75_12 i (words check_488d2070ba75_12 i) = .yes :=
  positive_iff check_488d2070ba75_12 e i
example : tests check_488d2070ba75_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第四十四条（节选）　公交企业违反本条例规定，有下列行为之一的，由公交主管部门责令改正，并按下列规定予以处罚：（一）采取承包、挂靠、联营等方式变相转让经营权的，没收违法所得，并处以一万元以上三万元以下罚款；（二）未按照特许经营协议，擅自调整线路的，处以一万元以上三万元以下罚款。
按引导语核对前两项的归属
-/
def check_f26ccb379476_44 : Rule :=
  ⟨"公交企业违反本条例规定，有下列行为之一的，由公交主管部门责令改正，并按下列规定予以处罚", .member, "采取承包、挂靠、联营等方式变相转让经营权的，没收违法所得，并处以一万元以上三万元以下罚款", "未按照特许经营协议，擅自调整线路的，处以一万元以上三万元以下罚款"⟩
theorem rule_f26ccb379476_44 (e : Evidence) (i : Position) :
    review check_f26ccb379476_44 e i = .listed ↔
    e.applies check_f26ccb379476_44 i (words check_f26ccb379476_44 i) = .yes ∧
    e.fact check_f26ccb379476_44 i (words check_f26ccb379476_44 i) = .yes :=
  positive_iff check_f26ccb379476_44 e i
example : tests check_f26ccb379476_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第四十六条（节选）　本条例所称城市绿地，是指已建成和在建的绿地，以及城市规划确定的绿地，包括：（一）公园绿地，是指向公众开放以游憩为主要功能，兼具生态、美化、防灾等作用的绿地，包括综合公园、社区公园、专类公园、带状公园、街旁绿地等；（二）生产绿地，是指为城市园林绿化提供苗木、花草、种子的苗圃、花圃等圃地；
按引导语核对前两项的归属
-/
def check_c00ed16539d1_46 : Rule :=
  ⟨"本条例所称城市绿地，是指已建成和在建的绿地，以及城市规划确定的绿地，包括", .member, "公园绿地，是指向公众开放以游憩为主要功能，兼具生态、美化、防灾等作用的绿地，包括综合公园、社区公园、专类公园、带状公园、街旁绿地等", "生产绿地，是指为城市园林绿化提供苗木、花草、种子的苗圃、花圃等圃地"⟩
theorem rule_c00ed16539d1_46 (e : Evidence) (i : Position) :
    review check_c00ed16539d1_46 e i = .listed ↔
    e.applies check_c00ed16539d1_46 i (words check_c00ed16539d1_46 i) = .yes ∧
    e.fact check_c00ed16539d1_46 i (words check_c00ed16539d1_46 i) = .yes :=
  positive_iff check_c00ed16539d1_46 e i
example : tests check_c00ed16539d1_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第四十一条（节选）　在车站或者列车车厢内，禁止下列影响城市轨道交通公共秩序、公共场所容貌和环境卫生的行为：（一）吸烟（含电子烟），随地吐痰、便溺、吐口香糖，乱扔果皮、纸屑、包装物等；（二）躺卧、乞讨、卖艺、收捡废弃物等；
按引导语核对前两项禁止事项
-/
def check_cbeff2c52096_41 : Rule :=
  ⟨"在车站或者列车车厢内，禁止下列影响城市轨道交通公共秩序、公共场所容貌和环境卫生的行为", .ban, "吸烟（含电子烟），随地吐痰、便溺、吐口香糖，乱扔果皮、纸屑、包装物等", "躺卧、乞讨、卖艺、收捡废弃物等"⟩
theorem rule_cbeff2c52096_41 (e : Evidence) (i : Position) :
    review check_cbeff2c52096_41 e i = .prohibited ↔
    e.applies check_cbeff2c52096_41 i (words check_cbeff2c52096_41 i) = .yes ∧
    e.fact check_cbeff2c52096_41 i (words check_cbeff2c52096_41 i) = .yes :=
  positive_iff check_cbeff2c52096_41 e i
example : tests check_cbeff2c52096_41 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二十三条（节选）　下列产生含挥发性有机物废气的生产和服务活动，应当使用低挥发性有机物含量的原辅材料和产品，在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放：（一）石化、煤化工等含挥发性有机物原辅材料和产品的生产；（二）燃油、溶剂的储存、运输和销售；
按引导语核对前两项的归属
-/
def check_93b9ec6be6c3_23 : Rule :=
  ⟨"下列产生含挥发性有机物废气的生产和服务活动，应当使用低挥发性有机物含量的原辅材料和产品，在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放", .member, "石化、煤化工等含挥发性有机物原辅材料和产品的生产", "燃油、溶剂的储存、运输和销售"⟩
theorem rule_93b9ec6be6c3_23 (e : Evidence) (i : Position) :
    review check_93b9ec6be6c3_23 e i = .listed ↔
    e.applies check_93b9ec6be6c3_23 i (words check_93b9ec6be6c3_23 i) = .yes ∧
    e.fact check_93b9ec6be6c3_23 i (words check_93b9ec6be6c3_23 i) = .yes :=
  positive_iff check_93b9ec6be6c3_23 e i
example : tests check_93b9ec6be6c3_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第三十三条（节选）　对违反本条例的行为，由市政设施行政主管部门或其委托的城建监察机构责令限期改正和赔偿损失，可视情节轻重，决定单处或者并处下列处罚：（一）警告；（二）罚款；
按引导语核对前两项的归属
-/
def check_9ed1898c7425_33 : Rule :=
  ⟨"对违反本条例的行为，由市政设施行政主管部门或其委托的城建监察机构责令限期改正和赔偿损失，可视情节轻重，决定单处或者并处下列处罚", .member, "警告", "罚款"⟩
theorem rule_9ed1898c7425_33 (e : Evidence) (i : Position) :
    review check_9ed1898c7425_33 e i = .listed ↔
    e.applies check_9ed1898c7425_33 i (words check_9ed1898c7425_33 i) = .yes ∧
    e.fact check_9ed1898c7425_33 i (words check_9ed1898c7425_33 i) = .yes :=
  positive_iff check_9ed1898c7425_33 e i
example : tests check_9ed1898c7425_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第二十四条（节选）　有下列行为之一的，由乡（镇）人民政府和村民委员会协调解决；违反《中华人民共和国治安管理处罚法》和《中华人民共和国道路交通安全法》的，由公安机关依法予以处罚：（一）阻碍正常养护作业的；（二）阻碍在村级道路用地范围取土（砂石）养护公路的；
按引导语核对前两项的归属
-/
def check_51c67d151935_24 : Rule :=
  ⟨"有下列行为之一的，由乡（镇）人民政府和村民委员会协调解决；违反《中华人民共和国治安管理处罚法》和《中华人民共和国道路交通安全法》的，由公安机关依法予以处罚", .member, "阻碍正常养护作业的", "阻碍在村级道路用地范围取土（砂石）养护公路的"⟩
theorem rule_51c67d151935_24 (e : Evidence) (i : Position) :
    review check_51c67d151935_24 e i = .listed ↔
    e.applies check_51c67d151935_24 i (words check_51c67d151935_24 i) = .yes ∧
    e.fact check_51c67d151935_24 i (words check_51c67d151935_24 i) = .yes :=
  positive_iff check_51c67d151935_24 e i
example : tests check_51c67d151935_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第二十一条（节选）　公园管理机构应当采取下列措施加强公园的安全管理：（一）健全安全管理制度，安全保障措施到位；（二）落实防火、防汛等安全措施；
按引导语核对前两项义务
-/
def check_2c8faa8e105d_21 : Rule :=
  ⟨"公园管理机构应当采取下列措施加强公园的安全管理", .must, "健全安全管理制度，安全保障措施到位", "落实防火、防汛等安全措施"⟩
theorem rule_2c8faa8e105d_21 (e : Evidence) (i : Position) :
    review check_2c8faa8e105d_21 e i = .fulfilled ↔
    e.applies check_2c8faa8e105d_21 i (words check_2c8faa8e105d_21 i) = .yes ∧
    e.fact check_2c8faa8e105d_21 i (words check_2c8faa8e105d_21 i) = .yes :=
  positive_iff check_2c8faa8e105d_21 e i
example : tests check_2c8faa8e105d_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第二十二条（节选）　公园管理机构应当按照下列要求做好公园的绿化及园容管理：（一）按照绿化养护技术规程，加强养护和管理，提高园艺水平；（二）公园内各类绿化设施完好，标识标牌清晰；
按引导语核对前两项的归属
-/
def check_2c8faa8e105d_22 : Rule :=
  ⟨"公园管理机构应当按照下列要求做好公园的绿化及园容管理", .member, "按照绿化养护技术规程，加强养护和管理，提高园艺水平", "公园内各类绿化设施完好，标识标牌清晰"⟩
theorem rule_2c8faa8e105d_22 (e : Evidence) (i : Position) :
    review check_2c8faa8e105d_22 e i = .listed ↔
    e.applies check_2c8faa8e105d_22 i (words check_2c8faa8e105d_22 i) = .yes ∧
    e.fact check_2c8faa8e105d_22 i (words check_2c8faa8e105d_22 i) = .yes :=
  positive_iff check_2c8faa8e105d_22 e i
example : tests check_2c8faa8e105d_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第二十六条（节选）　公园内禁止车辆通行，但下列车辆除外：（一）残疾人轮椅、婴幼儿专用车；（二）公园内专用观光车辆；
按引导语核对前两项的归属
-/
def check_2c8faa8e105d_26 : Rule :=
  ⟨"公园内禁止车辆通行，但下列车辆除外", .member, "残疾人轮椅、婴幼儿专用车", "公园内专用观光车辆"⟩
theorem rule_2c8faa8e105d_26 (e : Evidence) (i : Position) :
    review check_2c8faa8e105d_26 e i = .listed ↔
    e.applies check_2c8faa8e105d_26 i (words check_2c8faa8e105d_26 i) = .yes ∧
    e.fact check_2c8faa8e105d_26 i (words check_2c8faa8e105d_26 i) = .yes :=
  positive_iff check_2c8faa8e105d_26 e i
example : tests check_2c8faa8e105d_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第三十七条（节选）　燃气经营企业改动燃气门站、调压站、储存站、储配站、气化站、混气站、汽车加气站、燃气管道等市政燃气设施的，应当符合下列条件，报燃气管理部门批准：（一）改动方案符合燃气发展规划；（二）符合安全施工要求；
按引导语核对前两项义务
-/
def check_615ac503356b_37 : Rule :=
  ⟨"燃气经营企业改动燃气门站、调压站、储存站、储配站、气化站、混气站、汽车加气站、燃气管道等市政燃气设施的，应当符合下列条件，报燃气管理部门批准", .must, "改动方案符合燃气发展规划", "符合安全施工要求"⟩
theorem rule_615ac503356b_37 (e : Evidence) (i : Position) :
    review check_615ac503356b_37 e i = .fulfilled ↔
    e.applies check_615ac503356b_37 i (words check_615ac503356b_37 i) = .yes ∧
    e.fact check_615ac503356b_37 i (words check_615ac503356b_37 i) = .yes :=
  positive_iff check_615ac503356b_37 e i
example : tests check_615ac503356b_37 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第二十三条（节选）　鼓励、引导、支持下列单位创建环境教育基地：（一）植物园、科技馆、文化馆（中心）、博物馆；（二）自然保护区、风景名胜区、地质公园；
按引导语核对前两项的归属
-/
def check_bc61a6a7e48a_23 : Rule :=
  ⟨"鼓励、引导、支持下列单位创建环境教育基地", .member, "植物园、科技馆、文化馆（中心）、博物馆", "自然保护区、风景名胜区、地质公园"⟩
theorem rule_bc61a6a7e48a_23 (e : Evidence) (i : Position) :
    review check_bc61a6a7e48a_23 e i = .listed ↔
    e.applies check_bc61a6a7e48a_23 i (words check_bc61a6a7e48a_23 i) = .yes ∧
    e.fact check_bc61a6a7e48a_23 i (words check_bc61a6a7e48a_23 i) = .yes :=
  positive_iff check_bc61a6a7e48a_23 e i
example : tests check_bc61a6a7e48a_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第三十条（节选）　行人、乘车人应当遵守下列规定：（一）在设有人行横道、过街天桥、人行地下通道等过街设施的两侧各五十米范围内横过机动车道的，应当使用人行横道或者过街设施；（二）通过设置有交通信号灯的路口，应当按照交通信号灯的指示通行；
按引导语核对前两项义务
-/
def check_1a070ede4f66_30 : Rule :=
  ⟨"行人、乘车人应当遵守下列规定", .must, "在设有人行横道、过街天桥、人行地下通道等过街设施的两侧各五十米范围内横过机动车道的，应当使用人行横道或者过街设施", "通过设置有交通信号灯的路口，应当按照交通信号灯的指示通行"⟩
theorem rule_1a070ede4f66_30 (e : Evidence) (i : Position) :
    review check_1a070ede4f66_30 e i = .fulfilled ↔
    e.applies check_1a070ede4f66_30 i (words check_1a070ede4f66_30 i) = .yes ∧
    e.fact check_1a070ede4f66_30 i (words check_1a070ede4f66_30 i) = .yes :=
  positive_iff check_1a070ede4f66_30 e i
example : tests check_1a070ede4f66_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第十条（节选）　邙山陵墓群的重要墓葬和遗址包括：（一）东周墓地。位于孟津县平乐镇金村东，汉魏洛阳故城内城东北城垣内，面积1200米×1000米。（二）大汉冢及其陵园遗址。位于孟津县送庄镇三十里铺村南。以坐标N34°46.520′，E112°34.975′为中心，向东南西北各延伸600米。
按引导语核对前两项的归属
-/
def check_662c775b5d3c_10 : Rule :=
  ⟨"邙山陵墓群的重要墓葬和遗址包括", .member, "东周墓地。位于孟津县平乐镇金村东，汉魏洛阳故城内城东北城垣内，面积1200米×1000米", "大汉冢及其陵园遗址。位于孟津县送庄镇三十里铺村南。以坐标N34°46.520′，E112°34.975′为中心，向东南西北各延伸600米"⟩
theorem rule_662c775b5d3c_10 (e : Evidence) (i : Position) :
    review check_662c775b5d3c_10 e i = .listed ↔
    e.applies check_662c775b5d3c_10 i (words check_662c775b5d3c_10 i) = .yes ∧
    e.fact check_662c775b5d3c_10 i (words check_662c775b5d3c_10 i) = .yes :=
  positive_iff check_662c775b5d3c_10 e i
example : tests check_662c775b5d3c_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第二十六条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止，任何人不得阻碍或者抗拒人民警察依法执行职务：（一）未依照本规定的规定申请或者申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；
按引导语核对前两项的归属
-/
def check_75a7336ad78d_26 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止，任何人不得阻碍或者抗拒人民警察依法执行职务", .member, "未依照本规定的规定申请或者申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的"⟩
theorem rule_75a7336ad78d_26 (e : Evidence) (i : Position) :
    review check_75a7336ad78d_26 e i = .listed ↔
    e.applies check_75a7336ad78d_26 i (words check_75a7336ad78d_26 i) = .yes ∧
    e.fact check_75a7336ad78d_26 i (words check_75a7336ad78d_26 i) = .yes :=
  positive_iff check_75a7336ad78d_26 e i
example : tests check_75a7336ad78d_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
