import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
-/
/- 原文节选　第七条　单位和个人应当积极参与文明行为促进工作。 -/
def norm_a05c95beddff_7 : Norm := ⟨"单位和个人", "积极参与文明行为促进工作", .require⟩
theorem cases_a05c95beddff_7 : Cases norm_a05c95beddff_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公民应当维护文明乡风，自觉遵守村规民约，维护村容村貌，保持房前屋后卫生、整洁，遵守道路交通安全规定，不占用公路晾晒、堆放物品。 -/
def norm_a05c95beddff_14 : Norm := ⟨"公民", "维护文明乡风，自觉遵守村规民约，维护村容村貌，保持房前屋后卫生、整洁，遵守道路交通安全规定，不占用公路晾晒、堆放物品", .require⟩
theorem cases_a05c95beddff_14 : Cases norm_a05c95beddff_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当文明就医，尊重医务人员，配合诊疗，通过合法途径解决医疗纠纷，不辱骂、威胁、殴打医务人员或者以其他方式扰乱正常诊疗秩序。 -/
def norm_a05c95beddff_16 : Norm := ⟨"公民", "文明就医，尊重医务人员，配合诊疗，通过合法途径解决医疗纠纷，不辱骂、威胁、殴打医务人员或者以其他方式扰乱正常诊疗秩序", .require⟩
theorem cases_a05c95beddff_16 : Cases norm_a05c95beddff_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公民应当文明上网，自觉遵守网络安全规定，维护网络秩序，不制作、不传播虚假违法信息，不利用网络损害他人合法权益。 -/
def norm_a05c95beddff_17 : Norm := ⟨"公民", "文明上网，自觉遵守网络安全规定，维护网络秩序，不制作、不传播虚假违法信息，不利用网络损害他人合法权益", .require⟩
theorem cases_a05c95beddff_17 : Cases norm_a05c95beddff_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　公共场所的经营管理单位应当按照规定配备爱心座椅、轮椅、母婴室等便民设施，设置文明引导标识，宣传文明行为规范。 -/
def norm_a05c95beddff_30 : Norm := ⟨"公共场所的经营管理单位", "按照规定配备爱心座椅、轮椅、母婴室等便民设施，设置文明引导标识，宣传文明行为规范", .require⟩
theorem cases_a05c95beddff_30 : Cases norm_a05c95beddff_30 .aligned .opposed := obligation _ _

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
-/
/- 原文节选　第四条　各级人民政府应当加强对优化营商环境工作的组织领导，建立健全优化营商环境工作协调机制，及时协调解决优化营商环境工作中的重大问题。 -/
def norm_3c6a2eefc720_4 : Norm := ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，建立健全优化营商环境工作协调机制，及时协调解决优化营商环境工作中的重大问题", .require⟩
theorem cases_3c6a2eefc720_4 : Cases norm_3c6a2eefc720_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　不动产登记机构应当与房管、税务等相关部门加强协作，持续深化不动产登记、交易、办税一窗受理、并行办理服务，实现不动产登记与水电气线上线下联动过户。 -/
def norm_3c6a2eefc720_35 : Norm := ⟨"不动产登记机构", "与房管、税务等相关部门加强协作，持续深化不动产登记、交易、办税一窗受理、并行办理服务，实现不动产登记与水电气线上线下联动过户", .require⟩
theorem cases_3c6a2eefc720_35 : Cases norm_3c6a2eefc720_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　税务部门应当运用大数据精准推送税费优惠政策，保障市场主体依法享受减税、免税、出口退税优惠。 -/
def norm_3c6a2eefc720_37 : Norm := ⟨"税务部门", "运用大数据精准推送税费优惠政策，保障市场主体依法享受减税、免税、出口退税优惠", .require⟩
theorem cases_3c6a2eefc720_37 : Cases norm_3c6a2eefc720_37 .aligned .opposed := obligation _ _

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
-/
/- 原文节选　第二十二条　物业服务企业与建设单位应当对物业共用部位、共用设施设备进行承接查验，接受县（市、区）人民政府物业管理主管部门的指导和监督，接受业主监督。 -/
def norm_abd2098a1b60_22 : Norm := ⟨"物业服务企业与建设单位", "对物业共用部位、共用设施设备进行承接查验，接受县（市、区）人民政府物业管理主管部门的指导和监督，接受业主监督", .require⟩
theorem cases_abd2098a1b60_22 : Cases norm_abd2098a1b60_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　业主应当按照约定向物业服务企业支付物业费。 -/
def norm_abd2098a1b60_30 : Norm := ⟨"业主", "按照约定向物业服务企业支付物业费", .require⟩
theorem cases_abd2098a1b60_30 : Cases norm_abd2098a1b60_30 .aligned .opposed := obligation _ _

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
-/
/- 原文节选　第七条　村（居）民委员会应当做好养犬纠纷调解工作、协助有关部门做好本辖区养犬登记、防疫等管理工作，开展依法养犬、文明养犬宣传活动，引导、督促养犬人遵守养犬行为规范。 -/
def norm_4f3fb5581378_7 : Norm := ⟨"村（居）民委员会", "做好养犬纠纷调解工作、协助有关部门做好本辖区养犬登记、防疫等管理工作，开展依法养犬、文明养犬宣传活动，引导、督促养犬人遵守养犬行为规范", .require⟩
theorem cases_4f3fb5581378_7 : Cases norm_4f3fb5581378_7 .aligned .opposed := obligation _ _

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
-/
/- 原文节选　第三十条　市人民政府应当对地下水管理目标完成情况进行考核，并将考核结果作为对各县（市、区）人民政府综合考核评价的依据。 -/
def norm_399ec06182be_30 : Norm := ⟨"市人民政府", "对地下水管理目标完成情况进行考核，并将考核结果作为对各县（市、区）人民政府综合考核评价的依据", .require⟩
theorem cases_399ec06182be_30 : Cases norm_399ec06182be_30 .aligned .opposed := obligation _ _

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
-/
/- 原文节选　第十三条　城管执法部门应当与责任人签订市容和环境卫生管理责任书，明确具体范围和责任，并予以公示。 -/
def norm_9747cfaed074_13 : Norm := ⟨"城管执法部门", "与责任人签订市容和环境卫生管理责任书，明确具体范围和责任，并予以公示", .require⟩
theorem cases_9747cfaed074_13 : Cases norm_9747cfaed074_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　城管执法部门应当建立健全市容和环境卫生责任区的监督检查制度，定期进行监督检查，以及不定期进行重点区域的抽查。 -/
def norm_9747cfaed074_16 : Norm := ⟨"城管执法部门", "建立健全市容和环境卫生责任区的监督检查制度，定期进行监督检查，以及不定期进行重点区域的抽查", .require⟩
theorem cases_9747cfaed074_16 : Cases norm_9747cfaed074_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自在街道两侧和公共场地摆摊设点、出店经营、堆放物料，搭建建筑物、构筑物或者其他设施。 -/
def norm_9747cfaed074_23 : Norm := ⟨"任何单位和个人", "擅自在街道两侧和公共场地摆摊设点、出店经营、堆放物料，搭建建筑物、构筑物或者其他设施", .forbid⟩
theorem cases_9747cfaed074_23 : Cases norm_9747cfaed074_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　任何单位和个人不得占用城市道路、街巷经营机动车辆修理、装饰、清洗业务。 -/
def norm_9747cfaed074_24 : Norm := ⟨"任何单位和个人", "占用城市道路、街巷经营机动车辆修理、装饰、清洗业务", .forbid⟩
theorem cases_9747cfaed074_24 : Cases norm_9747cfaed074_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　任何单位和个人不得在城市建筑物、构筑物和其他设施以及树木上涂写、刻画。 -/
def norm_9747cfaed074_27 : Norm := ⟨"任何单位和个人", "在城市建筑物、构筑物和其他设施以及树木上涂写、刻画", .forbid⟩
theorem cases_9747cfaed074_27 : Cases norm_9747cfaed074_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十四条　城管执法部门应当按照城市环境卫生专业规划，组织新建、改建或者督促有关单位新建、改建公共厕所。 -/
def norm_9747cfaed074_34 : Norm := ⟨"城管执法部门", "按照城市环境卫生专业规划，组织新建、改建或者督促有关单位新建、改建公共厕所", .require⟩
theorem cases_9747cfaed074_34 : Cases norm_9747cfaed074_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　公共厕所使用人应当自觉维护公共厕所的清洁卫生，爱护公共厕所的设备、设施。 -/
def norm_9747cfaed074_35 : Norm := ⟨"公共厕所使用人", "自觉维护公共厕所的清洁卫生，爱护公共厕所的设备、设施", .require⟩
theorem cases_9747cfaed074_35 : Cases norm_9747cfaed074_35 .aligned .opposed := obligation _ _

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
-/
/- 原文节选　第七条　市排水主管部门应当会同城乡规划、环境保护等有关部门，编制阜阳城区城市排水与污水处理规划，经市人民政府批准后组织实施，并报上一级排水主管部门备案。 -/
def norm_7cad9ed62e72_7 : Norm := ⟨"市排水主管部门", "会同城乡规划、环境保护等有关部门，编制阜阳城区城市排水与污水处理规划，经市人民政府批准后组织实施，并报上一级排水主管部门备案", .require⟩
theorem cases_7cad9ed62e72_7 : Cases norm_7cad9ed62e72_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　排水主管部门应当按照国家有关规定建立城市排涝风险评估制度和灾害后评估制度。 -/
def norm_7cad9ed62e72_22 : Norm := ⟨"排水主管部门", "按照国家有关规定建立城市排涝风险评估制度和灾害后评估制度", .require⟩
theorem cases_7cad9ed62e72_22 : Cases norm_7cad9ed62e72_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　排水主管部门应当通过招标、委托等方式，确定符合条件的维护运营单位对排水与污水处理设施进行维护运营。 -/
def norm_7cad9ed62e72_28 : Norm := ⟨"排水主管部门", "通过招标、委托等方式，确定符合条件的维护运营单位对排水与污水处理设施进行维护运营", .require⟩
theorem cases_7cad9ed62e72_28 : Cases norm_7cad9ed62e72_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　维护运营单位应当对公共排水设施定期进行巡查、维护，并建立档案，保证各项设施完好、畅通，安全运行。 -/
def norm_7cad9ed62e72_29 : Norm := ⟨"维护运营单位", "对公共排水设施定期进行巡查、维护，并建立档案，保证各项设施完好、畅通，安全运行", .require⟩
theorem cases_7cad9ed62e72_29 : Cases norm_7cad9ed62e72_29 .aligned .opposed := obligation _ _

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
-/
/- 原文节选　第二十二条　城市绿化工程的建设单位应当委托有相应资质等级的单位承担设计任务。 -/
def norm_a46551985046_22 : Norm := ⟨"城市绿化工程的建设单位", "委托有相应资质等级的单位承担设计任务", .require⟩
theorem cases_a46551985046_22 : Cases norm_a46551985046_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_a46551985046_28 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_a46551985046_28 : Cases norm_a46551985046_28 .opposed .aligned := prohibition _ _

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
-/
/- 原文节选　第十六条　燃气管理部门应当按照规定公布本行政区域内的燃气经营许可管理信息，受理燃气经营企业按照规定提交的年度报告，定期评估其安全运行和燃气用户服务等情况。 -/
def norm_20b1da958355_16 : Norm := ⟨"燃气管理部门", "按照规定公布本行政区域内的燃气经营许可管理信息，受理燃气经营企业按照规定提交的年度报告，定期评估其安全运行和燃气用户服务等情况", .require⟩
theorem cases_20b1da958355_16 : Cases norm_20b1da958355_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　燃气管理部门以及其他有关部门应当加强对燃气工程建设、燃气经营、燃气使用、燃气设施保护等活动的监督检查。 -/
def norm_20b1da958355_36 : Norm := ⟨"燃气管理部门以及其他有关部门", "加强对燃气工程建设、燃气经营、燃气使用、燃气设施保护等活动的监督检查", .require⟩
theorem cases_20b1da958355_36 : Cases norm_20b1da958355_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　应急管理部门应当依法加强对燃气安全生产工作的综合监管，按照管理权限，组织对燃气生产安全事故调查处理。 -/
def norm_20b1da958355_37 : Norm := ⟨"应急管理部门", "依法加强对燃气安全生产工作的综合监管，按照管理权限，组织对燃气生产安全事故调查处理", .require⟩
theorem cases_20b1da958355_37 : Cases norm_20b1da958355_37 .aligned .opposed := obligation _ _

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
-/
/- 原文节选　第十六条　任何单位和个人不得擅自关闭、闲置或者拆除生活垃圾收集、处置的设施、场所。 -/
def norm_3e9bab3be2d2_16 : Norm := ⟨"任何单位和个人", "擅自关闭、闲置或者拆除生活垃圾收集、处置的设施、场所", .forbid⟩
theorem cases_3e9bab3be2d2_16 : Cases norm_3e9bab3be2d2_16 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　城管执法部门应当通过招投标等公平竞争方式作出城市生活垃圾经营性清扫、收集、运输或者处置许可的决定，向中标人颁发城市生活垃圾经营性清扫、收集、运输或者处置服务许可证。 -/
def norm_3e9bab3be2d2_26 : Norm := ⟨"城管执法部门", "通过招投标等公平竞争方式作出城市生活垃圾经营性清扫、收集、运输或者处置许可的决定，向中标人颁发城市生活垃圾经营性清扫、收集、运输或者处置服务许可证", .require⟩
theorem cases_3e9bab3be2d2_26 : Cases norm_3e9bab3be2d2_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当建立完善生活垃圾管理的综合考核制度，并将生活垃圾管理工作纳入政府目标考核。 -/
def norm_3e9bab3be2d2_30 : Norm := ⟨"各级人民政府", "建立完善生活垃圾管理的综合考核制度，并将生活垃圾管理工作纳入政府目标考核", .require⟩
theorem cases_3e9bab3be2d2_30 : Cases norm_3e9bab3be2d2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当加强生活垃圾管理的宣传教育，增强公众生活垃圾减量、分类意识，鼓励公众参与生活垃圾管理的监督活动。 -/
def norm_3e9bab3be2d2_31 : Norm := ⟨"各级人民政府", "加强生活垃圾管理的宣传教育，增强公众生活垃圾减量、分类意识，鼓励公众参与生活垃圾管理的监督活动", .require⟩
theorem cases_3e9bab3be2d2_31 : Cases norm_3e9bab3be2d2_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城管执法部门应当会同有关部门加强对生活垃圾投放、清扫、收集、运输、处置全过程的监管，发现不符合规定的，督促改正。 -/
def norm_3e9bab3be2d2_32 : Norm := ⟨"城管执法部门", "会同有关部门加强对生活垃圾投放、清扫、收集、运输、处置全过程的监管，发现不符合规定的，督促改正", .require⟩
theorem cases_3e9bab3be2d2_32 : Cases norm_3e9bab3be2d2_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城管执法部门应当会同有关部门制定生活垃圾管理应急预案，建立生活垃圾应急处置机制，确保紧急或者特殊情况下生活垃圾投放、清扫、收集、运输、处置工作的正常进行。 -/
def norm_3e9bab3be2d2_34 : Norm := ⟨"城管执法部门", "会同有关部门制定生活垃圾管理应急预案，建立生活垃圾应急处置机制，确保紧急或者特殊情况下生活垃圾投放、清扫、收集、运输、处置工作的正常进行", .require⟩
theorem cases_3e9bab3be2d2_34 : Cases norm_3e9bab3be2d2_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城管执法部门应当向社会公布举报和投诉电话、信箱和电子邮件地址，依法处理有关生活垃圾管理事项的举报和投诉。 -/
def norm_3e9bab3be2d2_35 : Norm := ⟨"城管执法部门", "向社会公布举报和投诉电话、信箱和电子邮件地址，依法处理有关生活垃圾管理事项的举报和投诉", .require⟩
theorem cases_3e9bab3be2d2_35 : Cases norm_3e9bab3be2d2_35 .aligned .opposed := obligation _ _

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
-/
/- 原文节选　第七条　电梯行业协会应当加强行业自律，推进行业诚信体系建设，提供电梯安全培训、宣传教育和咨询等服务，促进行业有序竞争，提高电梯安全服务水平。 -/
def norm_c3bd49e4f748_7 : Norm := ⟨"电梯行业协会", "加强行业自律，推进行业诚信体系建设，提供电梯安全培训、宣传教育和咨询等服务，促进行业有序竞争，提高电梯安全服务水平", .require⟩
theorem cases_c3bd49e4f748_7 : Cases norm_c3bd49e4f748_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　建设工程设计单位应当根据建筑物的使用功能，按照有关规定和标准合理设计电梯底坑、井道、层站、机房等建筑结构，提出电梯配置数量和参数性能的意见。 -/
def norm_c3bd49e4f748_8 : Norm := ⟨"建设工程设计单位", "根据建筑物的使用功能，按照有关规定和标准合理设计电梯底坑、井道、层站、机房等建筑结构，提出电梯配置数量和参数性能的意见", .require⟩
theorem cases_c3bd49e4f748_8 : Cases norm_c3bd49e4f748_8 .aligned .opposed := obligation _ _

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
-/
/- 原文节选　第七条　文化和旅游主管部门应当建立非物质文化遗产代表性项目保护单位和代表性传承人评估管理制度，定期对项目保护单位、代表性传承人履行职责和义务情况开展评估。 -/
def norm_32ac79206290_7 : Norm := ⟨"文化和旅游主管部门", "建立非物质文化遗产代表性项目保护单位和代表性传承人评估管理制度，定期对项目保护单位、代表性传承人履行职责和义务情况开展评估", .require⟩
theorem cases_32ac79206290_7 : Cases norm_32ac79206290_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　文化和旅游主管部门应当组织制定数字化保护业务规范，运用数字化采集、存储技术，对非物质文化遗产代表性项目的内容、表现形式、演变过程、核心技艺和传承实践情况，进行全面、真实、系统的记录，实行数字化保护。 -/
def norm_32ac79206290_11 : Norm := ⟨"文化和旅游主管部门", "组织制定数字化保护业务规范，运用数字化采集、存储技术，对非物质文化遗产代表性项目的内容、表现形式、演变过程、核心技艺和传承实践情况，进行全面、真实、系统的记录，实行数字化保护", .require⟩
theorem cases_32ac79206290_11 : Cases norm_32ac79206290_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　教育部门应当会同文化和旅游主管部门按照国家规定将非物质文化遗产知识纳入中小学教育内容。 -/
def norm_32ac79206290_15 : Norm := ⟨"教育部门", "会同文化和旅游主管部门按照国家规定将非物质文化遗产知识纳入中小学教育内容", .require⟩
theorem cases_32ac79206290_15 : Cases norm_32ac79206290_15 .aligned .opposed := obligation _ _

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
-/
/- 原文节选　第二十七条　饮用水供水单位应当做好取水口和出水口的水质检测工作。 -/
def norm_52420e97313a_27 : Norm := ⟨"饮用水供水单位", "做好取水口和出水口的水质检测工作", .require⟩
theorem cases_52420e97313a_27 : Cases norm_52420e97313a_27 .aligned .opposed := obligation _ _

end LocalLaw.Duty
