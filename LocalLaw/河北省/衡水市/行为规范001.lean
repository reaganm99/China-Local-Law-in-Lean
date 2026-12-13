import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。首句定义不拆解句内各行为，部分条号另在本文件末尾列出已复核分支，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
-/
/- 原文节选　第十条　饲养犬只的居民应当具有完全民事行为能力，有独户居住住所或者经常居所。 -/
def norm_12861f829f4b_10 : Norm := ⟨"饲养犬只的居民", "具有完全民事行为能力，有独户居住住所或者经常居所", .require⟩
theorem cases_12861f829f4b_10 : Cases norm_12861f829f4b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公安机关应当对养犬人提交的养犬申请材料进行审核。 -/
def norm_12861f829f4b_14 : Norm := ⟨"公安机关", "对养犬人提交的养犬申请材料进行审核", .require⟩
theorem cases_12861f829f4b_14 : Cases norm_12861f829f4b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公安机关应当建立养犬管理电子档案。 -/
def norm_12861f829f4b_18 : Norm := ⟨"公安机关", "建立养犬管理电子档案", .require⟩
theorem cases_12861f829f4b_18 : Cases norm_12861f829f4b_18 .aligned .opposed := obligation _ _

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
-/
/- 原文节选　第六条　家庭成员应当尊重、关心和照料老年人，树立优良家风，弘扬中华孝亲敬老文化和传统美德。 -/
def norm_43f60a68e5f4_6 : Norm := ⟨"家庭成员", "尊重、关心和照料老年人，树立优良家风，弘扬中华孝亲敬老文化和传统美德", .require⟩
theorem cases_43f60a68e5f4_6 : Cases norm_43f60a68e5f4_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　政府投资兴办的养老机构应当坚持公益性质，在满足特困人员集中供养需求的前提下，优先保障经济困难的孤寡、失能、高龄、独居、留守、计划生育特殊家庭等老年人的养老服务需求。 -/
def norm_43f60a68e5f4_24 : Norm := ⟨"政府投资兴办的养老机构", "坚持公益性质，在满足特困人员集中供养需求的前提下，优先保障经济困难的孤寡、失能、高龄、独居、留守、计划生育特殊家庭等老年人的养老服务需求", .require⟩
theorem cases_43f60a68e5f4_24 : Cases norm_43f60a68e5f4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　养老机构应当配备与服务、运营相适应的管理人员和专业技术人员，根据照料护理等级配备相应的养老服务人员。 -/
def norm_43f60a68e5f4_26 : Norm := ⟨"养老机构", "配备与服务、运营相适应的管理人员和专业技术人员，根据照料护理等级配备相应的养老服务人员", .require⟩
theorem cases_43f60a68e5f4_26 : Cases norm_43f60a68e5f4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　养老机构应当依法履行安全生产主体责任，加强安全管理，按照国家和本省有关规定，建立健全安全管理制度，完善安全管理长效工作机制。 -/
def norm_43f60a68e5f4_27 : Norm := ⟨"养老机构", "依法履行安全生产主体责任，加强安全管理，按照国家和本省有关规定，建立健全安全管理制度，完善安全管理长效工作机制", .require⟩
theorem cases_43f60a68e5f4_27 : Cases norm_43f60a68e5f4_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　医疗卫生机构应当落实基本公共卫生服务项目，建立老年人健康档案，完善家庭医生签约服务，为老年人提供疾病预防、健康检查、慢性病管理、合理用药指导等服务。 -/
def norm_43f60a68e5f4_33 : Norm := ⟨"医疗卫生机构", "落实基本公共卫生服务项目，建立老年人健康档案，完善家庭医生签约服务，为老年人提供疾病预防、健康检查、慢性病管理、合理用药指导等服务", .require⟩
theorem cases_43f60a68e5f4_33 : Cases norm_43f60a68e5f4_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　养老服务人员应当接受养老服务职业技能培训，提高养老服务能力和水平。 -/
def norm_43f60a68e5f4_39 : Norm := ⟨"养老服务人员", "接受养老服务职业技能培训，提高养老服务能力和水平", .require⟩
theorem cases_43f60a68e5f4_39 : Cases norm_43f60a68e5f4_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　民政部门应当建立养老机构等级评定和养老服务质量监测评估制度，定期组织有关方面专家或者委托相关社会组织、第三方专业机构等，按照养老服务相关标准对养老机构的环境、设施设备、运营管理和服务等进行等级评定和质量评估。 -/
def norm_43f60a68e5f4_45 : Norm := ⟨"民政部门", "建立养老机构等级评定和养老服务质量监测评估制度，定期组织有关方面专家或者委托相关社会组织、第三方专业机构等，按照养老服务相关标准对养老机构的环境、设施设备、运营管理和服务等进行等级评定和质量评估", .require⟩
theorem cases_43f60a68e5f4_45 : Cases norm_43f60a68e5f4_45 .aligned .opposed := obligation _ _

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
-/
/- 原文节选　第十四条　取用地下水的单位和个人应当依照国家取水许可和水资源税征收的相关规定，办理取水许可，严格按照用水计划取水，缴纳水资源税。 -/
def norm_c03a27a1bde6_14 : Norm := ⟨"取用地下水的单位和个人", "依照国家取水许可和水资源税征收的相关规定，办理取水许可，严格按照用水计划取水，缴纳水资源税", .require⟩
theorem cases_c03a27a1bde6_14 : Cases norm_c03a27a1bde6_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得侵占、毁坏或者擅自移动地下水监测设施设备及其标志。 -/
def norm_c03a27a1bde6_18 : Norm := ⟨"任何单位和个人", "侵占、毁坏或者擅自移动地下水监测设施设备及其标志", .forbid⟩
theorem cases_c03a27a1bde6_18 : Cases norm_c03a27a1bde6_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　市人民政府生态环境主管部门应当按照国家有关规定，商有关部门确定并公布地下水污染防治重点排污单位名录。 -/
def norm_c03a27a1bde6_26 : Norm := ⟨"市人民政府生态环境主管部门", "按照国家有关规定，商有关部门确定并公布地下水污染防治重点排污单位名录", .require⟩
theorem cases_c03a27a1bde6_26 : Cases norm_c03a27a1bde6_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当对县级人民政府地下水管理和保护情况实行目标责任制和考核评价制度。 -/
def norm_c03a27a1bde6_39 : Norm := ⟨"市人民政府", "对县级人民政府地下水管理和保护情况实行目标责任制和考核评价制度", .require⟩
theorem cases_c03a27a1bde6_39 : Cases norm_c03a27a1bde6_39 .aligned .opposed := obligation _ _

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
-/
/- 原文节选　第十条　供水单位应当对城市供水水质负责，确保城市供水设施安全可靠运行，保证城市供水水质符合国家有关标准。 -/
def norm_08883c70dd4b_10 : Norm := ⟨"供水单位", "对城市供水水质负责，确保城市供水设施安全可靠运行，保证城市供水水质符合国家有关标准", .require⟩
theorem cases_08883c70dd4b_10 : Cases norm_08883c70dd4b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　供水单位应当建立健全水质检测制度，配备水质检测机构和专职检测人员，定期对原水、出厂水、管网末梢水等水质进行检测。 -/
def norm_08883c70dd4b_12 : Norm := ⟨"供水单位", "建立健全水质检测制度，配备水质检测机构和专职检测人员，定期对原水、出厂水、管网末梢水等水质进行检测", .require⟩
theorem cases_08883c70dd4b_12 : Cases norm_08883c70dd4b_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　供水单位应当在划定的城市公共供水管道及其附属设施的安全保护范围设立明显保护标志。 -/
def norm_08883c70dd4b_20 : Norm := ⟨"供水单位", "在划定的城市公共供水管道及其附属设施的安全保护范围设立明显保护标志", .require⟩
theorem cases_08883c70dd4b_20 : Cases norm_08883c70dd4b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　供水单位应当加强对城市供水管道及其附属设施的日常检查和经常性的维护管理工作。 -/
def norm_08883c70dd4b_23 : Norm := ⟨"供水单位", "加强对城市供水管道及其附属设施的日常检查和经常性的维护管理工作", .require⟩
theorem cases_08883c70dd4b_23 : Cases norm_08883c70dd4b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供水单位应当按照计划检修城市供水设施或者更换设备。 -/
def norm_08883c70dd4b_24 : Norm := ⟨"供水单位", "按照计划检修城市供水设施或者更换设备", .require⟩
theorem cases_08883c70dd4b_24 : Cases norm_08883c70dd4b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供水单位应当按照国家有关技术标准要求设置公共消火栓。 -/
def norm_08883c70dd4b_25 : Norm := ⟨"供水单位", "按照国家有关技术标准要求设置公共消火栓", .require⟩
theorem cases_08883c70dd4b_25 : Cases norm_08883c70dd4b_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　二次供水设施管理单位应当加强供水设施管理，每季度至少进行一次水质检测，每半年至少进行一次清洗消毒，保证二次供水水质符合国家生活饮用水卫生标准。 -/
def norm_08883c70dd4b_30 : Norm := ⟨"二次供水设施管理单位", "加强供水设施管理，每季度至少进行一次水质检测，每半年至少进行一次清洗消毒，保证二次供水水质符合国家生活饮用水卫生标准", .require⟩
theorem cases_08883c70dd4b_30 : Cases norm_08883c70dd4b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市供水行政主管部门应当定期对供水单位的供水水质、安全供应、供水管网压力和服务状况进行监督，并对其运营状况进行评价。 -/
def norm_08883c70dd4b_31 : Norm := ⟨"城市供水行政主管部门", "定期对供水单位的供水水质、安全供应、供水管网压力和服务状况进行监督，并对其运营状况进行评价", .require⟩
theorem cases_08883c70dd4b_31 : Cases norm_08883c70dd4b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　供水单位应当将服务区域以及服务项目名称、办理程序、期限、需提交的资料、收费项目名称、标准等事项，在互联网以及营业场所公示。 -/
def norm_08883c70dd4b_32 : Norm := ⟨"供水单位", "将服务区域以及服务项目名称、办理程序、期限、需提交的资料、收费项目名称、标准等事项，在互联网以及营业场所公示", .require⟩
theorem cases_08883c70dd4b_32 : Cases norm_08883c70dd4b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供水单位应当按照国家规定设置供水管网测压点，做好水压监测，保证供水管网压力符合规定标准。 -/
def norm_08883c70dd4b_33 : Norm := ⟨"供水单位", "按照国家规定设置供水管网测压点，做好水压监测，保证供水管网压力符合规定标准", .require⟩
theorem cases_08883c70dd4b_33 : Cases norm_08883c70dd4b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供水单位应当为用户安装检定合格的结算水表，并按照国家规定的周期进行检定或者到期轮换。 -/
def norm_08883c70dd4b_35 : Norm := ⟨"供水单位", "为用户安装检定合格的结算水表，并按照国家规定的周期进行检定或者到期轮换", .require⟩
theorem cases_08883c70dd4b_35 : Cases norm_08883c70dd4b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　供水单位应当按照发展和改革行政主管部门确定的城市供水价格收取水费，并使用统一收费凭证。 -/
def norm_08883c70dd4b_37 : Norm := ⟨"供水单位", "按照发展和改革行政主管部门确定的城市供水价格收取水费，并使用统一收费凭证", .require⟩
theorem cases_08883c70dd4b_37 : Cases norm_08883c70dd4b_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　供水单位应当与用户签订供水用水合同，明确双方权利义务。 -/
def norm_08883c70dd4b_39 : Norm := ⟨"供水单位", "与用户签订供水用水合同，明确双方权利义务", .require⟩
theorem cases_08883c70dd4b_39 : Cases norm_08883c70dd4b_39 .aligned .opposed := obligation _ _

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
-/
/- 原文节选　第七条　各级人民政府及其相关部门应当加强城市市容和环境卫生法律、法规和知识的宣传，鼓励单位和个人参加城市市容和环境卫生志愿行动和公益活动。 -/
def norm_9967c2792ecc_7 : Norm := ⟨"各级人民政府及其相关部门", "加强城市市容和环境卫生法律、法规和知识的宣传，鼓励单位和个人参加城市市容和环境卫生志愿行动和公益活动", .require⟩
theorem cases_9967c2792ecc_7 : Cases norm_9967c2792ecc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自在公共场地和道路上摆设摊点。 -/
def norm_9967c2792ecc_14 : Norm := ⟨"任何单位和个人", "擅自在公共场地和道路上摆设摊点", .forbid⟩
theorem cases_9967c2792ecc_14 : Cases norm_9967c2792ecc_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　任何单位和个人不得擅自设置大型户外广告。 -/
def norm_9967c2792ecc_17 : Norm := ⟨"任何单位和个人", "擅自设置大型户外广告", .forbid⟩
theorem cases_9967c2792ecc_17 : Cases norm_9967c2792ecc_17 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　任何单位和个人不得在建（构）筑物、地面和电杆、路灯杆等设施以及树木上实施涂写、刻画、喷涂或者粘贴小广告等影响市容的行为。 -/
def norm_9967c2792ecc_18 : Norm := ⟨"任何单位和个人", "在建（构）筑物、地面和电杆、路灯杆等设施以及树木上实施涂写、刻画、喷涂或者粘贴小广告等影响市容的行为", .forbid⟩
theorem cases_9967c2792ecc_18 : Cases norm_9967c2792ecc_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　各级人民政府应当加强生活垃圾处置场（厂）、餐厨垃圾处理厂、医疗废物垃圾处理厂、建筑垃圾消纳场、粪便处理场、垃圾转运站、公共厕所、洒水（冲洗）车供水站、环境卫生车辆停车场以及环境卫生作业人员工作休息场所建设。 -/
def norm_9967c2792ecc_26 : Norm := ⟨"各级人民政府", "加强生活垃圾处置场（厂）、餐厨垃圾处理厂、医疗废物垃圾处理厂、建筑垃圾消纳场、粪便处理场、垃圾转运站、公共厕所、洒水（冲洗）车供水站、环境卫生车辆停车场以及环境卫生作业人员工作休息场所建设", .require⟩
theorem cases_9967c2792ecc_26 : Cases norm_9967c2792ecc_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当按照政府推动、全民参与、因地制宜、循序渐进的原则积极推进城市生活垃圾分类工作，加快建设城市生活垃圾分类投放、分类收集、分类运输、分类处理的垃圾处理系统。 -/
def norm_9967c2792ecc_27 : Norm := ⟨"各级人民政府", "按照政府推动、全民参与、因地制宜、循序渐进的原则积极推进城市生活垃圾分类工作，加快建设城市生活垃圾分类投放、分类收集、分类运输、分类处理的垃圾处理系统", .require⟩
theorem cases_9967c2792ecc_27 : Cases norm_9967c2792ecc_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市容和环境卫生行政主管部门应当按照城市环境卫生专业规划，组织新建、改建或者督促有关单位新建、改建公共厕所，并设置明显标识。 -/
def norm_9967c2792ecc_33 : Norm := ⟨"市容和环境卫生行政主管部门", "按照城市环境卫生专业规划，组织新建、改建或者督促有关单位新建、改建公共厕所，并设置明显标识", .require⟩
theorem cases_9967c2792ecc_33 : Cases norm_9967c2792ecc_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府应当根据本条例和国家、省有关规定编制城市色彩和建筑风格、户外广告、城市夜景照明、停车管理等专项规划，制定实施细则或者单行办法。 -/
def norm_9967c2792ecc_49 : Norm := ⟨"市人民政府", "根据本条例和国家、省有关规定编制城市色彩和建筑风格、户外广告、城市夜景照明、停车管理等专项规划，制定实施细则或者单行办法", .require⟩
theorem cases_9967c2792ecc_49 : Cases norm_9967c2792ecc_49 .aligned .opposed := obligation _ _

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
-/
/- 原文节选　第五条　快递行业协会应当加强行业自律，建立健全行业规范，发挥组织协调、宣传引导作用，维护快递经营企业合法权益，促进快递行业公平竞争和健康发展。 -/
def norm_fcc82348d1ae_5 : Norm := ⟨"快递行业协会", "加强行业自律，建立健全行业规范，发挥组织协调、宣传引导作用，维护快递经营企业合法权益，促进快递行业公平竞争和健康发展", .require⟩
theorem cases_fcc82348d1ae_5 : Cases norm_fcc82348d1ae_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　邮政管理部门应当会同公安、交通运输等部门，依法规范快递服务车辆的管理和使用，对快递专用电动三轮车的行驶时速、装载质量等作出规定，并对快递服务车辆加强统一编号和标识管理。 -/
def norm_fcc82348d1ae_10 : Norm := ⟨"邮政管理部门", "会同公安、交通运输等部门，依法规范快递服务车辆的管理和使用，对快递专用电动三轮车的行驶时速、装载质量等作出规定，并对快递服务车辆加强统一编号和标识管理", .require⟩
theorem cases_fcc82348d1ae_10 : Cases norm_fcc82348d1ae_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　快递经营企业应当在营业场所公示或者以其他方式向社会公布其服务种类、服务时限、服务价格、投递范围、损失赔偿、投诉处理等服务承诺事项。 -/
def norm_fcc82348d1ae_12 : Norm := ⟨"快递经营企业", "在营业场所公示或者以其他方式向社会公布其服务种类、服务时限、服务价格、投递范围、损失赔偿、投诉处理等服务承诺事项", .require⟩
theorem cases_fcc82348d1ae_12 : Cases norm_fcc82348d1ae_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　快递经营企业应当与从业人员依法签订劳动合同。 -/
def norm_fcc82348d1ae_16 : Norm := ⟨"快递经营企业", "与从业人员依法签订劳动合同", .require⟩
theorem cases_fcc82348d1ae_16 : Cases norm_fcc82348d1ae_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　快递经营企业应当落实安全生产主体责任，建立并执行实名收寄、收寄验视和过机安检等寄递安全保障制度，确保快递安全。 -/
def norm_fcc82348d1ae_17 : Norm := ⟨"快递经营企业", "落实安全生产主体责任，建立并执行实名收寄、收寄验视和过机安检等寄递安全保障制度，确保快递安全", .require⟩
theorem cases_fcc82348d1ae_17 : Cases norm_fcc82348d1ae_17 .aligned .opposed := obligation _ _

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
-/
/- 原文节选　第八条　公民应当热爱祖国，维护国家安全、荣誉和利益，维护国家统一和民族团结，尊重和爱护国旗，正确使用国徽，规范奏唱、播放和使用国歌。 -/
def norm_a072fd6734b9_8 : Norm := ⟨"公民", "热爱祖国，维护国家安全、荣誉和利益，维护国家统一和民族团结，尊重和爱护国旗，正确使用国徽，规范奏唱、播放和使用国歌", .require⟩
theorem cases_a072fd6734b9_8 : Cases norm_a072fd6734b9_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守宪法和法律、法规，遵守公序良俗以及其他文明行为规范。 -/
def norm_a072fd6734b9_9 : Norm := ⟨"公民", "践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守宪法和法律、法规，遵守公序良俗以及其他文明行为规范", .require⟩
theorem cases_a072fd6734b9_9 : Cases norm_a072fd6734b9_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　有关行政执法部门应当向社会公布投诉、举报的方式、处理流程和期限，畅通投诉、举报渠道。 -/
def norm_a072fd6734b9_30 : Norm := ⟨"有关行政执法部门", "向社会公布投诉、举报的方式、处理流程和期限，畅通投诉、举报渠道", .require⟩
theorem cases_a072fd6734b9_30 : Cases norm_a072fd6734b9_30 .aligned .opposed := obligation _ _

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
-/
/- 原文节选　第二十六条　文物收藏单位应当建立严格的管理制度，对收藏的文物逐件登记、入账、整理分类和区别等级，建立藏品档案，并报主管的文物行政主管部门备案。 -/
def norm_ccd1e62d2979_26 : Norm := ⟨"文物收藏单位", "建立严格的管理制度，对收藏的文物逐件登记、入账、整理分类和区别等级，建立藏品档案，并报主管的文物行政主管部门备案", .require⟩
theorem cases_ccd1e62d2979_26 : Cases norm_ccd1e62d2979_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　文物收藏单位应当加强文物资源的合理利用，通过开展展览、研究等活动，充分发挥文物的社会教育作用、历史借鉴作用和科学研究作用，满足社会公共文化需求。 -/
def norm_ccd1e62d2979_28 : Norm := ⟨"文物收藏单位", "加强文物资源的合理利用，通过开展展览、研究等活动，充分发挥文物的社会教育作用、历史借鉴作用和科学研究作用，满足社会公共文化需求", .require⟩
theorem cases_ccd1e62d2979_28 : Cases norm_ccd1e62d2979_28 .aligned .opposed := obligation _ _

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
-/
/- 原文节选　第八条　海绵城市建设管理主管部门应当会同相关部门，编制本级海绵城市专项规划，报同级人民政府批准后实施。 -/
def norm_a9f786702985_8 : Norm := ⟨"海绵城市建设管理主管部门", "会同相关部门，编制本级海绵城市专项规划，报同级人民政府批准后实施", .require⟩
theorem cases_a9f786702985_8 : Cases norm_a9f786702985_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自挖掘、拆除、改动、侵占或者损毁海绵城市设施。 -/
def norm_a9f786702985_22 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、侵占或者损毁海绵城市设施", .forbid⟩
theorem cases_a9f786702985_22 : Cases norm_a9f786702985_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　海绵城市建设管理主管部门应当建立海绵城市信息管理系统，提升海绵城市建设信息化水平。 -/
def norm_a9f786702985_26 : Norm := ⟨"海绵城市建设管理主管部门", "建立海绵城市信息管理系统，提升海绵城市建设信息化水平", .require⟩
theorem cases_a9f786702985_26 : Cases norm_a9f786702985_26 .aligned .opposed := obligation _ _

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
-/
/- 原文节选　第九条　公民应当参加爱国卫生活动，自觉遵守公共环境卫生规定，爱护公共卫生基础设施，保持个人和家庭卫生，养成文明健康的卫生习惯。 -/
def norm_2373aea15ba2_9 : Norm := ⟨"公民", "参加爱国卫生活动，自觉遵守公共环境卫生规定，爱护公共卫生基础设施，保持个人和家庭卫生，养成文明健康的卫生习惯", .require⟩
theorem cases_2373aea15ba2_9 : Cases norm_2373aea15ba2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当全面推进城乡环境卫生综合治理，建立健全环境卫生管理长效机制，以城市老旧小区、城乡结合部、城市河道、城中村、旅游景点、车站、建筑工地、校园周边、农贸市场、背街小巷、食品生产经营单位和公共场所等为重点，提升环境卫生网格化、精细化、规范化管理水平。 -/
def norm_2373aea15ba2_12 : Norm := ⟨"各级人民政府", "全面推进城乡环境卫生综合治理，建立健全环境卫生管理长效机制，以城市老旧小区、城乡结合部、城市河道、城中村、旅游景点、车站、建筑工地、校园周边、农贸市场、背街小巷、食品生产经营单位和公共场所等为重点，提升环境卫生网格化、精细化、规范化管理水平", .require⟩
theorem cases_2373aea15ba2_12 : Cases norm_2373aea15ba2_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府及其有关部门应当加强生活垃圾和污水处理设施建设，实行生活垃圾分类投放、分类收集、分类运输、分类处理，逐步实现生活垃圾减量化和资源化、无害化处理，统筹安排建设城乡污水集中处理设施及配套管网，提高污水收集、处理和再生利用率。 -/
def norm_2373aea15ba2_16 : Norm := ⟨"各级人民政府及其有关部门", "加强生活垃圾和污水处理设施建设，实行生活垃圾分类投放、分类收集、分类运输、分类处理，逐步实现生活垃圾减量化和资源化、无害化处理，统筹安排建设城乡污水集中处理设施及配套管网，提高污水收集、处理和再生利用率", .require⟩
theorem cases_2373aea15ba2_16 : Cases norm_2373aea15ba2_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当加强秸秆、落叶、枯草焚烧的监督管理，推广秸秆综合利用。 -/
def norm_2373aea15ba2_17 : Norm := ⟨"各级人民政府", "加强秸秆、落叶、枯草焚烧的监督管理，推广秸秆综合利用", .require⟩
theorem cases_2373aea15ba2_17 : Cases norm_2373aea15ba2_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当健全健康教育与健康促进工作网络，加强机构和人才队伍建设，推动健康科普进村镇、社区、机关、企业、学校、家庭等，引导公民践行健康强国理念。 -/
def norm_2373aea15ba2_22 : Norm := ⟨"各级人民政府", "健全健康教育与健康促进工作网络，加强机构和人才队伍建设，推动健康科普进村镇、社区、机关、企业、学校、家庭等，引导公民践行健康强国理念", .require⟩
theorem cases_2373aea15ba2_22 : Cases norm_2373aea15ba2_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　体育行政主管部门应当会同有关部门健全全民健身公共服务体系，完善体育健身设施，组织实施全民健身计划，开展全民健身活动，加强科学健身指导，全面提高公民身体素质。 -/
def norm_2373aea15ba2_24 : Norm := ⟨"体育行政主管部门", "会同有关部门健全全民健身公共服务体系，完善体育健身设施，组织实施全民健身计划，开展全民健身活动，加强科学健身指导，全面提高公民身体素质", .require⟩
theorem cases_2373aea15ba2_24 : Cases norm_2373aea15ba2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　教育行政主管部门应当按照有关规定将健康教育纳入教育体系。 -/
def norm_2373aea15ba2_25 : Norm := ⟨"教育行政主管部门", "按照有关规定将健康教育纳入教育体系", .require⟩
theorem cases_2373aea15ba2_25 : Cases norm_2373aea15ba2_25 .aligned .opposed := obligation _ _

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
-/
/- 原文节选　第九条　物业管理行业协会应当加强行业自律管理，规范物业服务行为，依法制定和组织实施自律性规范，组织业务培训，调解物业服务企业之间的纠纷，协助住房和城乡建设主管部门开展物业监督管理相关工作，促进行业健康发展。 -/
def norm_56d1cfab6dd6_9 : Norm := ⟨"物业管理行业协会", "加强行业自律管理，规范物业服务行为，依法制定和组织实施自律性规范，组织业务培训，调解物业服务企业之间的纠纷，协助住房和城乡建设主管部门开展物业监督管理相关工作，促进行业健康发展", .require⟩
theorem cases_56d1cfab6dd6_9 : Cases norm_56d1cfab6dd6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　住房和城乡建设主管部门应当加强居（村）民委员会、物业管理委员会、业主委员会委员和物业服务企业相关人员的培训工作，提高物业管理和服务水平，所需费用纳入同级财政预算。 -/
def norm_56d1cfab6dd6_10 : Norm := ⟨"住房和城乡建设主管部门", "加强居（村）民委员会、物业管理委员会、业主委员会委员和物业服务企业相关人员的培训工作，提高物业管理和服务水平，所需费用纳入同级财政预算", .require⟩
theorem cases_56d1cfab6dd6_10 : Cases norm_56d1cfab6dd6_10 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　业主应当按照物业服务合同约定向物业服务人支付物业费。 -/
def norm_56d1cfab6dd6_42 : Norm := ⟨"业主", "按照物业服务合同约定向物业服务人支付物业费", .require⟩
theorem cases_56d1cfab6dd6_42 : Cases norm_56d1cfab6dd6_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　建设单位应当统筹规划、合理布局物业管理设施，按照不低于开发建设总建筑面积千分之三的比例配建物业服务用房，费用计入房屋建设成本。 -/
def norm_56d1cfab6dd6_50 : Norm := ⟨"建设单位", "统筹规划、合理布局物业管理设施，按照不低于开发建设总建筑面积千分之三的比例配建物业服务用房，费用计入房屋建设成本", .require⟩
theorem cases_56d1cfab6dd6_50 : Cases norm_56d1cfab6dd6_50 .aligned .opposed := obligation _ _

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
-/
/- 原文节选　第三条　各级人民政府应当对本行政区域的生态环境质量负责。 -/
def norm_30e576357e9a_3 : Norm := ⟨"各级人民政府", "对本行政区域的生态环境质量负责", .require⟩
theorem cases_30e576357e9a_3 : Cases norm_30e576357e9a_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市生态环境主管部门应当制定环境监管重点单位名录以及生态环境监督执法正面清单，并向社会公布，推行差异化监管。 -/
def norm_30e576357e9a_6 : Norm := ⟨"市生态环境主管部门", "制定环境监管重点单位名录以及生态环境监督执法正面清单，并向社会公布，推行差异化监管", .require⟩
theorem cases_30e576357e9a_6 : Cases norm_30e576357e9a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　住房城乡建设主管部门应当加强对建筑物外墙采用反光材料建设施工的监督管理。 -/
def norm_30e576357e9a_15 : Norm := ⟨"住房城乡建设主管部门", "加强对建筑物外墙采用反光材料建设施工的监督管理", .require⟩
theorem cases_30e576357e9a_15 : Cases norm_30e576357e9a_15 .aligned .opposed := obligation _ _

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
-/
/- 原文节选　第七条　市生态环境主管部门应当会同有关部门组织编制本市生态环境教育工作规划和年度计划，报市人民政府批准后组织实施。 -/
def norm_64c2593cbcf4_7 : Norm := ⟨"市生态环境主管部门", "会同有关部门组织编制本市生态环境教育工作规划和年度计划，报市人民政府批准后组织实施", .require⟩
theorem cases_64c2593cbcf4_7 : Cases norm_64c2593cbcf4_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　生态环境主管部门应当建立生态环境教育资源和公共服务平台，开发生态环境教育学习课程，编制生态环境教育资料，组织生态环境教育培训，为开展生态环境教育提供政策、信息等方面的支持和服务。 -/
def norm_64c2593cbcf4_9 : Norm := ⟨"生态环境主管部门", "建立生态环境教育资源和公共服务平台，开发生态环境教育学习课程，编制生态环境教育资料，组织生态环境教育培训，为开展生态环境教育提供政策、信息等方面的支持和服务", .require⟩
theorem cases_64c2593cbcf4_9 : Cases norm_64c2593cbcf4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公务员主管部门应当将生态环境教育内容纳入公务员初任培训和任职培训。 -/
def norm_64c2593cbcf4_11 : Norm := ⟨"公务员主管部门", "将生态环境教育内容纳入公务员初任培训和任职培训", .require⟩
theorem cases_64c2593cbcf4_11 : Cases norm_64c2593cbcf4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　司法行政主管部门应当将生态环境保护法律、法规纳入普法规划、计划，并组织实施。 -/
def norm_64c2593cbcf4_13 : Norm := ⟨"司法行政主管部门", "将生态环境保护法律、法规纳入普法规划、计划，并组织实施", .require⟩
theorem cases_64c2593cbcf4_13 : Cases norm_64c2593cbcf4_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　排放污染物单位应当组织开展员工生态环境教育。 -/
def norm_64c2593cbcf4_21 : Norm := ⟨"排放污染物单位", "组织开展员工生态环境教育", .require⟩
theorem cases_64c2593cbcf4_21 : Cases norm_64c2593cbcf4_21 .aligned .opposed := obligation _ _

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
-/
/- 原文节选　第十八条　电梯生产单位不得在电梯控制系统中设置技术障碍。 -/
def norm_3c3275fb22f5_18 : Norm := ⟨"电梯生产单位", "在电梯控制系统中设置技术障碍", .forbid⟩
theorem cases_3c3275fb22f5_18 : Cases norm_3c3275fb22f5_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　任何单位和个人不得涂改、倒卖、出租、出借或者以其他形式非法转让作为取得电梯生产许可条件的特种设备作业人员证及其他从业人员资格证书。 -/
def norm_3c3275fb22f5_19 : Norm := ⟨"任何单位和个人", "涂改、倒卖、出租、出借或者以其他形式非法转让作为取得电梯生产许可条件的特种设备作业人员证及其他从业人员资格证书", .forbid⟩
theorem cases_3c3275fb22f5_19 : Cases norm_3c3275fb22f5_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　电梯使用单位应当按照安全技术规范，在检验、检测合格有效期届满前一个月，向电梯检验、检测机构提出检验、检测要求。 -/
def norm_3c3275fb22f5_29 : Norm := ⟨"电梯使用单位", "按照安全技术规范，在检验、检测合格有效期届满前一个月，向电梯检验、检测机构提出检验、检测要求", .require⟩
theorem cases_3c3275fb22f5_29 : Cases norm_3c3275fb22f5_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市场监督管理部门应当按照法律、法规规定，对电梯生产、经营、使用、维护保养单位和检验、检测、安全评估机构实施监督检查。 -/
def norm_3c3275fb22f5_35 : Norm := ⟨"市场监督管理部门", "按照法律、法规规定，对电梯生产、经营、使用、维护保养单位和检验、检测、安全评估机构实施监督检查", .require⟩
theorem cases_3c3275fb22f5_35 : Cases norm_3c3275fb22f5_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市市场监督管理部门应当建立全市统一的智慧电梯平台，汇集电梯运行监测、维护保养、检验检测等数据，实现电梯基础信息查询、运行状态监测、数据统计分析等功能。 -/
def norm_3c3275fb22f5_37 : Norm := ⟨"市市场监督管理部门", "建立全市统一的智慧电梯平台，汇集电梯运行监测、维护保养、检验检测等数据，实现电梯基础信息查询、运行状态监测、数据统计分析等功能", .require⟩
theorem cases_3c3275fb22f5_37 : Cases norm_3c3275fb22f5_37 .aligned .opposed := obligation _ _

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
-/
/- 原文节选　第八条　有关部门应当对节水改造项目、节水示范项目和非常规水源开发利用项目优先立项，并根据国家和省有关规定给予政策、税费和资金扶持。 -/
def norm_3c866d3e024b_8 : Norm := ⟨"有关部门", "对节水改造项目、节水示范项目和非常规水源开发利用项目优先立项，并根据国家和省有关规定给予政策、税费和资金扶持", .require⟩
theorem cases_3c866d3e024b_8 : Cases norm_3c866d3e024b_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及其有关部门应当广泛开展节约用水宣传教育活动，普及节约用水知识，引导全社会加强对水资源的保护，提高全社会节约用水意识。 -/
def norm_3c866d3e024b_9 : Norm := ⟨"各级人民政府及其有关部门", "广泛开展节约用水宣传教育活动，普及节约用水知识，引导全社会加强对水资源的保护，提高全社会节约用水意识", .require⟩
theorem cases_3c866d3e024b_9 : Cases norm_3c866d3e024b_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　用水单位应当主动接受水行政主管部门的用水审计和节水评价。 -/
def norm_3c866d3e024b_20 : Norm := ⟨"用水单位", "主动接受水行政主管部门的用水审计和节水评价", .require⟩
theorem cases_3c866d3e024b_20 : Cases norm_3c866d3e024b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府及其有关部门应当加强引调水、河湖水系连通和蓄水工程改造。 -/
def norm_3c866d3e024b_26 : Norm := ⟨"各级人民政府及其有关部门", "加强引调水、河湖水系连通和蓄水工程改造", .require⟩
theorem cases_3c866d3e024b_26 : Cases norm_3c866d3e024b_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　工业企业应当建立节约用水监管制度，明确节约用水管理内设机构，提高内部用水计量率，实行用水计量管理，定期开展用水统计分析，建设节水型企业。 -/
def norm_3c866d3e024b_30 : Norm := ⟨"工业企业", "建立节约用水监管制度，明确节约用水管理内设机构，提高内部用水计量率，实行用水计量管理，定期开展用水统计分析，建设节水型企业", .require⟩
theorem cases_3c866d3e024b_30 : Cases norm_3c866d3e024b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公共机构应当建立节水管理制度，明确节水管理人员，推进实施节水改造，更新使用节水器具和设备，配备用水计量设施，加强用水日常管理，创建节水型单位。 -/
def norm_3c866d3e024b_34 : Norm := ⟨"公共机构", "建立节水管理制度，明确节水管理人员，推进实施节水改造，更新使用节水器具和设备，配备用水计量设施，加强用水日常管理，创建节水型单位", .require⟩
theorem cases_3c866d3e024b_34 : Cases norm_3c866d3e024b_34 .aligned .opposed := obligation _ _

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
-/
/- 原文节选　第二十四条　非物质文化遗产行业协会和相关专业协会应当按照各自章程，开展非物质文化遗产保护以及相关的学术交流、咨询服务、权益维护等活动。 -/
def norm_21ca395ce06e_24 : Norm := ⟨"非物质文化遗产行业协会和相关专业协会", "按照各自章程，开展非物质文化遗产保护以及相关的学术交流、咨询服务、权益维护等活动", .require⟩
theorem cases_21ca395ce06e_24 : Cases norm_21ca395ce06e_24 .aligned .opposed := obligation _ _

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
-/
/- 原文节选　第八条　各级人民政府应当支持衡水湖水质保护的科学研究及科研成果的推广应用，提高水质保护和管理的科学技术水平。 -/
def norm_d15d64d8fec7_8 : Norm := ⟨"各级人民政府", "支持衡水湖水质保护的科学研究及科研成果的推广应用，提高水质保护和管理的科学技术水平", .require⟩
theorem cases_d15d64d8fec7_8 : Cases norm_d15d64d8fec7_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当根据河北衡水湖国家级自然保护区总体规划及本省水污染防治规划组织制定衡水湖水质保护规划。 -/
def norm_d15d64d8fec7_10 : Norm := ⟨"市人民政府", "根据河北衡水湖国家级自然保护区总体规划及本省水污染防治规划组织制定衡水湖水质保护规划", .require⟩
theorem cases_d15d64d8fec7_10 : Cases norm_d15d64d8fec7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当与引水河道上游流域设区的市人民政府建立水污染事故应急联动机制。 -/
def norm_d15d64d8fec7_11 : Norm := ⟨"市人民政府", "与引水河道上游流域设区的市人民政府建立水污染事故应急联动机制", .require⟩
theorem cases_d15d64d8fec7_11 : Cases norm_d15d64d8fec7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市林业主管部门应当会同自然保护区管理机构，根据衡水湖水生态保护需要确定衡水湖生态水位。 -/
def norm_d15d64d8fec7_12 : Norm := ⟨"市林业主管部门", "会同自然保护区管理机构，根据衡水湖水生态保护需要确定衡水湖生态水位", .require⟩
theorem cases_d15d64d8fec7_12 : Cases norm_d15d64d8fec7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市水行政主管部门应当会同环境保护主管部门做好衡水湖及入湖引水河道水质监测工作，监测数据报告市人民政府。 -/
def norm_d15d64d8fec7_13 : Norm := ⟨"市水行政主管部门", "会同环境保护主管部门做好衡水湖及入湖引水河道水质监测工作，监测数据报告市人民政府", .require⟩
theorem cases_d15d64d8fec7_13 : Cases norm_d15d64d8fec7_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　有关县农牧主管部门应当建立健全生态农业体系，制定科学种植制度，加强肥料、农药使用监管，指导农业生产者科学使用肥料、农药，组织推广使用高效、低毒、低残留、生物农药，减少农业面源污染。 -/
def norm_d15d64d8fec7_24 : Norm := ⟨"有关县农牧主管部门", "建立健全生态农业体系，制定科学种植制度，加强肥料、农药使用监管，指导农业生产者科学使用肥料、农药，组织推广使用高效、低毒、低残留、生物农药，减少农业面源污染", .require⟩
theorem cases_d15d64d8fec7_24 : Cases norm_d15d64d8fec7_24 .aligned .opposed := obligation _ _

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
-/
/- 已复核分支 · 原文节选　第五十条　已投入使用但未配建物业服务用房的，建设单位或者产权单位应当通过提供其他用房、等值资金等方式提供。建设单位和产权单位已不存在的，由县（市、区）人民政府协调解决。 -/
/- 限已投入使用但未配建物业服务用房的情形。建设单位和产权单位均已不存在时，进入县（市、区）人民政府协调解决分支。各输入均为已查明事实，未命中不推出其他分支的结论。 -/
def propertyCoordination_56d1cfab6dd6_50 (occupied equipped developerExists ownerUnitExists : Bool) : Bool :=
  occupied && (!equipped && (!developerExists && !ownerUnitExists))
theorem propertyCoordination_56d1cfab6dd6_50_iff (occupied equipped developerExists ownerUnitExists : Bool) :
    propertyCoordination_56d1cfab6dd6_50 occupied equipped developerExists ownerUnitExists = true ↔
      occupied = true ∧ (equipped = false ∧ (developerExists = false ∧ ownerUnitExists = false)) := by
  simp [propertyCoordination_56d1cfab6dd6_50]
example : propertyCoordination_56d1cfab6dd6_50 true false false false = true := by decide
example : propertyCoordination_56d1cfab6dd6_50 false false false false = false := by decide
example : propertyCoordination_56d1cfab6dd6_50 true true false false = false := by decide
example : propertyCoordination_56d1cfab6dd6_50 true false true false = false := by decide
example : propertyCoordination_56d1cfab6dd6_50 true false false true = false := by decide

end LocalLaw.Duty
