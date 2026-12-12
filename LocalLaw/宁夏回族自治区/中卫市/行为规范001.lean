import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
-/
/- 原文节选　第十一条　常务委员会法制工作机构应当督促立法规划和年度立法计划的落实。 -/
def norm_14fac2b78656_11 : Norm := ⟨"常务委员会法制工作机构", "督促立法规划和年度立法计划的落实", .require⟩
theorem cases_14fac2b78656_11 : Cases norm_14fac2b78656_11 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民代表大会及其常务委员会应当适时修改或者废止有关法规。 -/
def norm_14fac2b78656_47 : Norm := ⟨"市人民代表大会及其常务委员会", "适时修改或者废止有关法规", .require⟩
theorem cases_14fac2b78656_47 : Cases norm_14fac2b78656_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市人民政府及其有关部门应当加强对地方性法规的宣传，使公众了解法规的内容，提高法规的实施效果。 -/
def norm_14fac2b78656_54 : Norm := ⟨"市人民政府及其有关部门", "加强对地方性法规的宣传，使公众了解法规的内容，提高法规的实施效果", .require⟩
theorem cases_14fac2b78656_54 : Cases norm_14fac2b78656_54 .aligned .opposed := obligation _ _

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
-/
/- 原文节选　第十五条　公安交管部门应当结合城市道路交通状况、停车需求等实际，在不影响行人、车辆通行的情况下，设置道路内停车泊位。 -/
def norm_be880f346a46_15 : Norm := ⟨"公安交管部门", "结合城市道路交通状况、停车需求等实际，在不影响行人、车辆通行的情况下，设置道路内停车泊位", .require⟩
theorem cases_be880f346a46_15 : Cases norm_be880f346a46_15 .aligned .opposed := obligation _ _

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
-/
/- 原文节选　第十四条　饲养犬只的单位应当配备犬笼、犬舍、围墙等安全防护设施，安排专人饲养和管理犬只。 -/
def norm_b8e19ce71264_14 : Norm := ⟨"饲养犬只的单位", "配备犬笼、犬舍、围墙等安全防护设施，安排专人饲养和管理犬只", .require⟩
theorem cases_b8e19ce71264_14 : Cases norm_b8e19ce71264_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关应当建立养犬管理电子档案，与综合执法、农业农村、卫生健康、市场监管等部门和乡镇、村（居）民委员会实行登记、免疫及监管等信息共享。 -/
def norm_b8e19ce71264_15 : Norm := ⟨"公安机关", "建立养犬管理电子档案，与综合执法、农业农村、卫生健康、市场监管等部门和乡镇、村（居）民委员会实行登记、免疫及监管等信息共享", .require⟩
theorem cases_b8e19ce71264_15 : Cases norm_b8e19ce71264_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县（区）人民政府综合执法部门应当设立犬只收容场所或者委托社会组织、企业等对流浪犬和被没收的犬只进行收容管理。 -/
def norm_b8e19ce71264_21 : Norm := ⟨"县（区）人民政府综合执法部门", "设立犬只收容场所或者委托社会组织、企业等对流浪犬和被没收的犬只进行收容管理", .require⟩
theorem cases_b8e19ce71264_21 : Cases norm_b8e19ce71264_21 .aligned .opposed := obligation _ _

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
-/
/- 原文节选　第十九条　城乡供水单位应当建立健全管网档案制度，制定供水调度应急预案和维护供水管网及供水设施安全运行制度。 -/
def norm_c4b1c1c3b9c8_19 : Norm := ⟨"城乡供水单位", "建立健全管网档案制度，制定供水调度应急预案和维护供水管网及供水设施安全运行制度", .require⟩
theorem cases_c4b1c1c3b9c8_19 : Cases norm_c4b1c1c3b9c8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城乡供水单位应当建立供水设施巡查制度。 -/
def norm_c4b1c1c3b9c8_20 : Norm := ⟨"城乡供水单位", "建立供水设施巡查制度", .require⟩
theorem cases_c4b1c1c3b9c8_20 : Cases norm_c4b1c1c3b9c8_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自改装、迁移、拆除城乡公共供水设施。 -/
def norm_c4b1c1c3b9c8_23 : Norm := ⟨"任何单位和个人", "擅自改装、迁移、拆除城乡公共供水设施", .forbid⟩
theorem cases_c4b1c1c3b9c8_23 : Cases norm_c4b1c1c3b9c8_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　县（区）人民政府应当设立农村居民饮用水运营维护专项资金。 -/
def norm_c4b1c1c3b9c8_24 : Norm := ⟨"县（区）人民政府", "设立农村居民饮用水运营维护专项资金", .require⟩
theorem cases_c4b1c1c3b9c8_24 : Cases norm_c4b1c1c3b9c8_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　卫生健康行政主管部门应当通过政府网站、微信公众号等网络媒体向社会公布水质监测结果。 -/
def norm_c4b1c1c3b9c8_28 : Norm := ⟨"卫生健康行政主管部门", "通过政府网站、微信公众号等网络媒体向社会公布水质监测结果", .require⟩
theorem cases_c4b1c1c3b9c8_28 : Cases norm_c4b1c1c3b9c8_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　供水单位应当制定饮用水安全突发事件应急方案，报所在市、县（区）人民政府备案，并定期进行演练。 -/
def norm_c4b1c1c3b9c8_32 : Norm := ⟨"供水单位", "制定饮用水安全突发事件应急方案，报所在市、县（区）人民政府备案，并定期进行演练", .require⟩
theorem cases_c4b1c1c3b9c8_32 : Cases norm_c4b1c1c3b9c8_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　二次供水单位应当按照国家有关规定设置水压测试点，做好水压检测工作，保证供水水压不低于规定的供水水压标准，每月向住房和城乡建设、水行政主管部门报送水压检测数据。 -/
def norm_c4b1c1c3b9c8_34 : Norm := ⟨"二次供水单位", "按照国家有关规定设置水压测试点，做好水压检测工作，保证供水水压不低于规定的供水水压标准，每月向住房和城乡建设、水行政主管部门报送水压检测数据", .require⟩
theorem cases_c4b1c1c3b9c8_34 : Cases norm_c4b1c1c3b9c8_34 .aligned .opposed := obligation _ _

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
-/
/- 原文节选　第八条　公民应当增强爱国意识，维护国家安全、荣誉和利益。 -/
def norm_3f5cbf1f075b_8 : Norm := ⟨"公民", "增强爱国意识，维护国家安全、荣誉和利益", .require⟩
theorem cases_3f5cbf1f075b_8 : Cases norm_3f5cbf1f075b_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当尊法、学法、守法、用法，增强法治意识。 -/
def norm_3f5cbf1f075b_9 : Norm := ⟨"公民", "尊法、学法、守法、用法，增强法治意识", .require⟩
theorem cases_3f5cbf1f075b_9 : Cases norm_3f5cbf1f075b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当崇尚科学，相信科学，不参与封建迷信活动。 -/
def norm_3f5cbf1f075b_10 : Norm := ⟨"公民", "崇尚科学，相信科学，不参与封建迷信活动", .require⟩
theorem cases_3f5cbf1f075b_10 : Cases norm_3f5cbf1f075b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当爱护自然，爱护生态环境，不损害山水林田湖草沙等自然生态。 -/
def norm_3f5cbf1f075b_11 : Norm := ⟨"公民", "爱护自然，爱护生态环境，不损害山水林田湖草沙等自然生态", .require⟩
theorem cases_3f5cbf1f075b_11 : Cases norm_3f5cbf1f075b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公民应当相互尊重不同民族的风俗习惯，平等相待，和睦相处，维护民族团结。 -/
def norm_3f5cbf1f075b_12 : Norm := ⟨"公民", "相互尊重不同民族的风俗习惯，平等相待，和睦相处，维护民族团结", .require⟩
theorem cases_3f5cbf1f075b_12 : Cases norm_3f5cbf1f075b_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当持续加强对公民的法治宣传教育工作，提高公民的法治素养。 -/
def norm_3f5cbf1f075b_23 : Norm := ⟨"各级人民政府", "持续加强对公民的法治宣传教育工作，提高公民的法治素养", .require⟩
theorem cases_3f5cbf1f075b_23 : Cases norm_3f5cbf1f075b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当加强对公民的民族宗教政策宣传教育，营造民族团结、宗教和顺的社会氛围，推进民族团结进步。 -/
def norm_3f5cbf1f075b_24 : Norm := ⟨"各级人民政府", "加强对公民的民族宗教政策宣传教育，营造民族团结、宗教和顺的社会氛围，推进民族团结进步", .require⟩
theorem cases_3f5cbf1f075b_24 : Cases norm_3f5cbf1f075b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府有关部门应当强化政务管理与服务，优化服务流程，公开服务承诺，规范服务行为，促进文明管理与文明执法。 -/
def norm_3f5cbf1f075b_26 : Norm := ⟨"各级人民政府有关部门", "强化政务管理与服务，优化服务流程，公开服务承诺，规范服务行为，促进文明管理与文明执法", .require⟩
theorem cases_3f5cbf1f075b_26 : Cases norm_3f5cbf1f075b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市主管部门应当规范经营摊点，加强环境卫生服务与管理，维护城市文明形象。 -/
def norm_3f5cbf1f075b_29 : Norm := ⟨"城市主管部门", "规范经营摊点，加强环境卫生服务与管理，维护城市文明形象", .require⟩
theorem cases_3f5cbf1f075b_29 : Cases norm_3f5cbf1f075b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　旅游主管部门应当加强对旅游景区的监管，指导旅游景区规范管理、优化服务，完善旅游服务设施，及时查处拉客、宰客等欺骗、胁迫旅游者消费的违法行为。 -/
def norm_3f5cbf1f075b_30 : Norm := ⟨"旅游主管部门", "加强对旅游景区的监管，指导旅游景区规范管理、优化服务，完善旅游服务设施，及时查处拉客、宰客等欺骗、胁迫旅游者消费的违法行为", .require⟩
theorem cases_3f5cbf1f075b_30 : Cases norm_3f5cbf1f075b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　文化主管部门应当指导各类文化活动宣传文明行为，促进文明进步。 -/
def norm_3f5cbf1f075b_31 : Norm := ⟨"文化主管部门", "指导各类文化活动宣传文明行为，促进文明进步", .require⟩
theorem cases_3f5cbf1f075b_31 : Cases norm_3f5cbf1f075b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　交通运输主管部门应当加强公交车、出租车等运营单位和从业人员的监督管理，强化职业道德教育，提高从业人员的文明素质和服务水平。 -/
def norm_3f5cbf1f075b_32 : Norm := ⟨"交通运输主管部门", "加强公交车、出租车等运营单位和从业人员的监督管理，强化职业道德教育，提高从业人员的文明素质和服务水平", .require⟩
theorem cases_3f5cbf1f075b_32 : Cases norm_3f5cbf1f075b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　教育主管部门和教育机构应当加强社会主义核心价值观教育，培养学生文明行为，推进文明校园建设。 -/
def norm_3f5cbf1f075b_33 : Norm := ⟨"教育主管部门和教育机构", "加强社会主义核心价值观教育，培养学生文明行为，推进文明校园建设", .require⟩
theorem cases_3f5cbf1f075b_33 : Cases norm_3f5cbf1f075b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　民政主管部门应当加强志愿服务指导和支持，鼓励和规范志愿服务活动，依法保障志愿者、志愿服务组织、志愿服务对象的合法权益。 -/
def norm_3f5cbf1f075b_34 : Norm := ⟨"民政主管部门", "加强志愿服务指导和支持，鼓励和规范志愿服务活动，依法保障志愿者、志愿服务组织、志愿服务对象的合法权益", .require⟩
theorem cases_3f5cbf1f075b_34 : Cases norm_3f5cbf1f075b_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　住房和城乡建设主管部门应当加强物业服务企业管理，依法规范物业服务企业行为，监督物业服务企业依法开展服务。 -/
def norm_3f5cbf1f075b_35 : Norm := ⟨"住房和城乡建设主管部门", "加强物业服务企业管理，依法规范物业服务企业行为，监督物业服务企业依法开展服务", .require⟩
theorem cases_3f5cbf1f075b_35 : Cases norm_3f5cbf1f075b_35 .aligned .opposed := obligation _ _

end LocalLaw.Duty
