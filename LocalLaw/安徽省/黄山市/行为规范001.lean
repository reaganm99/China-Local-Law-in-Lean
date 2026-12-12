import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
-/
/- 原文节选　第七条　餐饮行业协会应当按照有关法律、法规的规定，发挥行业自律、引导、服务作用，促进餐饮业节约型标准的推广实施，制定行业公约，引导餐饮经营者制止餐饮浪费行为。 -/
def norm_68630ddc37b0_7 : Norm := ⟨"餐饮行业协会", "按照有关法律、法规的规定，发挥行业自律、引导、服务作用，促进餐饮业节约型标准的推广实施，制定行业公约，引导餐饮经营者制止餐饮浪费行为", .require⟩
theorem cases_68630ddc37b0_7 : Cases norm_68630ddc37b0_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　餐饮经营者应当依法从事餐饮经营活动，建立健全制止餐饮浪费行为制度，执行餐饮业节约型标准。 -/
def norm_68630ddc37b0_8 : Norm := ⟨"餐饮经营者", "依法从事餐饮经营活动，建立健全制止餐饮浪费行为制度，执行餐饮业节约型标准", .require⟩
theorem cases_68630ddc37b0_8 : Cases norm_68630ddc37b0_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　餐饮经营者应当设计标准化菜肴或者套餐，并根据消费者需求提供半份菜、小份菜、位菜等，便于消费者选择。 -/
def norm_68630ddc37b0_9 : Norm := ⟨"餐饮经营者", "设计标准化菜肴或者套餐，并根据消费者需求提供半份菜、小份菜、位菜等，便于消费者选择", .require⟩
theorem cases_68630ddc37b0_9 : Cases norm_68630ddc37b0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　餐饮经营者应当主动对消费者进行防止食品浪费提示提醒，在醒目位置张贴或者摆放反食品浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐。 -/
def norm_68630ddc37b0_10 : Norm := ⟨"餐饮经营者", "主动对消费者进行防止食品浪费提示提醒，在醒目位置张贴或者摆放反食品浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐", .require⟩
theorem cases_68630ddc37b0_10 : Cases norm_68630ddc37b0_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　餐饮经营者应当明示食品份量和价格，建议消费者合理搭配食品。 -/
def norm_68630ddc37b0_11 : Norm := ⟨"餐饮经营者", "明示食品份量和价格，建议消费者合理搭配食品", .require⟩
theorem cases_68630ddc37b0_11 : Cases norm_68630ddc37b0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　消费者应当按需点餐，节制消费，践行光盘行动。 -/
def norm_68630ddc37b0_13 : Norm := ⟨"消费者", "按需点餐，节制消费，践行光盘行动", .require⟩
theorem cases_68630ddc37b0_13 : Cases norm_68630ddc37b0_13 .aligned .opposed := obligation _ _

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
-/
/- 原文节选　第五条　歙县人民政府应当将徽州古城保护纳入国民经济和社会发展规划，并根据实际情况安排保护资金，列入本级财政预算。 -/
def norm_e00c3f7fa86a_5 : Norm := ⟨"歙县人民政府", "将徽州古城保护纳入国民经济和社会发展规划，并根据实际情况安排保护资金，列入本级财政预算", .require⟩
theorem cases_e00c3f7fa86a_5 : Cases norm_e00c3f7fa86a_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　歙县人民政府应当开展徽州古城保护宣传教育活动，普及保护知识，增强全社会保护意识。 -/
def norm_e00c3f7fa86a_6 : Norm := ⟨"歙县人民政府", "开展徽州古城保护宣传教育活动，普及保护知识，增强全社会保护意识", .require⟩
theorem cases_e00c3f7fa86a_6 : Cases norm_e00c3f7fa86a_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　歙县人民政府应当根据经济社会发展水平，按照保护规划，统筹徽州古城保护、管理和利用工作，控制生活人口数量，改善基础设施、公共设施和人居环境。 -/
def norm_e00c3f7fa86a_9 : Norm := ⟨"歙县人民政府", "根据经济社会发展水平，按照保护规划，统筹徽州古城保护、管理和利用工作，控制生活人口数量，改善基础设施、公共设施和人居环境", .require⟩
theorem cases_e00c3f7fa86a_9 : Cases norm_e00c3f7fa86a_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　歙县人民政府应当统筹徽州古城保护范围内的经营业态，发布鼓励和限制经营的项目目录，合理安排商品经营市场布局，制定相应奖励政策，重点发展具有徽州文化特色的产业。 -/
def norm_e00c3f7fa86a_32 : Norm := ⟨"歙县人民政府", "统筹徽州古城保护范围内的经营业态，发布鼓励和限制经营的项目目录，合理安排商品经营市场布局，制定相应奖励政策，重点发展具有徽州文化特色的产业", .require⟩
theorem cases_e00c3f7fa86a_32 : Cases norm_e00c3f7fa86a_32 .aligned .opposed := obligation _ _

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当对立法工作统筹安排，加强组织协调，充分发挥在立法中的主导作用。 -/
def norm_22728c35aecf_4 : Norm := ⟨"市人民代表大会及其常务委员会", "对立法工作统筹安排，加强组织协调，充分发挥在立法中的主导作用", .require⟩
theorem cases_22728c35aecf_4 : Cases norm_22728c35aecf_4 .aligned .opposed := obligation _ _

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
-/
/- 原文节选　第十四条　不动产登记机构应当依托互联网提供不动产登记信息以及地籍图可视化查询服务，便利不动产转移登记。 -/
def norm_8c9207a71c16_14 : Norm := ⟨"不动产登记机构", "依托互联网提供不动产登记信息以及地籍图可视化查询服务，便利不动产转移登记", .require⟩
theorem cases_8c9207a71c16_14 : Cases norm_8c9207a71c16_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　地方金融监督管理机构应当落实国家差异化监管政策，引导金融机构增加中小微企业融资规模和比重，降低企业综合融资成本。 -/
def norm_8c9207a71c16_16 : Norm := ⟨"地方金融监督管理机构", "落实国家差异化监管政策，引导金融机构增加中小微企业融资规模和比重，降低企业综合融资成本", .require⟩
theorem cases_8c9207a71c16_16 : Cases norm_8c9207a71c16_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　有关部门应当在政府门户网站公布依法确需保留的证明事项清单，列明设定依据、开具单位、办理指南等。 -/
def norm_8c9207a71c16_24 : Norm := ⟨"有关部门", "在政府门户网站公布依法确需保留的证明事项清单，列明设定依据、开具单位、办理指南等", .require⟩
theorem cases_8c9207a71c16_24 : Cases norm_8c9207a71c16_24 .aligned .opposed := obligation _ _

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
-/
/- 原文节选　第十四条　市农业农村管理部门应当制定统一的茶树种质资源普查方案，对树龄一百年以上的原生地天然生长和栽培型茶树设置保护标志。 -/
def norm_804c3d8efeb6_14 : Norm := ⟨"市农业农村管理部门", "制定统一的茶树种质资源普查方案，对树龄一百年以上的原生地天然生长和栽培型茶树设置保护标志", .require⟩
theorem cases_804c3d8efeb6_14 : Cases norm_804c3d8efeb6_14 .aligned .opposed := obligation _ _

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
-/
/- 原文节选　第二十三条　县（区）人民政府应当根据需要组织建设或者联合设立犬只收容场所。 -/
def norm_1697c28ebab5_23 : Norm := ⟨"县（区）人民政府", "根据需要组织建设或者联合设立犬只收容场所", .require⟩
theorem cases_1697c28ebab5_23 : Cases norm_1697c28ebab5_23 .aligned .opposed := obligation _ _

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
-/
/- 原文节选　第十一条　农药经营者应当对其经营的农药的安全性、有效性负责，自觉接受政府监管和社会监督。 -/
def norm_d8cbff785e51_11 : Norm := ⟨"农药经营者", "对其经营的农药的安全性、有效性负责，自觉接受政府监管和社会监督", .require⟩
theorem cases_d8cbff785e51_11 : Cases norm_d8cbff785e51_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　农药经营者应当建立购销台账，如实记录农药的名称、有关许可证明文件编号、规格、数量、生产企业和供销人名称及其联系方式、购销日期等内容。 -/
def norm_d8cbff785e51_15 : Norm := ⟨"农药经营者", "建立购销台账，如实记录农药的名称、有关许可证明文件编号、规格、数量、生产企业和供销人名称及其联系方式、购销日期等内容", .require⟩
theorem cases_d8cbff785e51_15 : Cases norm_d8cbff785e51_15 .aligned .opposed := obligation _ _

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
-/
/- 原文节选　第二十一条　市人民政府应当定期举办非遗传统技艺大展、徽派古建产业发展大会、新安医学发展大会等具有地方特色的非物质文化遗产展示活动。 -/
def norm_d51081f77de1_21 : Norm := ⟨"市人民政府", "定期举办非遗传统技艺大展、徽派古建产业发展大会、新安医学发展大会等具有地方特色的非物质文化遗产展示活动", .require⟩
theorem cases_d51081f77de1_21 : Cases norm_d51081f77de1_21 .aligned .opposed := obligation _ _

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
-/
/- 原文节选　第八条　市人民政府应当在屯溪老街核心保护范围的主要出入口设置历史文化街区标志牌，对历史建筑设置保护标志。 -/
def norm_0a4f9a15755d_8 : Norm := ⟨"市人民政府", "在屯溪老街核心保护范围的主要出入口设置历史文化街区标志牌，对历史建筑设置保护标志", .require⟩
theorem cases_0a4f9a15755d_8 : Cases norm_0a4f9a15755d_8 .aligned .opposed := obligation _ _

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
-/
/- 原文节选　第二十二条　互联网信息管理部门应当强化网络空间治理、内容建设，加强网上正面宣传，丰富网上道德实践，引导积极向上的网络文化。 -/
def norm_96bf4bd3dc1d_22 : Norm := ⟨"互联网信息管理部门", "强化网络空间治理、内容建设，加强网上正面宣传，丰富网上道德实践，引导积极向上的网络文化", .require⟩
theorem cases_96bf4bd3dc1d_22 : Cases norm_96bf4bd3dc1d_22 .aligned .opposed := obligation _ _

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
-/
/- 原文节选　第八条　县级以上人民政府各有关部门和机构应当按照各自职责，做好松材线虫病防治相关工作。 -/
def norm_664bf67f0ee1_8 : Norm := ⟨"县级以上人民政府各有关部门和机构", "按照各自职责，做好松材线虫病防治相关工作", .require⟩
theorem cases_664bf67f0ee1_8 : Cases norm_664bf67f0ee1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　林检机构应当按照监测技术规程要求，对枯死松树进行采样、鉴定。 -/
def norm_664bf67f0ee1_12 : Norm := ⟨"林检机构", "按照监测技术规程要求，对枯死松树进行采样、鉴定", .require⟩
theorem cases_664bf67f0ee1_12 : Cases norm_664bf67f0ee1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　出入境检验检疫机构应当加强对入境的松科植物及其制品检疫，防止松材线虫病传入。 -/
def norm_664bf67f0ee1_16 : Norm := ⟨"出入境检验检疫机构", "加强对入境的松科植物及其制品检疫，防止松材线虫病传入", .require⟩
theorem cases_664bf67f0ee1_16 : Cases norm_664bf67f0ee1_16 .aligned .opposed := obligation _ _

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
-/
/- 原文节选　第二十三条　民宿经营者应当将营业执照及其他相关证照、住宿须知、投诉方式等置于经营场所的醒目位置，并公开服务项目和收费标准。 -/
def norm_2b9aee0fd7bf_23 : Norm := ⟨"民宿经营者", "将营业执照及其他相关证照、住宿须知、投诉方式等置于经营场所的醒目位置，并公开服务项目和收费标准", .require⟩
theorem cases_2b9aee0fd7bf_23 : Cases norm_2b9aee0fd7bf_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　民宿经营者应当自觉践行社会主义核心价值观，遵守乡规民约，尊重当地民俗，维护环境卫生，保护地方历史文化和生态环境。 -/
def norm_2b9aee0fd7bf_24 : Norm := ⟨"民宿经营者", "自觉践行社会主义核心价值观，遵守乡规民约，尊重当地民俗，维护环境卫生，保护地方历史文化和生态环境", .require⟩
theorem cases_2b9aee0fd7bf_24 : Cases norm_2b9aee0fd7bf_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　民宿经营者应当承担安全生产主体责任，建立健全安全管理制度，制定安全应急预案并定期演练，根据经营规模配备专职或者兼职安全管理人员，履行安全保障义务。 -/
def norm_2b9aee0fd7bf_25 : Norm := ⟨"民宿经营者", "承担安全生产主体责任，建立健全安全管理制度，制定安全应急预案并定期演练，根据经营规模配备专职或者兼职安全管理人员，履行安全保障义务", .require⟩
theorem cases_2b9aee0fd7bf_25 : Cases norm_2b9aee0fd7bf_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　民宿经营者应当依法保护住客个人隐私和信息安全。 -/
def norm_2b9aee0fd7bf_27 : Norm := ⟨"民宿经营者", "依法保护住客个人隐私和信息安全", .require⟩
theorem cases_2b9aee0fd7bf_27 : Cases norm_2b9aee0fd7bf_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　民宿经营者应当按规定开具发票，如实申报纳税，依法办理各类涉税事项。 -/
def norm_2b9aee0fd7bf_28 : Norm := ⟨"民宿经营者", "按规定开具发票，如实申报纳税，依法办理各类涉税事项", .require⟩
theorem cases_2b9aee0fd7bf_28 : Cases norm_2b9aee0fd7bf_28 .aligned .opposed := obligation _ _

end LocalLaw.Duty
