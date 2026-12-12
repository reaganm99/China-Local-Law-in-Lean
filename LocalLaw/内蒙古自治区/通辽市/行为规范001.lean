import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《通辽市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b
-/
/- 原文节选　第十三条　任何单位和个人不得擅自损毁、改变、移动、占用饮用水水源保护区地理界标、警示标志和隔离防护设施。 -/
def norm_93acefba464f_13 : Norm := ⟨"任何单位和个人", "擅自损毁、改变、移动、占用饮用水水源保护区地理界标、警示标志和隔离防护设施", .forbid⟩
theorem cases_93acefba464f_13 : Cases norm_93acefba464f_13 .opposed .aligned := prohibition _ _

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_a8ecf7dec67f_5 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_a8ecf7dec67f_5 : Cases norm_a8ecf7dec67f_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。 -/
def norm_a8ecf7dec67f_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", .require⟩
theorem cases_a8ecf7dec67f_6 : Cases norm_a8ecf7dec67f_6 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　常务委员会应当健全地方性法规清理工作长效机制。 -/
def norm_a8ecf7dec67f_60 : Norm := ⟨"常务委员会", "健全地方性法规清理工作长效机制", .require⟩
theorem cases_a8ecf7dec67f_60 : Cases norm_a8ecf7dec67f_60 .aligned .opposed := obligation _ _

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
-/
/- 原文节选　第八条　建设单位应当选择具备相应资质的施工单位和监理单位承担住宅小区公共休闲场地用电设施的施工和监理工作，签订安全管理协议，明确双方安全责任。 -/
def norm_e446fce4b36b_8 : Norm := ⟨"建设单位", "选择具备相应资质的施工单位和监理单位承担住宅小区公共休闲场地用电设施的施工和监理工作，签订安全管理协议，明确双方安全责任", .require⟩
theorem cases_e446fce4b36b_8 : Cases norm_e446fce4b36b_8 .aligned .opposed := obligation _ _

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
-/
/- 原文节选　第十四条　城市供水单位应当建立健全水质检测制度，按照国家规定的检测项目、检测频率和有关标准、方法，对原水、出厂水、管网水和用户终端水等进行水质检测，保证供水水质达到国家规定的标准，每月向本级人民政府住房和城乡建设主管部门报告检测结果并向社会公开水质信息。 -/
def norm_4b196dc35cd1_14 : Norm := ⟨"城市供水单位", "建立健全水质检测制度，按照国家规定的检测项目、检测频率和有关标准、方法，对原水、出厂水、管网水和用户终端水等进行水质检测，保证供水水质达到国家规定的标准，每月向本级人民政府住房和城乡建设主管部门报告检测结果并向社会公开水质信息", .require⟩
theorem cases_4b196dc35cd1_14 : Cases norm_4b196dc35cd1_14 .aligned .opposed := obligation _ _

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
-/
/- 原文节选　第五条　各级人民政府应当根据城市发展进程，增加市容和环境卫生公共设施投入，完善市容和环境卫生基础设施。 -/
def norm_a49dbf7bc2f6_5 : Norm := ⟨"各级人民政府", "根据城市发展进程，增加市容和环境卫生公共设施投入，完善市容和环境卫生基础设施", .require⟩
theorem cases_a49dbf7bc2f6_5 : Cases norm_a49dbf7bc2f6_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何组织和个人应当维护城市市容和环境卫生整洁、爱护城市公共设施，并有权对损害、破坏城市市容和环境卫生的行为进行劝阻、投诉和举报。 -/
def norm_a49dbf7bc2f6_7 : Norm := ⟨"任何组织和个人", "维护城市市容和环境卫生整洁、爱护城市公共设施，并有权对损害、破坏城市市容和环境卫生的行为进行劝阻、投诉和举报", .require⟩
theorem cases_a49dbf7bc2f6_7 : Cases norm_a49dbf7bc2f6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市市容和环境卫生主管部门应当加强对责任区城市市容和环境卫生的监督管理，并定期组织检查。 -/
def norm_a49dbf7bc2f6_11 : Norm := ⟨"城市市容和环境卫生主管部门", "加强对责任区城市市容和环境卫生的监督管理，并定期组织检查", .require⟩
theorem cases_a49dbf7bc2f6_11 : Cases norm_a49dbf7bc2f6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何组织和个人不得在城市道路及两侧、广场、地下通道、绿地、公园等公共场地堆放物料和搭建建（构）筑物或者其他设施。 -/
def norm_a49dbf7bc2f6_16 : Norm := ⟨"任何组织和个人", "在城市道路及两侧、广场、地下通道、绿地、公园等公共场地堆放物料和搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_a49dbf7bc2f6_16 : Cases norm_a49dbf7bc2f6_16 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　环境卫生作业单位应当在规定的时间对道路和公共场所进行保洁，将垃圾运送到垃圾转运站。 -/
def norm_a49dbf7bc2f6_30 : Norm := ⟨"环境卫生作业单位", "在规定的时间对道路和公共场所进行保洁，将垃圾运送到垃圾转运站", .require⟩
theorem cases_a49dbf7bc2f6_30 : Cases norm_a49dbf7bc2f6_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何组织和个人不得在城市建成区的道路、居民区和其他公共区域搭设灵棚，抛撒、焚烧丧葬祭奠物品。 -/
def norm_a49dbf7bc2f6_34 : Norm := ⟨"任何组织和个人", "在城市建成区的道路、居民区和其他公共区域搭设灵棚，抛撒、焚烧丧葬祭奠物品", .forbid⟩
theorem cases_a49dbf7bc2f6_34 : Cases norm_a49dbf7bc2f6_34 .opposed .aligned := prohibition _ _

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
-/
/- 原文节选　第二十三条　排水主管部门应当依法对排水户进行监督检查，并将检查情况及结果向社会公开。 -/
def norm_b81ffa0b4bf9_23 : Norm := ⟨"排水主管部门", "依法对排水户进行监督检查，并将检查情况及结果向社会公开", .require⟩
theorem cases_b81ffa0b4bf9_23 : Cases norm_b81ffa0b4bf9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　排水户和个人应当按照国家有关规定缴纳污水处理费。 -/
def norm_b81ffa0b4bf9_25 : Norm := ⟨"排水户和个人", "按照国家有关规定缴纳污水处理费", .require⟩
theorem cases_b81ffa0b4bf9_25 : Cases norm_b81ffa0b4bf9_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　污水处理设施运行维护单位应当依照法律、法规和运营合同运行维护，按照国家有关规定检测进出水水质、污泥泥质，定期向排水主管部门、生态环境主管部门报送污水处理水质和水量、泥量去向和用途、主要污染物削减量等信息，并定期向社会公开。 -/
def norm_b81ffa0b4bf9_30 : Norm := ⟨"污水处理设施运行维护单位", "依照法律、法规和运营合同运行维护，按照国家有关规定检测进出水水质、污泥泥质，定期向排水主管部门、生态环境主管部门报送污水处理水质和水量、泥量去向和用途、主要污染物削减量等信息，并定期向社会公开", .require⟩
theorem cases_b81ffa0b4bf9_30 : Cases norm_b81ffa0b4bf9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　排水设施运行维护单位应当制定排水防涝等突发事件应急预案，配备救援器材设备，定期组织演练和培训。 -/
def norm_b81ffa0b4bf9_33 : Norm := ⟨"排水设施运行维护单位", "制定排水防涝等突发事件应急预案，配备救援器材设备，定期组织演练和培训", .require⟩
theorem cases_b81ffa0b4bf9_33 : Cases norm_b81ffa0b4bf9_33 .aligned .opposed := obligation _ _

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
-/
/- 原文节选　第九条　行道树管护单位应当建立行道树管理养护制度，按照相关技术规范对行道树进行日常养护和病虫害防治。 -/
def norm_d6cce980cd24_9 : Norm := ⟨"行道树管护单位", "建立行道树管理养护制度，按照相关技术规范对行道树进行日常养护和病虫害防治", .require⟩
theorem cases_d6cce980cd24_9 : Cases norm_d6cce980cd24_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得擅自更换行道树。 -/
def norm_d6cce980cd24_11 : Norm := ⟨"任何单位和个人", "擅自更换行道树", .forbid⟩
theorem cases_d6cce980cd24_11 : Cases norm_d6cce980cd24_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　任何单位和个人不得擅自移植行道树。 -/
def norm_d6cce980cd24_12 : Norm := ⟨"任何单位和个人", "擅自移植行道树", .forbid⟩
theorem cases_d6cce980cd24_12 : Cases norm_d6cce980cd24_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　任何单位和个人不得擅自砍伐行道树。 -/
def norm_d6cce980cd24_13 : Norm := ⟨"任何单位和个人", "擅自砍伐行道树", .forbid⟩
theorem cases_d6cce980cd24_13 : Cases norm_d6cce980cd24_13 .opposed .aligned := prohibition _ _

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
-/
/- 原文节选　第十五条　开采矿山的企业应当落实主体责任，按照“边开采、边治理、边恢复”的原则，做好扬尘污染防治、绿色矿山建设和矿山恢复治理等工作。 -/
def norm_85a8039595e2_15 : Norm := ⟨"开采矿山的企业", "落实主体责任，按照“边开采、边治理、边恢复”的原则，做好扬尘污染防治、绿色矿山建设和矿山恢复治理等工作", .require⟩
theorem cases_85a8039595e2_15 : Cases norm_85a8039595e2_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　燃煤单位应当采用除尘、脱硫、脱硝、脱汞等大气污染物协同控制的技术和装置，减少大气污染物的排放。 -/
def norm_85a8039595e2_20 : Norm := ⟨"燃煤单位", "采用除尘、脱硫、脱硝、脱汞等大气污染物协同控制的技术和装置，减少大气污染物的排放", .require⟩
theorem cases_85a8039595e2_20 : Cases norm_85a8039595e2_20 .aligned .opposed := obligation _ _

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
-/
/- 原文节选　第十二条　热线工作机构应当与110、119、120、122等紧急热线和水电气热等公共事业服务热线建立联动机制。 -/
def norm_fab52d7cb7af_12 : Norm := ⟨"热线工作机构", "与110、119、120、122等紧急热线和水电气热等公共事业服务热线建立联动机制", .require⟩
theorem cases_fab52d7cb7af_12 : Cases norm_fab52d7cb7af_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　热线工作机构应当会同各承办单位建立、维护热线知识库，逐步实现自助查询功能，为诉求人提供便民服务。 -/
def norm_fab52d7cb7af_13 : Norm := ⟨"热线工作机构", "会同各承办单位建立、维护热线知识库，逐步实现自助查询功能，为诉求人提供便民服务", .require⟩
theorem cases_fab52d7cb7af_13 : Cases norm_fab52d7cb7af_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　承办单位应当根据热线平台应急管理服务需要，在热线接听中心设置专家座席。 -/
def norm_fab52d7cb7af_14 : Norm := ⟨"承办单位", "根据热线平台应急管理服务需要，在热线接听中心设置专家座席", .require⟩
theorem cases_fab52d7cb7af_14 : Cases norm_fab52d7cb7af_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　热线工作机构应当回访诉求人。 -/
def norm_fab52d7cb7af_20 : Norm := ⟨"热线工作机构", "回访诉求人", .require⟩
theorem cases_fab52d7cb7af_20 : Cases norm_fab52d7cb7af_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　热线工作机构应当落实信息安全责任，分级做好平台建设运营安全保障工作，依法保护国家秘密、商业秘密和个人隐私。 -/
def norm_fab52d7cb7af_21 : Norm := ⟨"热线工作机构", "落实信息安全责任，分级做好平台建设运营安全保障工作，依法保护国家秘密、商业秘密和个人隐私", .require⟩
theorem cases_fab52d7cb7af_21 : Cases norm_fab52d7cb7af_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　热线工作机构应当对诉求受理与办理数据进行统计汇总，对社情民意和事关经济社会发展的信息等进行动态监测和常态化数据分析研判，定期形成分析报告，为政务服务和社会治理提供决策参考。 -/
def norm_fab52d7cb7af_22 : Norm := ⟨"热线工作机构", "对诉求受理与办理数据进行统计汇总，对社情民意和事关经济社会发展的信息等进行动态监测和常态化数据分析研判，定期形成分析报告，为政务服务和社会治理提供决策参考", .require⟩
theorem cases_fab52d7cb7af_22 : Cases norm_fab52d7cb7af_22 .aligned .opposed := obligation _ _

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
-/
/- 原文节选　第十一条　应急预案制定机关和重点防控单位应当通过实战化演练、桌面推演等方式组织开展应急演练，并根据需要和情势变化适时修订应急预案。 -/
def norm_aaaf00b61ab1_11 : Norm := ⟨"应急预案制定机关和重点防控单位", "通过实战化演练、桌面推演等方式组织开展应急演练，并根据需要和情势变化适时修订应急预案", .require⟩
theorem cases_aaaf00b61ab1_11 : Cases norm_aaaf00b61ab1_11 .aligned .opposed := obligation _ _

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
-/
/- 原文节选　第六条　登记机关应当将登记的校外托管机构名单及其登记信息在信用信息平台上予以公开，并及时依法公开校外托管机构的年报或者年检情况。 -/
def norm_de3ca5baed3b_6 : Norm := ⟨"登记机关", "将登记的校外托管机构名单及其登记信息在信用信息平台上予以公开，并及时依法公开校外托管机构的年报或者年检情况", .require⟩
theorem cases_de3ca5baed3b_6 : Cases norm_de3ca5baed3b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　学校应当定期对本校学生参加校外托管机构的情况进行统计，并报所在地人民政府教育行政部门，发现本校学生所在校外托管机构存在安全隐患或者其他不利于学生成长的问题，及时报告有关部门或者机构。 -/
def norm_de3ca5baed3b_7 : Norm := ⟨"学校", "定期对本校学生参加校外托管机构的情况进行统计，并报所在地人民政府教育行政部门，发现本校学生所在校外托管机构存在安全隐患或者其他不利于学生成长的问题，及时报告有关部门或者机构", .require⟩
theorem cases_de3ca5baed3b_7 : Cases norm_de3ca5baed3b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　校外托管机构应当保证学生托管期间始终有工作人员照看，有女学生的，配备女性工作人员。 -/
def norm_de3ca5baed3b_10 : Norm := ⟨"校外托管机构", "保证学生托管期间始终有工作人员照看，有女学生的，配备女性工作人员", .require⟩
theorem cases_de3ca5baed3b_10 : Cases norm_de3ca5baed3b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　校外托管机构应当对托管学生登记造册，并将学生名册及专门接送人员信息在每学期开学后一个月内提交学生所在学校，信息发生变动的，及时报送变动情况。 -/
def norm_de3ca5baed3b_12 : Norm := ⟨"校外托管机构", "对托管学生登记造册，并将学生名册及专门接送人员信息在每学期开学后一个月内提交学生所在学校，信息发生变动的，及时报送变动情况", .require⟩
theorem cases_de3ca5baed3b_12 : Cases norm_de3ca5baed3b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　校外托管机构应当加强对托管学生的日常管护，预防和避免托管学生性侵、暴力等侵害事件发生，教育、引导托管学生遵守公共秩序，避免干扰所在区域其他居民的正常生活。 -/
def norm_de3ca5baed3b_13 : Norm := ⟨"校外托管机构", "加强对托管学生的日常管护，预防和避免托管学生性侵、暴力等侵害事件发生，教育、引导托管学生遵守公共秩序，避免干扰所在区域其他居民的正常生活", .require⟩
theorem cases_de3ca5baed3b_13 : Cases norm_de3ca5baed3b_13 .aligned .opposed := obligation _ _

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
-/
/- 原文节选　第十二条　旗县级人民政府应当根据需要在本行政区域内苏木乡镇、嘎查村建立植被管护组织，确定管护人员，制定并执行植被管护、考核和奖惩制度。 -/
def norm_9fc27101db85_12 : Norm := ⟨"旗县级人民政府", "根据需要在本行政区域内苏木乡镇、嘎查村建立植被管护组织，确定管护人员，制定并执行植被管护、考核和奖惩制度", .require⟩
theorem cases_9fc27101db85_12 : Cases norm_9fc27101db85_12 .aligned .opposed := obligation _ _

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
-/
/- 原文节选　第十三条　殡仪服务人员应当遵守法律法规，接受民政部门监管，公开服务项目、收费标准等内容，积极宣传绿色、文明殡葬。 -/
def norm_bb92fda25d60_13 : Norm := ⟨"殡仪服务人员", "遵守法律法规，接受民政部门监管，公开服务项目、收费标准等内容，积极宣传绿色、文明殡葬", .require⟩
theorem cases_bb92fda25d60_13 : Cases norm_bb92fda25d60_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　婚姻登记机关应当建设颁证场所，免费举办结婚登记颁证仪式，开展婚姻家庭辅导，宣传移风易俗政策，鼓励当事人婚事新办。 -/
def norm_bb92fda25d60_22 : Norm := ⟨"婚姻登记机关", "建设颁证场所，免费举办结婚登记颁证仪式，开展婚姻家庭辅导，宣传移风易俗政策，鼓励当事人婚事新办", .require⟩
theorem cases_bb92fda25d60_22 : Cases norm_bb92fda25d60_22 .aligned .opposed := obligation _ _

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
-/
/- 原文节选　第七条　蒙古族音乐类非物质文化遗产项目保护单位应当采取五线谱、简谱、照相、书籍、电子文档、文字、图片、录音、录像等方式，全面记录该项目代表性传承人掌握的非物质文化遗产表现形式、技术和知识等，有计划地征集并保管代表性传承人的代表作品，建立有关档案。 -/
def norm_66e3dd7090ab_7 : Norm := ⟨"蒙古族音乐类非物质文化遗产项目保护单位", "采取五线谱、简谱、照相、书籍、电子文档、文字、图片、录音、录像等方式，全面记录该项目代表性传承人掌握的非物质文化遗产表现形式、技术和知识等，有计划地征集并保管代表性传承人的代表作品，建立有关档案", .require⟩
theorem cases_66e3dd7090ab_7 : Cases norm_66e3dd7090ab_7 .aligned .opposed := obligation _ _

end LocalLaw.Duty
