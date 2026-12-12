import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
-/
/- 原文节选　第四条　市住房和城乡建设行政主管部门应当依法对房地产开发企业资质条件、开发经营状况、工程建设、质量安全、商品房销（预）售、处理信访投诉等方面实施动态核查。 -/
def norm_40da93d32d88_4 : Norm := ⟨"市住房和城乡建设行政主管部门", "依法对房地产开发企业资质条件、开发经营状况、工程建设、质量安全、商品房销（预）售、处理信访投诉等方面实施动态核查", .require⟩
theorem cases_40da93d32d88_4 : Cases norm_40da93d32d88_4 .aligned .opposed := obligation _ _

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
-/
/- 原文节选　第十二条　县人民政府应当在本辖区内设立建筑垃圾收纳场所。 -/
def norm_2d3b9e49639d_12 : Norm := ⟨"县人民政府", "在本辖区内设立建筑垃圾收纳场所", .require⟩
theorem cases_2d3b9e49639d_12 : Cases norm_2d3b9e49639d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县人民政府农业农村主管部门应当加快农业投入品减量增效技术推广应用，推进水肥一体化，建立健全秸秆、农膜、农药包装废弃物、畜禽粪污等农业废弃物收集利用处理体系。 -/
def norm_2d3b9e49639d_13 : Norm := ⟨"县人民政府农业农村主管部门", "加快农业投入品减量增效技术推广应用，推进水肥一体化，建立健全秸秆、农膜、农药包装废弃物、畜禽粪污等农业废弃物收集利用处理体系", .require⟩
theorem cases_2d3b9e49639d_13 : Cases norm_2d3b9e49639d_13 .aligned .opposed := obligation _ _

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在地方立法工作中的主导作用。 -/
def norm_a4c7a87c16d3_9 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_a4c7a87c16d3_9 : Cases norm_a4c7a87c16d3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　常务委员会应当根据法律、行政法规实施和全市经济社会发展的需要，编制本届立法规划和年度立法计划。 -/
def norm_a4c7a87c16d3_10 : Norm := ⟨"常务委员会", "根据法律、行政法规实施和全市经济社会发展的需要，编制本届立法规划和年度立法计划", .require⟩
theorem cases_a4c7a87c16d3_10 : Cases norm_a4c7a87c16d3_10 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　有关专门委员会和法制工作机构应当对报送备案的规章进行主动审查。 -/
def norm_a4c7a87c16d3_65 : Norm := ⟨"有关专门委员会和法制工作机构", "对报送备案的规章进行主动审查", .require⟩
theorem cases_a4c7a87c16d3_65 : Cases norm_a4c7a87c16d3_65 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　市人民代表大会常务委员会应当根据法律、行政法规的制定或者修改情况，以及地方性法规实施的具体情况，及时对地方性法规进行清理。 -/
def norm_a4c7a87c16d3_75 : Norm := ⟨"市人民代表大会常务委员会", "根据法律、行政法规的制定或者修改情况，以及地方性法规实施的具体情况，及时对地方性法规进行清理", .require⟩
theorem cases_a4c7a87c16d3_75 : Cases norm_a4c7a87c16d3_75 .aligned .opposed := obligation _ _

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
-/
/- 原文节选　第十一条　市人民政府应当定期组织县（市）区人民政府对历史文化名镇、历史文化名村、传统村落、历史文化街区、历史建筑和文物等历史文化资源开展普查工作。 -/
def norm_5a7a2972cd09_11 : Norm := ⟨"市人民政府", "定期组织县（市）区人民政府对历史文化名镇、历史文化名村、传统村落、历史文化街区、历史建筑和文物等历史文化资源开展普查工作", .require⟩
theorem cases_5a7a2972cd09_11 : Cases norm_5a7a2972cd09_11 .aligned .opposed := obligation _ _

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
-/
/- 原文节选　第三十五条　供热主管部门应当推动供热领域智慧化建设，建立供热信息监管平台，对供热单位的供热设施运行情况进行实时远程监控，实现热源、热网、换热站、热用户室温监测数据的综合应用和数据共享，协调处置供热突发事件。 -/
def norm_61d3247671f5_35 : Norm := ⟨"供热主管部门", "推动供热领域智慧化建设，建立供热信息监管平台，对供热单位的供热设施运行情况进行实时远程监控，实现热源、热网、换热站、热用户室温监测数据的综合应用和数据共享，协调处置供热突发事件", .require⟩
theorem cases_61d3247671f5_35 : Cases norm_61d3247671f5_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　供热主管部门应当按照本条例的规定，对供热单位经营管理、供热质量、供热设施运行维护、诉求办理等进行监督考核与年度综合质量评价。 -/
def norm_61d3247671f5_36 : Norm := ⟨"供热主管部门", "按照本条例的规定，对供热单位经营管理、供热质量、供热设施运行维护、诉求办理等进行监督考核与年度综合质量评价", .require⟩
theorem cases_61d3247671f5_36 : Cases norm_61d3247671f5_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　供热单位应当在其负责供热区域内的每个住宅小区内配备一名供热服务责任人，并在小区内公布供热服务责任人的联系方式、服务范围等。 -/
def norm_61d3247671f5_37 : Norm := ⟨"供热单位", "在其负责供热区域内的每个住宅小区内配备一名供热服务责任人，并在小区内公布供热服务责任人的联系方式、服务范围等", .require⟩
theorem cases_61d3247671f5_37 : Cases norm_61d3247671f5_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　供热单位应当设置热用户诉求办理专线。 -/
def norm_61d3247671f5_38 : Norm := ⟨"供热单位", "设置热用户诉求办理专线", .require⟩
theorem cases_61d3247671f5_38 : Cases norm_61d3247671f5_38 .aligned .opposed := obligation _ _

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
-/
/- 原文节选　第五条　公安机关交通管理部门和城市管理综合行政执法部门应当建立投诉举报受理平台，公开投诉举报方式，依法处理单位和个人对违法停放、违法从事停车经营、擅自设置障碍物等行为的投诉举报，并及时向社会公开处理结果。 -/
def norm_5464e99e9e12_5 : Norm := ⟨"公安机关交通管理部门和城市管理综合行政执法部门", "建立投诉举报受理平台，公开投诉举报方式，依法处理单位和个人对违法停放、违法从事停车经营、擅自设置障碍物等行为的投诉举报，并及时向社会公开处理结果", .require⟩
theorem cases_5464e99e9e12_5 : Cases norm_5464e99e9e12_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当根据国家和省相关规定以及停车设施规划，区分不同区域，制定差别化的建设项目停车设施配建标准。 -/
def norm_5464e99e9e12_9 : Norm := ⟨"市人民政府", "根据国家和省相关规定以及停车设施规划，区分不同区域，制定差别化的建设项目停车设施配建标准", .require⟩
theorem cases_5464e99e9e12_9 : Cases norm_5464e99e9e12_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　相关停车管理部门应当建设停车信息管理和发布平台，整合数据信息，实行实时动态管理。 -/
def norm_5464e99e9e12_26 : Norm := ⟨"相关停车管理部门", "建设停车信息管理和发布平台，整合数据信息，实行实时动态管理", .require⟩
theorem cases_5464e99e9e12_26 : Cases norm_5464e99e9e12_26 .aligned .opposed := obligation _ _

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
-/
/- 原文节选　第八条　单位和个人应当爱护城市绿化植物及绿化设施，有权对损害城市绿化植物及绿化设施的行为进行劝阻、投诉和举报。 -/
def norm_b64c880e607e_8 : Norm := ⟨"单位和个人", "爱护城市绿化植物及绿化设施，有权对损害城市绿化植物及绿化设施的行为进行劝阻、投诉和举报", .require⟩
theorem cases_b64c880e607e_8 : Cases norm_b64c880e607e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得擅自占用绿地。 -/
def norm_b64c880e607e_13 : Norm := ⟨"任何单位和个人", "擅自占用绿地", .forbid⟩
theorem cases_b64c880e607e_13 : Cases norm_b64c880e607e_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　任何单位和个人不得擅自移植、砍伐城市树木。 -/
def norm_b64c880e607e_14 : Norm := ⟨"任何单位和个人", "擅自移植、砍伐城市树木", .forbid⟩
theorem cases_b64c880e607e_14 : Cases norm_b64c880e607e_14 .opposed .aligned := prohibition _ _

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
-/
/- 原文节选　第六条　市城市管理综合行政执法部门应当通过政府门户网站等渠道，建立户外广告和招牌设置信息管理平台，方便设置人、利害关系人、社会公众查询户外广告和招牌设置要求。 -/
def norm_7f7d1a29a307_6 : Norm := ⟨"市城市管理综合行政执法部门", "通过政府门户网站等渠道，建立户外广告和招牌设置信息管理平台，方便设置人、利害关系人、社会公众查询户外广告和招牌设置要求", .require⟩
theorem cases_7f7d1a29a307_6 : Cases norm_7f7d1a29a307_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城市管理综合行政执法部门应当会同市城乡规划主管部门编制户外广告设置专项规划，报市人民政府批准后实施。 -/
def norm_7f7d1a29a307_7 : Norm := ⟨"市城市管理综合行政执法部门", "会同市城乡规划主管部门编制户外广告设置专项规划，报市人民政府批准后实施", .require⟩
theorem cases_7f7d1a29a307_7 : Cases norm_7f7d1a29a307_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市城市管理综合行政执法部门应当会同市城乡规划主管部门制定招牌设置技术规范，报市人民政府批准后向社会公布。 -/
def norm_7f7d1a29a307_11 : Norm := ⟨"市城市管理综合行政执法部门", "会同市城乡规划主管部门制定招牌设置技术规范，报市人民政府批准后向社会公布", .require⟩
theorem cases_7f7d1a29a307_11 : Cases norm_7f7d1a29a307_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市城市管理综合行政执法部门应当公布对违法设置户外广告和招牌行为举报、投诉的途径。 -/
def norm_7f7d1a29a307_23 : Norm := ⟨"市城市管理综合行政执法部门", "公布对违法设置户外广告和招牌行为举报、投诉的途径", .require⟩
theorem cases_7f7d1a29a307_23 : Cases norm_7f7d1a29a307_23 .aligned .opposed := obligation _ _

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
-/
/- 原文节选　第七条　公民应当热爱祖国，遵守宪法和法律、法规，遵守公序良俗及文明行为规范，积极参与社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为。 -/
def norm_7584c1216666_7 : Norm := ⟨"公民", "热爱祖国，遵守宪法和法律、法规，遵守公序良俗及文明行为规范，积极参与社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为", .require⟩
theorem cases_7584c1216666_7 : Cases norm_7584c1216666_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公民应当文明就医，尊重医务人员，不侮辱、威胁、殴打医务人员，不在医疗场所聚众闹事。 -/
def norm_7584c1216666_17 : Norm := ⟨"公民", "文明就医，尊重医务人员，不侮辱、威胁、殴打医务人员，不在医疗场所聚众闹事", .require⟩
theorem cases_7584c1216666_17 : Cases norm_7584c1216666_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公民应当文明使用网络，不使用粗俗语言，不通过视频、发帖、评论等方式攻击、谩骂他人，不传播暴力、淫秽、色情信息，不编造、散布虚假信息。 -/
def norm_7584c1216666_18 : Norm := ⟨"公民", "文明使用网络，不使用粗俗语言，不通过视频、发帖、评论等方式攻击、谩骂他人，不传播暴力、淫秽、色情信息，不编造、散布虚假信息", .require⟩
theorem cases_7584c1216666_18 : Cases norm_7584c1216666_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　教育行政主管部门和学校应当推进文明校园建设，开展文明行为教育和实践活动，树立良好师德师风，提升学生文明素养，营造文明风气。 -/
def norm_7584c1216666_27 : Norm := ⟨"教育行政主管部门和学校", "推进文明校园建设，开展文明行为教育和实践活动，树立良好师德师风，提升学生文明素养，营造文明风气", .require⟩
theorem cases_7584c1216666_27 : Cases norm_7584c1216666_27 .aligned .opposed := obligation _ _

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
-/
/- 原文节选　第十六条　市人民政府应当组织制定城市暴雨强度公式，每五年修订一次。 -/
def norm_5f9258328499_16 : Norm := ⟨"市人民政府", "组织制定城市暴雨强度公式，每五年修订一次", .require⟩
theorem cases_5f9258328499_16 : Cases norm_5f9258328499_16 .aligned .opposed := obligation _ _

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
-/
/- 原文节选　第十七条　餐饮服务等经营单位应当设置节俭消费标识，提示消费者适量点餐。 -/
def norm_56f412c2b1ac_17 : Norm := ⟨"餐饮服务等经营单位", "设置节俭消费标识，提示消费者适量点餐", .require⟩
theorem cases_56f412c2b1ac_17 : Cases norm_56f412c2b1ac_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市环境卫生主管部门应当依法依规编制分类收集容器设置规范、生活垃圾分类目录、分类指南，明确生活垃圾分类的标准、标识、投放规则等内容，并向社会公布。 -/
def norm_56f412c2b1ac_19 : Norm := ⟨"市环境卫生主管部门", "依法依规编制分类收集容器设置规范、生活垃圾分类目录、分类指南，明确生活垃圾分类的标准、标识、投放规则等内容，并向社会公布", .require⟩
theorem cases_56f412c2b1ac_19 : Cases norm_56f412c2b1ac_19 .aligned .opposed := obligation _ _

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
-/
/- 原文节选　第九条　市人民政府自然资源主管部门应当会同有关部门编制矿山生态修复专项规划，并将其纳入国土空间生态修复规划。 -/
def norm_727bdd820ceb_9 : Norm := ⟨"市人民政府自然资源主管部门", "会同有关部门编制矿山生态修复专项规划，并将其纳入国土空间生态修复规划", .require⟩
theorem cases_727bdd820ceb_9 : Cases norm_727bdd820ceb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　采矿权人应当按照国家和本省关于建设绿色矿山的要求，依法规划、设计和运营管理矿山。 -/
def norm_727bdd820ceb_13 : Norm := ⟨"采矿权人", "按照国家和本省关于建设绿色矿山的要求，依法规划、设计和运营管理矿山", .require⟩
theorem cases_727bdd820ceb_13 : Cases norm_727bdd820ceb_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　采矿权人应当依法编制矿山地质环境保护与土地复垦方案、生产建设项目水土保持方案和环境影响评价文件等，报有批准权的主管部门审查批准，并由批准机关按照相关规定予以公开。 -/
def norm_727bdd820ceb_14 : Norm := ⟨"采矿权人", "依法编制矿山地质环境保护与土地复垦方案、生产建设项目水土保持方案和环境影响评价文件等，报有批准权的主管部门审查批准，并由批准机关按照相关规定予以公开", .require⟩
theorem cases_727bdd820ceb_14 : Cases norm_727bdd820ceb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　采矿权人应当依照国家和本省相关规定，计提、使用矿山地质环境治理恢复基金。 -/
def norm_727bdd820ceb_15 : Norm := ⟨"采矿权人", "依照国家和本省相关规定，计提、使用矿山地质环境治理恢复基金", .require⟩
theorem cases_727bdd820ceb_15 : Cases norm_727bdd820ceb_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县人民政府应当公布本行政区域内的历史遗留矿山名录，根据矿山生态修复专项规划制定历史遗留矿山生态修复计划，向社会公布后实施。 -/
def norm_727bdd820ceb_16 : Norm := ⟨"县人民政府", "公布本行政区域内的历史遗留矿山名录，根据矿山生态修复专项规划制定历史遗留矿山生态修复计划，向社会公布后实施", .require⟩
theorem cases_727bdd820ceb_16 : Cases norm_727bdd820ceb_16 .aligned .opposed := obligation _ _

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
-/
/- 原文节选　第二十条　市公共信用信息工作机构应当通过市公共信用信息共享平台官方网站、查询窗口等渠道，以依法公开、依职权查询、实名认证查询、授权查询等方式依法为社会提供公共信用信息查询服务。 -/
def norm_a432044acb04_20 : Norm := ⟨"市公共信用信息工作机构", "通过市公共信用信息共享平台官方网站、查询窗口等渠道，以依法公开、依职权查询、实名认证查询、授权查询等方式依法为社会提供公共信用信息查询服务", .require⟩
theorem cases_a432044acb04_20 : Cases norm_a432044acb04_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　行业主管部门应当归集运用本行业、本领域监管数据信息，结合公共信用综合评价结果开展行业信用评价，依据公共信用综合评价和行业信用评价结果，对监管对象实施分级分类监管。 -/
def norm_a432044acb04_23 : Norm := ⟨"行业主管部门", "归集运用本行业、本领域监管数据信息，结合公共信用综合评价结果开展行业信用评价，依据公共信用综合评价和行业信用评价结果，对监管对象实施分级分类监管", .require⟩
theorem cases_a432044acb04_23 : Cases norm_a432044acb04_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　有关部门和单位应当根据合法、客观、审慎、关联的原则，对照公共信用信息目录，依法依规对信用主体失信行为进行认定。 -/
def norm_a432044acb04_26 : Norm := ⟨"有关部门和单位", "根据合法、客观、审慎、关联的原则，对照公共信用信息目录，依法依规对信用主体失信行为进行认定", .require⟩
theorem cases_a432044acb04_26 : Cases norm_a432044acb04_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市发展改革部门应当会同有关部门严格执行严重失信主体名单制度，认定标准依照法律、行政法规或者国家有关规定执行。 -/
def norm_a432044acb04_28 : Norm := ⟨"市发展改革部门", "会同有关部门严格执行严重失信主体名单制度，认定标准依照法律、行政法规或者国家有关规定执行", .require⟩
theorem cases_a432044acb04_28 : Cases norm_a432044acb04_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市发展改革部门应当会同有关行业主管部门建立健全信用信息异议处理、信用修复和责任追究等制度，保护信用主体合法权益。 -/
def norm_a432044acb04_30 : Norm := ⟨"市发展改革部门", "会同有关行业主管部门建立健全信用信息异议处理、信用修复和责任追究等制度，保护信用主体合法权益", .require⟩
theorem cases_a432044acb04_30 : Cases norm_a432044acb04_30 .aligned .opposed := obligation _ _

end LocalLaw.Duty
