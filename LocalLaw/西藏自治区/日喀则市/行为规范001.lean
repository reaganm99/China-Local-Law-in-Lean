import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
-/
/- 原文节选　第二十九条　市人大常委会办事机构应当及时协调新闻媒体对执法检查活动开展宣传报道。 -/
def norm_a497df2b440f_29 : Norm := ⟨"市人大常委会办事机构", "及时协调新闻媒体对执法检查活动开展宣传报道", .require⟩
theorem cases_a497df2b440f_29 : Cases norm_a497df2b440f_29 .aligned .opposed := obligation _ _

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
-/
/- 原文节选　第三十五条　常务委员会组成人员应当认真准备审议意见。 -/
def norm_f515d6b96ae2_35 : Norm := ⟨"常务委员会组成人员", "认真准备审议意见", .require⟩
theorem cases_f515d6b96ae2_35 : Cases norm_f515d6b96ae2_35 .aligned .opposed := obligation _ _

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
-/
/- 原文节选　第五条　市人民代表大会代表应当按时出席市人民代表大会会议。 -/
def norm_64f67de40245_5 : Norm := ⟨"市人民代表大会代表", "按时出席市人民代表大会会议", .require⟩
theorem cases_64f67de40245_5 : Cases norm_64f67de40245_5 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　调查委员会应当及时向市人民代表大会提出调查报告。 -/
def norm_64f67de40245_54 : Norm := ⟨"调查委员会", "及时向市人民代表大会提出调查报告", .require⟩
theorem cases_64f67de40245_54 : Cases norm_64f67de40245_54 .aligned .opposed := obligation _ _

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
-/
/- 原文节选　第八条　城市管理部门应当通过广播、电视、报刊、网络等公共媒体，加强“门前三包”责任制管理的宣传教育，提高公民参与管理的意识。 -/
def norm_fc4cb7b49f83_8 : Norm := ⟨"城市管理部门", "通过广播、电视、报刊、网络等公共媒体，加强“门前三包”责任制管理的宣传教育，提高公民参与管理的意识", .require⟩
theorem cases_fc4cb7b49f83_8 : Cases norm_fc4cb7b49f83_8 .aligned .opposed := obligation _ _

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
-/
/- 原文节选　第四十条　各级人民政府应当加强对乡、村庄规划建设的指导，鼓励适度集中建设村民住宅。 -/
def norm_0ad143170747_40 : Norm := ⟨"各级人民政府", "加强对乡、村庄规划建设的指导，鼓励适度集中建设村民住宅", .require⟩
theorem cases_0ad143170747_40 : Cases norm_0ad143170747_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府及其城乡规划主管部门应当加强对本行政区域内城乡规划制定、审批、实施、修改的监督检查。 -/
def norm_0ad143170747_46 : Norm := ⟨"县级以上人民政府及其城乡规划主管部门", "加强对本行政区域内城乡规划制定、审批、实施、修改的监督检查", .require⟩
theorem cases_0ad143170747_46 : Cases norm_0ad143170747_46 .aligned .opposed := obligation _ _

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
-/
/- 原文节选　第十四条　城市管理主管部门应当完善休憩、文化、科普、阅读、健身等配套服务设施，提升城市公园服务功能。 -/
def norm_59fb2faa2dd2_14 : Norm := ⟨"城市管理主管部门", "完善休憩、文化、科普、阅读、健身等配套服务设施，提升城市公园服务功能", .require⟩
theorem cases_59fb2faa2dd2_14 : Cases norm_59fb2faa2dd2_14 .aligned .opposed := obligation _ _

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
-/
/- 原文节选　第二十五条　任何单位和个人不得擅自占用城市道路、人行天桥、地下通道、广场、公园及其他公共场所摆摊设点或者销售商品。 -/
def norm_1dd3474418d0_25 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、人行天桥、地下通道、广场、公园及其他公共场所摆摊设点或者销售商品", .forbid⟩
theorem cases_1dd3474418d0_25 : Cases norm_1dd3474418d0_25 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　城市管理主管部门应当及时清理城市行道树死株和危树危枝，补植缺株、空株，维护城市容貌，保障公众人身、财产安全。 -/
def norm_1dd3474418d0_36 : Norm := ⟨"城市管理主管部门", "及时清理城市行道树死株和危树危枝，补植缺株、空株，维护城市容貌，保障公众人身、财产安全", .require⟩
theorem cases_1dd3474418d0_36 : Cases norm_1dd3474418d0_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　道路以及公共场所的清扫作业单位应当按照作业规范和环境卫生标准的要求，定时清扫，及时保洁。 -/
def norm_1dd3474418d0_38 : Norm := ⟨"道路以及公共场所的清扫作业单位", "按照作业规范和环境卫生标准的要求，定时清扫，及时保洁", .require⟩
theorem cases_1dd3474418d0_38 : Cases norm_1dd3474418d0_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　产生生活垃圾的单位和个人应当缴纳生活垃圾处理费，具体标准由市、县（区）人民政府制定，并向社会公布。 -/
def norm_1dd3474418d0_40 : Norm := ⟨"产生生活垃圾的单位和个人", "缴纳生活垃圾处理费，具体标准由市、县（区）人民政府制定，并向社会公布", .require⟩
theorem cases_1dd3474418d0_40 : Cases norm_1dd3474418d0_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城市管理主管部门应当落实行政执法责任制，坚持执法与疏导、管理与服务、处罚与教育相结合，严格规范公正文明执法。 -/
def norm_1dd3474418d0_44 : Norm := ⟨"城市管理主管部门", "落实行政执法责任制，坚持执法与疏导、管理与服务、处罚与教育相结合，严格规范公正文明执法", .require⟩
theorem cases_1dd3474418d0_44 : Cases norm_1dd3474418d0_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　城市管理主管部门应当与公安、住房城乡建设、生态环境、自然资源、市场监管、文化旅游等部门建立行政执法信息互通共享机制，开展联合执法活动，共同推进城市管理工作。 -/
def norm_1dd3474418d0_48 : Norm := ⟨"城市管理主管部门", "与公安、住房城乡建设、生态环境、自然资源、市场监管、文化旅游等部门建立行政执法信息互通共享机制，开展联合执法活动，共同推进城市管理工作", .require⟩
theorem cases_1dd3474418d0_48 : Cases norm_1dd3474418d0_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　城市管理主管部门应当将行政处罚信息纳入城市管理执法信息共享平台，通过政府网站等方式依法予以公开。 -/
def norm_1dd3474418d0_50 : Norm := ⟨"城市管理主管部门", "将行政处罚信息纳入城市管理执法信息共享平台，通过政府网站等方式依法予以公开", .require⟩
theorem cases_1dd3474418d0_50 : Cases norm_1dd3474418d0_50 .aligned .opposed := obligation _ _

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
-/
/- 原文节选　第十六条　城镇供水企业应当按照国家标准对供水设施设定安全保护范围，在安全保护范围内设置安全警示标志，并采取保护措施。 -/
def norm_ce05725505c1_16 : Norm := ⟨"城镇供水企业", "按照国家标准对供水设施设定安全保护范围，在安全保护范围内设置安全警示标志，并采取保护措施", .require⟩
theorem cases_ce05725505c1_16 : Cases norm_ce05725505c1_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供水主管部门应当保持室外公共消防供水设施的完好有效，所需经费纳入同级人民政府财政预算。 -/
def norm_ce05725505c1_21 : Norm := ⟨"供水主管部门", "保持室外公共消防供水设施的完好有效，所需经费纳入同级人民政府财政预算", .require⟩
theorem cases_ce05725505c1_21 : Cases norm_ce05725505c1_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城镇供水企业应当与用户实行一户一表结算，定期抄表计量，由城镇供水企业与用户直接结算。 -/
def norm_ce05725505c1_31 : Norm := ⟨"城镇供水企业", "与用户实行一户一表结算，定期抄表计量，由城镇供水企业与用户直接结算", .require⟩
theorem cases_ce05725505c1_31 : Cases norm_ce05725505c1_31 .aligned .opposed := obligation _ _

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
-/
/- 原文节选　第二十五条　城市管理部门应当通过公开招标、委托、特许经营等方式，确定符合条件的维护运营单位对公共排水与污水处理设施进行维护运营。 -/
def norm_923ae85274b8_25 : Norm := ⟨"城市管理部门", "通过公开招标、委托、特许经营等方式，确定符合条件的维护运营单位对公共排水与污水处理设施进行维护运营", .require⟩
theorem cases_923ae85274b8_25 : Cases norm_923ae85274b8_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　维护运营单位应当对公共排水与污水处理设施适时进行巡查、维护，并建立工作台账和档案，保证窨井盖等各项设施完好、畅通，安全运行。 -/
def norm_923ae85274b8_26 : Norm := ⟨"维护运营单位", "对公共排水与污水处理设施适时进行巡查、维护，并建立工作台账和档案，保证窨井盖等各项设施完好、畅通，安全运行", .require⟩
theorem cases_923ae85274b8_26 : Cases norm_923ae85274b8_26 .aligned .opposed := obligation _ _

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
-/
/- 原文节选　第十一条　公民应当自觉遵守市民文明公约，培育文明意识，遵守社会公德、恪守职业道德、弘扬家庭美德、提升个人品德，积极参与文明行为促进工作。 -/
def norm_70d7f58dc077_11 : Norm := ⟨"公民", "自觉遵守市民文明公约，培育文明意识，遵守社会公德、恪守职业道德、弘扬家庭美德、提升个人品德，积极参与文明行为促进工作", .require⟩
theorem cases_70d7f58dc077_11 : Cases norm_70d7f58dc077_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公民应当培育和传承尊老爱幼、互敬互爱、男女平等、勤俭持家、邻里和睦等家教家风。 -/
def norm_70d7f58dc077_21 : Norm := ⟨"公民", "培育和传承尊老爱幼、互敬互爱、男女平等、勤俭持家、邻里和睦等家教家风", .require⟩
theorem cases_70d7f58dc077_21 : Cases norm_70d7f58dc077_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当组织开展新时代文明实践活动，发展文明实践志愿服务队伍，宣传科学理论和政策、丰富活跃文化生活、推动移风易俗，提高群众思想觉悟、道德水准、文明素养和法治观念。 -/
def norm_70d7f58dc077_22 : Norm := ⟨"各级人民政府", "组织开展新时代文明实践活动，发展文明实践志愿服务队伍，宣传科学理论和政策、丰富活跃文化生活、推动移风易俗，提高群众思想觉悟、道德水准、文明素养和法治观念", .require⟩
theorem cases_70d7f58dc077_22 : Cases norm_70d7f58dc077_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　有关行政执法部门应当加强对不文明行为的日常检查，及时发现、劝阻、制止、查处不文明行为，建立查处不文明行为的执法信息共享机制。 -/
def norm_70d7f58dc077_25 : Norm := ⟨"有关行政执法部门", "加强对不文明行为的日常检查，及时发现、劝阻、制止、查处不文明行为，建立查处不文明行为的执法信息共享机制", .require⟩
theorem cases_70d7f58dc077_25 : Cases norm_70d7f58dc077_25 .aligned .opposed := obligation _ _

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
-/
/- 原文节选　第二十四条　任何单位和个人不得伪造、涂改、倒卖、出租、出借或者以其他方式非法转让河道采砂许可证。 -/
def norm_014df20eb905_24 : Norm := ⟨"任何单位和个人", "伪造、涂改、倒卖、出租、出借或者以其他方式非法转让河道采砂许可证", .forbid⟩
theorem cases_014df20eb905_24 : Cases norm_014df20eb905_24 .opposed .aligned := prohibition _ _

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
-/
/- 原文节选　第二十三条　业主委员会应当与业主大会选聘的物业服务人签订书面的物业服务合同。 -/
def norm_b6f896f333dd_23 : Norm := ⟨"业主委员会", "与业主大会选聘的物业服务人签订书面的物业服务合同", .require⟩
theorem cases_b6f896f333dd_23 : Cases norm_b6f896f333dd_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　业主应当按照约定向物业服务人支付物业费。 -/
def norm_b6f896f333dd_28 : Norm := ⟨"业主", "按照约定向物业服务人支付物业费", .require⟩
theorem cases_b6f896f333dd_28 : Cases norm_b6f896f333dd_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　业主应当依照国家有关规定，足额交纳专项维修资金。 -/
def norm_b6f896f333dd_34 : Norm := ⟨"业主", "依照国家有关规定，足额交纳专项维修资金", .require⟩
theorem cases_b6f896f333dd_34 : Cases norm_b6f896f333dd_34 .aligned .opposed := obligation _ _

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
-/
/- 原文节选　第八条　民族宗教部门及其寺庙管理委员会应当指导寺庙将养犬管理纳入寺规僧约，引导僧尼养成健康的养犬习惯，支持相关部门做好流浪犬收容工作。 -/
def norm_9595ac088bfd_8 : Norm := ⟨"民族宗教部门及其寺庙管理委员会", "指导寺庙将养犬管理纳入寺规僧约，引导僧尼养成健康的养犬习惯，支持相关部门做好流浪犬收容工作", .require⟩
theorem cases_9595ac088bfd_8 : Cases norm_9595ac088bfd_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公安机关应当会同有关部门开展依法、文明、科学养犬的宣传教育，加强对村（居）民委员会、业主委员会等基层组织养犬自治管理的指导。 -/
def norm_9595ac088bfd_9 : Norm := ⟨"公安机关", "会同有关部门开展依法、文明、科学养犬的宣传教育，加强对村（居）民委员会、业主委员会等基层组织养犬自治管理的指导", .require⟩
theorem cases_9595ac088bfd_9 : Cases norm_9595ac088bfd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公安机关应当建立违法养犬行为和不文明养犬行为举报制度，公布举报电话或者邮箱，核实、查处举报事项，并为举报人保密。 -/
def norm_9595ac088bfd_11 : Norm := ⟨"公安机关", "建立违法养犬行为和不文明养犬行为举报制度，公布举报电话或者邮箱，核实、查处举报事项，并为举报人保密", .require⟩
theorem cases_9595ac088bfd_11 : Cases norm_9595ac088bfd_11 .aligned .opposed := obligation _ _

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
-/
/- 原文节选　第十四条　市人民政府生态环境主管部门应当科学布局水质监测断面，加强水质监测，监测信息及时向市人民政府报告。 -/
def norm_9b3688ca4533_14 : Norm := ⟨"市人民政府生态环境主管部门", "科学布局水质监测断面，加强水质监测，监测信息及时向市人民政府报告", .require⟩
theorem cases_9b3688ca4533_14 : Cases norm_9b3688ca4533_14 .aligned .opposed := obligation _ _

end LocalLaw.Duty
