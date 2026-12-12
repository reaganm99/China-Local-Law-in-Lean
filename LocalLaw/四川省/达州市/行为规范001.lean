import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
-/
/- 原文节选　第十一条　市人民代表大会及其常务委员会应当发挥在地方立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_3ff67212623f_11 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在地方立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_3ff67212623f_11 : Cases norm_3ff67212623f_11 .aligned .opposed := obligation _ _

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
-/
/- 原文节选　第四条　本市各级国家机关应当围绕建设万达开川渝统筹发展示范区和组团培育川东北省域经济副中心，加强与重庆市万州区、开州区和四川省南充市等毗邻区域的协同联动，共同优化营商环境。 -/
def norm_3940ffaaecd4_4 : Norm := ⟨"本市各级国家机关", "围绕建设万达开川渝统筹发展示范区和组团培育川东北省域经济副中心，加强与重庆市万州区、开州区和四川省南充市等毗邻区域的协同联动，共同优化营商环境", .require⟩
theorem cases_3940ffaaecd4_4 : Cases norm_3940ffaaecd4_4 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公共资源交易服务机构应当严格执行公共资源交易相关制度，依托公共资源交易平台，推行远程异地评标、不见面开标等方式，实现公共资源全流程电子化交易。 -/
def norm_3940ffaaecd4_16 : Norm := ⟨"公共资源交易服务机构", "严格执行公共资源交易相关制度，依托公共资源交易平台，推行远程异地评标、不见面开标等方式，实现公共资源全流程电子化交易", .require⟩
theorem cases_3940ffaaecd4_16 : Cases norm_3940ffaaecd4_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　生态环境部门应当提前提供建设项目环境影响评价政策咨询和服务，全程跟踪对接项目环境影响评价工作。 -/
def norm_3940ffaaecd4_28 : Norm := ⟨"生态环境部门", "提前提供建设项目环境影响评价政策咨询和服务，全程跟踪对接项目环境影响评价工作", .require⟩
theorem cases_3940ffaaecd4_28 : Cases norm_3940ffaaecd4_28 .aligned .opposed := obligation _ _

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
-/
/- 原文节选　第十四条　市人民政府住房城乡建设主管部门应当根据本条例组织制定市级传统村落评价认定指标体系，报市人民政府批准后实施。 -/
def norm_d2db3588535e_14 : Norm := ⟨"市人民政府住房城乡建设主管部门", "根据本条例组织制定市级传统村落评价认定指标体系，报市人民政府批准后实施", .require⟩
theorem cases_d2db3588535e_14 : Cases norm_d2db3588535e_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级人民政府应当在传统村落主要入口统一设置保护标志。 -/
def norm_d2db3588535e_24 : Norm := ⟨"县级人民政府", "在传统村落主要入口统一设置保护标志", .require⟩
theorem cases_d2db3588535e_24 : Cases norm_d2db3588535e_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级人民政府及其有关部门应当开展传统村落灾害的隐患排查、监测预警、预防治理工作，做好防火烧、防雷击、防腐蚀、防虫害、防水浸、防偷盗、防破坏和污水、垃圾无害化处理等日常管理工作。 -/
def norm_d2db3588535e_30 : Norm := ⟨"县级人民政府及其有关部门", "开展传统村落灾害的隐患排查、监测预警、预防治理工作，做好防火烧、防雷击、防腐蚀、防虫害、防水浸、防偷盗、防破坏和污水、垃圾无害化处理等日常管理工作", .require⟩
theorem cases_d2db3588535e_30 : Cases norm_d2db3588535e_30 .aligned .opposed := obligation _ _

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
-/
/- 原文节选　第十一条　商务部门应当会同自然资源规划等有关部门共同编制农贸市场专项规划，报同级人民政府批准后实施。 -/
def norm_f239a5ad7142_11 : Norm := ⟨"商务部门", "会同自然资源规划等有关部门共同编制农贸市场专项规划，报同级人民政府批准后实施", .require⟩
theorem cases_f239a5ad7142_11 : Cases norm_f239a5ad7142_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市级人民政府商务部门应当会同市场监督管理、住房城乡建设等有关部门，制定农贸市场建设及验收规范，报市人民政府批准后实施。 -/
def norm_f239a5ad7142_12 : Norm := ⟨"市级人民政府商务部门", "会同市场监督管理、住房城乡建设等有关部门，制定农贸市场建设及验收规范，报市人民政府批准后实施", .require⟩
theorem cases_f239a5ad7142_12 : Cases norm_f239a5ad7142_12 .aligned .opposed := obligation _ _

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
-/
/- 原文节选　第七条　停车场主管部门应当依据国土空间规划、城市综合交通体系规划，结合城市道路交通安全管理和城市建设发展需要，会同相关部门编制停车场专项规划，报经同级人民政府批准后实施。 -/
def norm_845971afebf1_7 : Norm := ⟨"停车场主管部门", "依据国土空间规划、城市综合交通体系规划，结合城市道路交通安全管理和城市建设发展需要，会同相关部门编制停车场专项规划，报经同级人民政府批准后实施", .require⟩
theorem cases_845971afebf1_7 : Cases norm_845971afebf1_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　停车场主管部门应当根据停车场专项规划和城市停车发展需求，会同有关部门制定本行政区域内公共停车场年度建设计划，报经同级人民政府批准后组织实施。 -/
def norm_845971afebf1_8 : Norm := ⟨"停车场主管部门", "根据停车场专项规划和城市停车发展需求，会同有关部门制定本行政区域内公共停车场年度建设计划，报经同级人民政府批准后组织实施", .require⟩
theorem cases_845971afebf1_8 : Cases norm_845971afebf1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　自然资源规划主管部门应当按照规定，根据区位特征、建设项目性质、停车需求，制定建设项目配建停车场的配建标准，适时动态调整，并及时向社会公布。 -/
def norm_845971afebf1_13 : Norm := ⟨"自然资源规划主管部门", "按照规定，根据区位特征、建设项目性质、停车需求，制定建设项目配建停车场的配建标准，适时动态调整，并及时向社会公布", .require⟩
theorem cases_845971afebf1_13 : Cases norm_845971afebf1_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当建立全市统一的智慧停车公共服务系统，实现数据采集、停车诱导、智能停车、收费管理的综合开发利用，提供停车引导、泊位共享、服务质量评价、违规停车投诉等便捷停车服务。 -/
def norm_845971afebf1_21 : Norm := ⟨"市人民政府", "建立全市统一的智慧停车公共服务系统，实现数据采集、停车诱导、智能停车、收费管理的综合开发利用，提供停车引导、泊位共享、服务质量评价、违规停车投诉等便捷停车服务", .require⟩
theorem cases_845971afebf1_21 : Cases norm_845971afebf1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　智慧停车公共服务系统的管理和使用单位应当依法履行数据安全保护义务，实施数据安全技术防护，定期开展数据安全风险评估，制定网络安全事件应急预案，及时处置安全事件。 -/
def norm_845971afebf1_23 : Norm := ⟨"智慧停车公共服务系统的管理和使用单位", "依法履行数据安全保护义务，实施数据安全技术防护，定期开展数据安全风险评估，制定网络安全事件应急预案，及时处置安全事件", .require⟩
theorem cases_845971afebf1_23 : Cases norm_845971afebf1_23 .aligned .opposed := obligation _ _

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
-/
/- 原文节选　第十二条　城市公共汽车客运设施的日常管理单位应当按照有关标准和规定对城市公共汽车客运设施进行管理和维护。 -/
def norm_a1349aab887a_12 : Norm := ⟨"城市公共汽车客运设施的日常管理单位", "按照有关标准和规定对城市公共汽车客运设施进行管理和维护", .require⟩
theorem cases_a1349aab887a_12 : Cases norm_a1349aab887a_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　运营企业应当使用符合国家规定标准的车辆，配备符合要求的相关服务设施和运营标识，按照规定对车辆进行维护和检测，保持车容车貌美观整洁和车辆技术状况良好。 -/
def norm_a1349aab887a_31 : Norm := ⟨"运营企业", "使用符合国家规定标准的车辆，配备符合要求的相关服务设施和运营标识，按照规定对车辆进行维护和检测，保持车容车貌美观整洁和车辆技术状况良好", .require⟩
theorem cases_a1349aab887a_31 : Cases norm_a1349aab887a_31 .aligned .opposed := obligation _ _

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
-/
/- 原文节选　第九条　市级人民政府文物主管部门应当开展巴遗址遗迹专项调查，组织有关专家进行评审。 -/
def norm_0938bb995836_9 : Norm := ⟨"市级人民政府文物主管部门", "开展巴遗址遗迹专项调查，组织有关专家进行评审", .require⟩
theorem cases_0938bb995836_9 : Cases norm_0938bb995836_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级人民政府文物主管部门应当定期对本行政区域内的巴遗址遗迹保护状况进行监测，提出监测评估报告，报送本级人民政府和市级人民政府文物主管部门。 -/
def norm_0938bb995836_16 : Norm := ⟨"县级人民政府文物主管部门", "定期对本行政区域内的巴遗址遗迹保护状况进行监测，提出监测评估报告，报送本级人民政府和市级人民政府文物主管部门", .require⟩
theorem cases_0938bb995836_16 : Cases norm_0938bb995836_16 .aligned .opposed := obligation _ _

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
-/
/- 原文节选　第七条　公民应当践行社会主义核心价值观，遵守法律、法规、公序良俗及其他文明行为规范，积极参与社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为。 -/
def norm_18b744163704_7 : Norm := ⟨"公民", "践行社会主义核心价值观，遵守法律、法规、公序良俗及其他文明行为规范，积极参与社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为", .require⟩
theorem cases_18b744163704_7 : Cases norm_18b744163704_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　国家机关应当在文明行为促进工作中发挥示范作用。 -/
def norm_18b744163704_13 : Norm := ⟨"国家机关", "在文明行为促进工作中发挥示范作用", .require⟩
theorem cases_18b744163704_13 : Cases norm_18b744163704_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　精神文明建设工作机构应当根据年度文明行为促进工作目标，加强对文明创建活动的指导，将文明行为促进工作纳入文明创建测评体系。 -/
def norm_18b744163704_18 : Norm := ⟨"精神文明建设工作机构", "根据年度文明行为促进工作目标，加强对文明创建活动的指导，将文明行为促进工作纳入文明创建测评体系", .require⟩
theorem cases_18b744163704_18 : Cases norm_18b744163704_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市管理部门应当会同自然资源和规划、住房和城乡建设部门，加强公共厕所、垃圾存放清运等环卫设施、场所的规划布局和建设。 -/
def norm_18b744163704_26 : Norm := ⟨"城市管理部门", "会同自然资源和规划、住房和城乡建设部门，加强公共厕所、垃圾存放清运等环卫设施、场所的规划布局和建设", .require⟩
theorem cases_18b744163704_26 : Cases norm_18b744163704_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公安机关交通管理部门应当加强道路交通法律法规和安全知识宣传教育，倡导文明出行，依法制止、纠正、处罚交通违法行为，强化机动车礼让行人、校车优先通行、公交车专用通道等标志与交通护栏的设置和管理。 -/
def norm_18b744163704_27 : Norm := ⟨"公安机关交通管理部门", "加强道路交通法律法规和安全知识宣传教育，倡导文明出行，依法制止、纠正、处罚交通违法行为，强化机动车礼让行人、校车优先通行、公交车专用通道等标志与交通护栏的设置和管理", .require⟩
theorem cases_18b744163704_27 : Cases norm_18b744163704_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　住房和城乡建设部门应当会同自然资源和规划、城市管理部门，加强城市和建制镇道路的人行道以及盲道、缘石坡道等无障碍设施的规划、建设和管理。 -/
def norm_18b744163704_28 : Norm := ⟨"住房和城乡建设部门", "会同自然资源和规划、城市管理部门，加强城市和建制镇道路的人行道以及盲道、缘石坡道等无障碍设施的规划、建设和管理", .require⟩
theorem cases_18b744163704_28 : Cases norm_18b744163704_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　卫生健康部门应当指导、督促在候机（车）厅室、体育场馆等人员密集的公共场所设置急救设备。 -/
def norm_18b744163704_29 : Norm := ⟨"卫生健康部门", "指导、督促在候机（车）厅室、体育场馆等人员密集的公共场所设置急救设备", .require⟩
theorem cases_18b744163704_29 : Cases norm_18b744163704_29 .aligned .opposed := obligation _ _

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
-/
/- 原文节选　第九条　物业服务行业组织应当建立物业服务行为准则、行业规范等制度，加强从业人员业务培训和行业自律管理，维护物业服务人的合法权益，促进物业服务行业规范健康可持续发展。 -/
def norm_098003c0081d_9 : Norm := ⟨"物业服务行业组织", "建立物业服务行为准则、行业规范等制度，加强从业人员业务培训和行业自律管理，维护物业服务人的合法权益，促进物业服务行业规范健康可持续发展", .require⟩
theorem cases_098003c0081d_9 : Cases norm_098003c0081d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　业主委员会应当监督管理规约的实施，督促业主、物业使用人遵守管理规约，按照物业服务合同约定履行支付物业费等义务。 -/
def norm_098003c0081d_19 : Norm := ⟨"业主委员会", "监督管理规约的实施，督促业主、物业使用人遵守管理规约，按照物业服务合同约定履行支付物业费等义务", .require⟩
theorem cases_098003c0081d_19 : Cases norm_098003c0081d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　业主委员会成员应当向业主委员会提交年度履职报告。 -/
def norm_098003c0081d_20 : Norm := ⟨"业主委员会成员", "向业主委员会提交年度履职报告", .require⟩
theorem cases_098003c0081d_20 : Cases norm_098003c0081d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级人民政府住房城乡建设主管部门应当建立业主委员会成员履职负面清单。 -/
def norm_098003c0081d_25 : Norm := ⟨"县级人民政府住房城乡建设主管部门", "建立业主委员会成员履职负面清单", .require⟩
theorem cases_098003c0081d_25 : Cases norm_098003c0081d_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级人民政府住房城乡建设主管部门应当会同街道办事处（乡镇人民政府）定期组织开展物业服务人服务质量满意度测评。 -/
def norm_098003c0081d_37 : Norm := ⟨"县级人民政府住房城乡建设主管部门", "会同街道办事处（乡镇人民政府）定期组织开展物业服务人服务质量满意度测评", .require⟩
theorem cases_098003c0081d_37 : Cases norm_098003c0081d_37 .aligned .opposed := obligation _ _

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
-/
/- 原文节选　第八条　各级人民政府应当加强对红色文化遗存保护利用的宣传教育，增强公民的红色文化遗存保护意识。 -/
def norm_79bd50ab3973_8 : Norm := ⟨"各级人民政府", "加强对红色文化遗存保护利用的宣传教育，增强公民的红色文化遗存保护意识", .require⟩
theorem cases_79bd50ab3973_8 : Cases norm_79bd50ab3973_8 .aligned .opposed := obligation _ _

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
-/
/- 原文节选　第五条　达州市人民政府应当加强莲花湖湿地保护工作，并加大保护经费投入。 -/
def norm_720f7a871de1_5 : Norm := ⟨"达州市人民政府", "加强莲花湖湿地保护工作，并加大保护经费投入", .require⟩
theorem cases_720f7a871de1_5 : Cases norm_720f7a871de1_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　达州市人民政府及有关部门应当加强莲花湖湿地保护宣传教育，提高公民湿地保护意识。 -/
def norm_720f7a871de1_7 : Norm := ⟨"达州市人民政府及有关部门", "加强莲花湖湿地保护宣传教育，提高公民湿地保护意识", .require⟩
theorem cases_720f7a871de1_7 : Cases norm_720f7a871de1_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　达州市人民政府林业主管部门应当会同有关部门编制莲花湖湿地保护规划，报达州市人民政府批准后组织实施。 -/
def norm_720f7a871de1_9 : Norm := ⟨"达州市人民政府林业主管部门", "会同有关部门编制莲花湖湿地保护规划，报达州市人民政府批准后组织实施", .require⟩
theorem cases_720f7a871de1_9 : Cases norm_720f7a871de1_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　莲花湖湿地管理机构应当会同相关部门对莲花湖湿地核心保护区和周边保护区确定四至界线，设立界桩。 -/
def norm_720f7a871de1_20 : Norm := ⟨"莲花湖湿地管理机构", "会同相关部门对莲花湖湿地核心保护区和周边保护区确定四至界线，设立界桩", .require⟩
theorem cases_720f7a871de1_20 : Cases norm_720f7a871de1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　莲花湖湿地管理机构应当加强对莲花湖湿地管理、巡查，发现违法行为及时制止并向有关部门报告。 -/
def norm_720f7a871de1_21 : Norm := ⟨"莲花湖湿地管理机构", "加强对莲花湖湿地管理、巡查，发现违法行为及时制止并向有关部门报告", .require⟩
theorem cases_720f7a871de1_21 : Cases norm_720f7a871de1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　莲花湖湿地管理机构应当加强安全管理和生态保护，制定应急预案，设置防护设施和警示标识。 -/
def norm_720f7a871de1_22 : Norm := ⟨"莲花湖湿地管理机构", "加强安全管理和生态保护，制定应急预案，设置防护设施和警示标识", .require⟩
theorem cases_720f7a871de1_22 : Cases norm_720f7a871de1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　达州市人民政府林业主管部门应当会同相关部门建立健全莲花湖湿地资源监测体系，定期监测，建立档案。 -/
def norm_720f7a871de1_26 : Norm := ⟨"达州市人民政府林业主管部门", "会同相关部门建立健全莲花湖湿地资源监测体系，定期监测，建立档案", .require⟩
theorem cases_720f7a871de1_26 : Cases norm_720f7a871de1_26 .aligned .opposed := obligation _ _

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
-/
/- 原文节选　第十八条　市人民政府应当制定违法建设查处工作规程，明确违法建设认定标准和处置规范，区分不同类型实施分类处置。 -/
def norm_6ac9d1651f08_18 : Norm := ⟨"市人民政府", "制定违法建设查处工作规程，明确违法建设认定标准和处置规范，区分不同类型实施分类处置", .require⟩
theorem cases_6ac9d1651f08_18 : Cases norm_6ac9d1651f08_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　查处机关应当会同本级人民政府自然资源规划、住房城乡建设、市场监督管理、数据等部门（单位）建立违法建设治理信息共享机制，依托电子政务平台，推进违法建设治理信息系统建设，实现信息数据共享互通。 -/
def norm_6ac9d1651f08_27 : Norm := ⟨"查处机关", "会同本级人民政府自然资源规划、住房城乡建设、市场监督管理、数据等部门（单位）建立违法建设治理信息共享机制，依托电子政务平台，推进违法建设治理信息系统建设，实现信息数据共享互通", .require⟩
theorem cases_6ac9d1651f08_27 : Cases norm_6ac9d1651f08_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　不动产登记机构不得为违法建（构）筑物办理首次登记、变更登记、转移登记、抵押登记等手续。 -/
def norm_6ac9d1651f08_30 : Norm := ⟨"不动产登记机构", "为违法建（构）筑物办理首次登记、变更登记、转移登记、抵押登记等手续", .forbid⟩
theorem cases_6ac9d1651f08_30 : Cases norm_6ac9d1651f08_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　查处机关应当与供水、供电、供气等公用企事业单位依法建立行政执法协助机制。 -/
def norm_6ac9d1651f08_32 : Norm := ⟨"查处机关", "与供水、供电、供气等公用企事业单位依法建立行政执法协助机制", .require⟩
theorem cases_6ac9d1651f08_32 : Cases norm_6ac9d1651f08_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　查处机关应当依法将当事人拒不自行拆除违法建设等行政处罚、行政强制信息定期推送至公共信用信息系统。 -/
def norm_6ac9d1651f08_33 : Norm := ⟨"查处机关", "依法将当事人拒不自行拆除违法建设等行政处罚、行政强制信息定期推送至公共信用信息系统", .require⟩
theorem cases_6ac9d1651f08_33 : Cases norm_6ac9d1651f08_33 .aligned .opposed := obligation _ _

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
-/
/- 原文节选　第八条　中医药行业组织应当发挥行业自律作用，参与野生药用植物保护与利用工作，提供信息交流、技术培训、信用建设和咨询等服务。 -/
def norm_545de03d9714_8 : Norm := ⟨"中医药行业组织", "发挥行业自律作用，参与野生药用植物保护与利用工作，提供信息交流、技术培训、信用建设和咨询等服务", .require⟩
theorem cases_545de03d9714_8 : Cases norm_545de03d9714_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当定期组织有关行业主管部门开展野生药用植物资源调查，公布达州市重点保护野生药用植物。 -/
def norm_545de03d9714_9 : Norm := ⟨"市人民政府", "定期组织有关行业主管部门开展野生药用植物资源调查，公布达州市重点保护野生药用植物", .require⟩
theorem cases_545de03d9714_9 : Cases norm_545de03d9714_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　野生药用植物经营者应当依法办理营业执照，核准相应经营范围。 -/
def norm_545de03d9714_16 : Norm := ⟨"野生药用植物经营者", "依法办理营业执照，核准相应经营范围", .require⟩
theorem cases_545de03d9714_16 : Cases norm_545de03d9714_16 .aligned .opposed := obligation _ _

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
-/
/- 原文节选　第三十五条　保护区所在地相关企业事业单位应当编制污染事故应急预案，报所在地生态环境及相关主管部门备案，做好应急物资储备，并按照要求定期进行应急演练。 -/
def norm_2e4ec1da35e5_35 : Norm := ⟨"保护区所在地相关企业事业单位", "编制污染事故应急预案，报所在地生态环境及相关主管部门备案，做好应急物资储备，并按照要求定期进行应急演练", .require⟩
theorem cases_2e4ec1da35e5_35 : Cases norm_2e4ec1da35e5_35 .aligned .opposed := obligation _ _

end LocalLaw.Duty
