import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
-/
/- 原文节选　第七条　各单位应当承包南北两山绿化任务，建立单位的义务植树基地。 -/
def norm_dfee331216e8_7 : Norm := ⟨"各单位", "承包南北两山绿化任务，建立单位的义务植树基地", .require⟩
theorem cases_dfee331216e8_7 : Cases norm_dfee331216e8_7 .aligned .opposed := obligation _ _

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
-/
/- 原文节选　第九条　市人民代表大会常务委员会应当发挥在法规立项环节的主导作用，通过建立立法项目库、编制五年立法规划、年度立法计划、专项立法计划等形式，加强对立法工作的统筹安排。 -/
def norm_e40e3e9871ba_9 : Norm := ⟨"市人民代表大会常务委员会", "发挥在法规立项环节的主导作用，通过建立立法项目库、编制五年立法规划、年度立法计划、专项立法计划等形式，加强对立法工作的统筹安排", .require⟩
theorem cases_e40e3e9871ba_9 : Cases norm_e40e3e9871ba_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民代表大会常务委员会应当依据立法项目库，在每届代表大会第一次会议召开后的四个月之内编制完成本届五年立法规划。 -/
def norm_e40e3e9871ba_11 : Norm := ⟨"市人民代表大会常务委员会", "依据立法项目库，在每届代表大会第一次会议召开后的四个月之内编制完成本届五年立法规划", .require⟩
theorem cases_e40e3e9871ba_11 : Cases norm_e40e3e9871ba_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民代表大会专门委员会和常务委员会有关工作机构应当提前介入政府有关部门和其他机构承担的法规起草工作，掌握工作进度，参与或者组织调研论证，提出意见建议。 -/
def norm_e40e3e9871ba_21 : Norm := ⟨"市人民代表大会专门委员会和常务委员会有关工作机构", "提前介入政府有关部门和其他机构承担的法规起草工作，掌握工作进度，参与或者组织调研论证，提出意见建议", .require⟩
theorem cases_e40e3e9871ba_21 : Cases norm_e40e3e9871ba_21 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市人民代表大会常务委员会相关的工作机构和法制工作机构应当会同法规实施机关共同做好法规公布后的新闻发布等宣传工作。 -/
def norm_e40e3e9871ba_58 : Norm := ⟨"市人民代表大会常务委员会相关的工作机构和法制工作机构", "会同法规实施机关共同做好法规公布后的新闻发布等宣传工作", .require⟩
theorem cases_e40e3e9871ba_58 : Cases norm_e40e3e9871ba_58 .aligned .opposed := obligation _ _

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
-/
/- 原文节选　第五条　市生态环境主管部门应当对全市机动车排气污染防治实施统一监督管理，其所属的市机动车排气污染监督管理机构具体负责全市机动车排气污染防治的日常监督管理。 -/
def norm_cb1297de6897_5 : Norm := ⟨"市生态环境主管部门", "对全市机动车排气污染防治实施统一监督管理，其所属的市机动车排气污染监督管理机构具体负责全市机动车排气污染防治的日常监督管理", .require⟩
theorem cases_cb1297de6897_5 : Cases norm_cb1297de6897_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当根据省人民政府的决定，提前执行国家机动车大气污染物排放标准中相应阶段排放限值，并在执行前向社会公布。 -/
def norm_cb1297de6897_11 : Norm := ⟨"市人民政府", "根据省人民政府的决定，提前执行国家机动车大气污染物排放标准中相应阶段排放限值，并在执行前向社会公布", .require⟩
theorem cases_cb1297de6897_11 : Cases norm_cb1297de6897_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市生态环境主管部门应当建立机动车排气污染防治网络监控系统，对检测过程实施全程监控，并会同公安、交通运输、市场监管等部门建立机动车排气污染防治信息传输系统，实现信息共享。 -/
def norm_cb1297de6897_26 : Norm := ⟨"市生态环境主管部门", "建立机动车排气污染防治网络监控系统，对检测过程实施全程监控，并会同公安、交通运输、市场监管等部门建立机动车排气污染防治信息传输系统，实现信息共享", .require⟩
theorem cases_cb1297de6897_26 : Cases norm_cb1297de6897_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市生态环境主管部门应当建立和完善排气污染监测体系，实现对机动车排气污染状况的科学监测分析及其对环境空气质量影响的准确评价。 -/
def norm_cb1297de6897_27 : Norm := ⟨"市生态环境主管部门", "建立和完善排气污染监测体系，实现对机动车排气污染状况的科学监测分析及其对环境空气质量影响的准确评价", .require⟩
theorem cases_cb1297de6897_27 : Cases norm_cb1297de6897_27 .aligned .opposed := obligation _ _

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
-/
/- 原文节选　第四条　市人民政府应当根据经济效益、社会效益和环境效益相统一的原则，加强对开发区的管理和发展工作。 -/
def norm_b0d80e4bd7f5_4 : Norm := ⟨"市人民政府", "根据经济效益、社会效益和环境效益相统一的原则，加强对开发区的管理和发展工作", .require⟩
theorem cases_b0d80e4bd7f5_4 : Cases norm_b0d80e4bd7f5_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府有关行政管理部门和有关区（县）人民政府应当支持开发区的工作。 -/
def norm_b0d80e4bd7f5_8 : Norm := ⟨"市人民政府有关行政管理部门和有关区（县）人民政府", "支持开发区的工作", .require⟩
theorem cases_b0d80e4bd7f5_8 : Cases norm_b0d80e4bd7f5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　开发区的行政管理部门应当实行政务公开，将其履行职责的依据和审批事项、收费事项、办事程序、办理时限和服务信息予以公布。 -/
def norm_b0d80e4bd7f5_11 : Norm := ⟨"开发区的行政管理部门", "实行政务公开，将其履行职责的依据和审批事项、收费事项、办事程序、办理时限和服务信息予以公布", .require⟩
theorem cases_b0d80e4bd7f5_11 : Cases norm_b0d80e4bd7f5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　国土资源行政主管部门应当优先为开发区安排土地供应计划。 -/
def norm_b0d80e4bd7f5_14 : Norm := ⟨"国土资源行政主管部门", "优先为开发区安排土地供应计划", .require⟩
theorem cases_b0d80e4bd7f5_14 : Cases norm_b0d80e4bd7f5_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　开发区的企事业单位应当依照国家和省、市有关规定，为职工提供安全、卫生的工作条件，保障职工的合法权益。 -/
def norm_b0d80e4bd7f5_25 : Norm := ⟨"开发区的企事业单位", "依照国家和省、市有关规定，为职工提供安全、卫生的工作条件，保障职工的合法权益", .require⟩
theorem cases_b0d80e4bd7f5_25 : Cases norm_b0d80e4bd7f5_25 .aligned .opposed := obligation _ _

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
-/
/- 原文节选　第二十三条　高新区内的组织和个人应当遵守国家税收、统计、会计等法律、法规，按规定向高新区管委会及市人民政府相关部门报送有关报表，并接受监督。 -/
def norm_946244cafcce_23 : Norm := ⟨"高新区内的组织和个人", "遵守国家税收、统计、会计等法律、法规，按规定向高新区管委会及市人民政府相关部门报送有关报表，并接受监督", .require⟩
theorem cases_946244cafcce_23 : Cases norm_946244cafcce_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　高新区的用人单位应当与劳动者依法签订劳动合同，建立劳动关系。 -/
def norm_946244cafcce_27 : Norm := ⟨"高新区的用人单位", "与劳动者依法签订劳动合同，建立劳动关系", .require⟩
theorem cases_946244cafcce_27 : Cases norm_946244cafcce_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　高新区的企业和组织应当依法成立工会组织，并为工会开展活动提供便利和经费。 -/
def norm_946244cafcce_28 : Norm := ⟨"高新区的企业和组织", "依法成立工会组织，并为工会开展活动提供便利和经费", .require⟩
theorem cases_946244cafcce_28 : Cases norm_946244cafcce_28 .aligned .opposed := obligation _ _

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
-/
/- 原文节选　第十一条　卫生健康行政主管部门应当加强对学校卫生防疫和卫生保健、饮用水卫生安全、教学和生活环境卫生安全等的监督检查。 -/
def norm_96a78d067c72_11 : Norm := ⟨"卫生健康行政主管部门", "加强对学校卫生防疫和卫生保健、饮用水卫生安全、教学和生活环境卫生安全等的监督检查", .require⟩
theorem cases_96a78d067c72_11 : Cases norm_96a78d067c72_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学校应当制定具有科学、可操作性的事故应急预案，报所属教育行政主管部门和所在地公安机关备案。 -/
def norm_96a78d067c72_22 : Norm := ⟨"学校", "制定具有科学、可操作性的事故应急预案，报所属教育行政主管部门和所在地公安机关备案", .require⟩
theorem cases_96a78d067c72_22 : Cases norm_96a78d067c72_22 .aligned .opposed := obligation _ _

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
-/
/- 原文节选　第十三条　县人民政府应当依据古梨树保护、管理和利用专项规划划定古梨树的核心保护区和生态保育区。 -/
def norm_452a65d7b3fd_13 : Norm := ⟨"县人民政府", "依据古梨树保护、管理和利用专项规划划定古梨树的核心保护区和生态保育区", .require⟩
theorem cases_452a65d7b3fd_13 : Cases norm_452a65d7b3fd_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　古梨树保护管理机构应当每三年进行一次资源普查，每年组织一次重点抽查，对古梨树登记、拍照、编号，更新资源档案，报县人民政府、市林业行政主管部门备案，与镇人民政府信息共享，并及时向社会公布。 -/
def norm_452a65d7b3fd_16 : Norm := ⟨"古梨树保护管理机构", "每三年进行一次资源普查，每年组织一次重点抽查，对古梨树登记、拍照、编号，更新资源档案，报县人民政府、市林业行政主管部门备案，与镇人民政府信息共享，并及时向社会公布", .require⟩
theorem cases_452a65d7b3fd_16 : Cases norm_452a65d7b3fd_16 .aligned .opposed := obligation _ _

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
-/
/- 原文节选　第二十条　市生态环境行政主管部门及其派出机构应当配合国家和省有关部门做好本市饮用水水源地水质监测工作，督促问题整改。 -/
def norm_e6bc8387b3b0_20 : Norm := ⟨"市生态环境行政主管部门及其派出机构", "配合国家和省有关部门做好本市饮用水水源地水质监测工作，督促问题整改", .require⟩
theorem cases_e6bc8387b3b0_20 : Cases norm_e6bc8387b3b0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　供水企业应当根据供水规模设立标准化检测机构，健全水质检测制度，按照规定标准和程序对原水、工序水、出厂水、管网水、用户终端水等的水质进行检测，定期向社会公开水质检测信息。 -/
def norm_e6bc8387b3b0_22 : Norm := ⟨"供水企业", "根据供水规模设立标准化检测机构，健全水质检测制度，按照规定标准和程序对原水、工序水、出厂水、管网水、用户终端水等的水质进行检测，定期向社会公开水质检测信息", .require⟩
theorem cases_e6bc8387b3b0_22 : Cases norm_e6bc8387b3b0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自改装、迁移或者拆除原有公共供水设施。 -/
def norm_e6bc8387b3b0_26 : Norm := ⟨"任何单位和个人", "擅自改装、迁移或者拆除原有公共供水设施", .forbid⟩
theorem cases_e6bc8387b3b0_26 : Cases norm_e6bc8387b3b0_26 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　供水企业应当建立健全内部管理机制和工作规程，加强技术革新和节能降耗，做好供水设施设备的建设改造、管理维护、清洗消毒等工作，采取有效举措防范、控制供水安全风险，不断提高供水企业经营管理能力和服务水平，切实保障用水供给和供水质量。 -/
def norm_e6bc8387b3b0_32 : Norm := ⟨"供水企业", "建立健全内部管理机制和工作规程，加强技术革新和节能降耗，做好供水设施设备的建设改造、管理维护、清洗消毒等工作，采取有效举措防范、控制供水安全风险，不断提高供水企业经营管理能力和服务水平，切实保障用水供给和供水质量", .require⟩
theorem cases_e6bc8387b3b0_32 : Cases norm_e6bc8387b3b0_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供水企业应当与用户签订供用水合同，明确供用水双方的权利和义务。 -/
def norm_e6bc8387b3b0_33 : Norm := ⟨"供水企业", "与用户签订供用水合同，明确供用水双方的权利和义务", .require⟩
theorem cases_e6bc8387b3b0_33 : Cases norm_e6bc8387b3b0_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供水企业应当保持不间断供水。 -/
def norm_e6bc8387b3b0_35 : Norm := ⟨"供水企业", "保持不间断供水", .require⟩
theorem cases_e6bc8387b3b0_35 : Cases norm_e6bc8387b3b0_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　二次供水单位应当配备取得健康证明的专（兼）职人员负责设备管理、维修、养护工作。 -/
def norm_e6bc8387b3b0_48 : Norm := ⟨"二次供水单位", "配备取得健康证明的专（兼）职人员负责设备管理、维修、养护工作", .require⟩
theorem cases_e6bc8387b3b0_48 : Cases norm_e6bc8387b3b0_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　二次供水单位应当建立健全水质检测管理制度和管理档案，确定专（兼）职人员负责水质管理。 -/
def norm_e6bc8387b3b0_50 : Norm := ⟨"二次供水单位", "建立健全水质检测管理制度和管理档案，确定专（兼）职人员负责水质管理", .require⟩
theorem cases_e6bc8387b3b0_50 : Cases norm_e6bc8387b3b0_50 .aligned .opposed := obligation _ _

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
-/
/- 原文节选　第二十四条　供热单位应当严格依照合同供热，保证供热设施正常运行。 -/
def norm_196f303b1151_24 : Norm := ⟨"供热单位", "严格依照合同供热，保证供热设施正常运行", .require⟩
theorem cases_196f303b1151_24 : Cases norm_196f303b1151_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供热单位应当按照国家相关技术规范，对热用户室温随机进行检测。 -/
def norm_196f303b1151_25 : Norm := ⟨"供热单位", "按照国家相关技术规范，对热用户室温随机进行检测", .require⟩
theorem cases_196f303b1151_25 : Cases norm_196f303b1151_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　供热单位应当在供热期结束后两个月内将本供热期的成本决算表报同级供热用热行政主管部门备案。 -/
def norm_196f303b1151_28 : Norm := ⟨"供热单位", "在供热期结束后两个月内将本供热期的成本决算表报同级供热用热行政主管部门备案", .require⟩
theorem cases_196f303b1151_28 : Cases norm_196f303b1151_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当逐步建立供热价格与供热能源价格联动机制。 -/
def norm_196f303b1151_31 : Norm := ⟨"市人民政府", "逐步建立供热价格与供热能源价格联动机制", .require⟩
theorem cases_196f303b1151_31 : Cases norm_196f303b1151_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供热单位应当按规定计提供热设备折旧费，并专项用于供热设备的更新、改造。 -/
def norm_196f303b1151_35 : Norm := ⟨"供热单位", "按规定计提供热设备折旧费，并专项用于供热设备的更新、改造", .require⟩
theorem cases_196f303b1151_35 : Cases norm_196f303b1151_35 .aligned .opposed := obligation _ _

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
-/
/- 原文节选　第十二条　重点工程建设单位应当及时足额缴纳国家和省、市依法规定的费用。 -/
def norm_c5bd880177c3_12 : Norm := ⟨"重点工程建设单位", "及时足额缴纳国家和省、市依法规定的费用", .require⟩
theorem cases_c5bd880177c3_12 : Cases norm_c5bd880177c3_12 .aligned .opposed := obligation _ _

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
-/
/- 原文节选　第二十五条　公安机关应当完善养犬登记档案、与畜牧兽医部门配合做好犬只电子标识的植入和信息管理，建立养犬管理和服务电子信息系统，做到养犬管理部门信息共享，服务公众。 -/
def norm_f2baaa8d7e87_25 : Norm := ⟨"公安机关", "完善养犬登记档案、与畜牧兽医部门配合做好犬只电子标识的植入和信息管理，建立养犬管理和服务电子信息系统，做到养犬管理部门信息共享，服务公众", .require⟩
theorem cases_f2baaa8d7e87_25 : Cases norm_f2baaa8d7e87_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当在远离城市和村庄的地方，按照合理布局、规范管理的原则设立犬只留检所。 -/
def norm_f2baaa8d7e87_36 : Norm := ⟨"市人民政府", "在远离城市和村庄的地方，按照合理布局、规范管理的原则设立犬只留检所", .require⟩
theorem cases_f2baaa8d7e87_36 : Cases norm_f2baaa8d7e87_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府应当按照卫生防疫达标、不扰民和方便交易的原则合理选址，设置规范的犬只交易市场。 -/
def norm_f2baaa8d7e87_44 : Norm := ⟨"市人民政府", "按照卫生防疫达标、不扰民和方便交易的原则合理选址，设置规范的犬只交易市场", .require⟩
theorem cases_f2baaa8d7e87_44 : Cases norm_f2baaa8d7e87_44 .aligned .opposed := obligation _ _

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
-/
/- 原文节选　第八条　市人民政府相关部门应当建立老年人能力综合评估制度，统筹老年人能力、健康、残疾、照护等相关评估工作，并对专业评估组织及其实施的老年人能力综合评估工作进行监督和管理。 -/
def norm_e0f019f0edb5_8 : Norm := ⟨"市人民政府相关部门", "建立老年人能力综合评估制度，统筹老年人能力、健康、残疾、照护等相关评估工作，并对专业评估组织及其实施的老年人能力综合评估工作进行监督和管理", .require⟩
theorem cases_e0f019f0edb5_8 : Cases norm_e0f019f0edb5_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　养老机构应当按照国家有关规定建立健全消防、安全值守、设施设备、食品药品等安全管理制度，明确安全责任制，开展经常性安全检查，及时消除安全隐患。 -/
def norm_e0f019f0edb5_26 : Norm := ⟨"养老机构", "按照国家有关规定建立健全消防、安全值守、设施设备、食品药品等安全管理制度，明确安全责任制，开展经常性安全检查，及时消除安全隐患", .require⟩
theorem cases_e0f019f0edb5_26 : Cases norm_e0f019f0edb5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　养老机构应当针对自然灾害、事故灾难、公共卫生事件和社会安全事件制定突发事件应急预案，定期组织开展应急演练。 -/
def norm_e0f019f0edb5_27 : Norm := ⟨"养老机构", "针对自然灾害、事故灾难、公共卫生事件和社会安全事件制定突发事件应急预案，定期组织开展应急演练", .require⟩
theorem cases_e0f019f0edb5_27 : Cases norm_e0f019f0edb5_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　养老机构应当建立入院评估制度，根据评估结果确定照料护理等级。 -/
def norm_e0f019f0edb5_28 : Norm := ⟨"养老机构", "建立入院评估制度，根据评估结果确定照料护理等级", .require⟩
theorem cases_e0f019f0edb5_28 : Cases norm_e0f019f0edb5_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　养老机构应当与收住的老年人或者其代理人签订服务合同，明确各方权利和义务。 -/
def norm_e0f019f0edb5_29 : Norm := ⟨"养老机构", "与收住的老年人或者其代理人签订服务合同，明确各方权利和义务", .require⟩
theorem cases_e0f019f0edb5_29 : Cases norm_e0f019f0edb5_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　政府运营的养老机构应当按照有关规定在保障民政部门认定的特困供养老年人的养老服务需求的前提下，优先收住经济困难的高龄、失能、残疾和计划生育特殊家庭、享受国家定期抚恤补助待遇等符合政策规定的老年人。 -/
def norm_e0f019f0edb5_32 : Norm := ⟨"政府运营的养老机构", "按照有关规定在保障民政部门认定的特困供养老年人的养老服务需求的前提下，优先收住经济困难的高龄、失能、残疾和计划生育特殊家庭、享受国家定期抚恤补助待遇等符合政策规定的老年人", .require⟩
theorem cases_e0f019f0edb5_32 : Cases norm_e0f019f0edb5_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　养老服务机构应当定期开展对其内部养老服务从业人员的职业道德教育和职业技能培训，提高养老服务从业人员的道德素养和职业技能。 -/
def norm_e0f019f0edb5_43 : Norm := ⟨"养老服务机构", "定期开展对其内部养老服务从业人员的职业道德教育和职业技能培训，提高养老服务从业人员的道德素养和职业技能", .require⟩
theorem cases_e0f019f0edb5_43 : Cases norm_e0f019f0edb5_43 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　养老服务行业组织应当加强行业自律，建立健全行业规范，推动行业诚信体系建设和养老服务标准实施，维护会员合法权益，协调解决养老服务纠纷，引导和督促会员提高服务质量。 -/
def norm_e0f019f0edb5_62 : Norm := ⟨"养老服务行业组织", "加强行业自律，建立健全行业规范，推动行业诚信体系建设和养老服务标准实施，维护会员合法权益，协调解决养老服务纠纷，引导和督促会员提高服务质量", .require⟩
theorem cases_e0f019f0edb5_62 : Cases norm_e0f019f0edb5_62 .aligned .opposed := obligation _ _

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
-/
/- 原文节选　第九条　市人民政府应当根据发展需要和实际情况制定南北两山绿化建设的总体规划和分区规划，并协调本级政府工作部门和有关县（区）人民政府做好宣传动员和组织实施工作。 -/
def norm_c7b9dc5af577_9 : Norm := ⟨"市人民政府", "根据发展需要和实际情况制定南北两山绿化建设的总体规划和分区规划，并协调本级政府工作部门和有关县（区）人民政府做好宣传动员和组织实施工作", .require⟩
theorem cases_c7b9dc5af577_9 : Cases norm_c7b9dc5af577_9 .aligned .opposed := obligation _ _

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
-/
/- 原文节选　第十条　各级人民政府应当积极开展规划研究，采用先进的科学技术，提高城乡规划的科学性和前瞻性，增强城乡规划实施及监督管理的效能。 -/
def norm_63e4f5ba690c_10 : Norm := ⟨"各级人民政府", "积极开展规划研究，采用先进的科学技术，提高城乡规划的科学性和前瞻性，增强城乡规划实施及监督管理的效能", .require⟩
theorem cases_63e4f5ba690c_10 : Cases norm_63e4f5ba690c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　有关部门应当会同市、县人民政府城乡规划主管部门，依据本市、本县的城乡总体规划，组织编制城市、县城、镇规划区内的基础设施和公共服务设施专项规划，按照控制性详细规划的有关程序审批、备案、修改、实施。 -/
def norm_63e4f5ba690c_17 : Norm := ⟨"有关部门", "会同市、县人民政府城乡规划主管部门，依据本市、本县的城乡总体规划，组织编制城市、县城、镇规划区内的基础设施和公共服务设施专项规划，按照控制性详细规划的有关程序审批、备案、修改、实施", .require⟩
theorem cases_63e4f5ba690c_17 : Cases norm_63e4f5ba690c_17 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　设计单位应当在资质范围内严格按照规划条件、建设工程规划要求进行设计工作。 -/
def norm_63e4f5ba690c_46 : Norm := ⟨"设计单位", "在资质范围内严格按照规划条件、建设工程规划要求进行设计工作", .require⟩
theorem cases_63e4f5ba690c_46 : Cases norm_63e4f5ba690c_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　城乡规划主管部门应当不断完善和优化黄河风情线景观规划、南北两山保护专项规划，加强黄河两岸景观风貌的塑造提升，科学有序进行开发建设。 -/
def norm_63e4f5ba690c_58 : Norm := ⟨"城乡规划主管部门", "不断完善和优化黄河风情线景观规划、南北两山保护专项规划，加强黄河两岸景观风貌的塑造提升，科学有序进行开发建设", .require⟩
theorem cases_63e4f5ba690c_58 : Cases norm_63e4f5ba690c_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　城乡规划主管部门应当加强对规划的编制、审批、实施、修改情况的监督检查。 -/
def norm_63e4f5ba690c_61 : Norm := ⟨"城乡规划主管部门", "加强对规划的编制、审批、实施、修改情况的监督检查", .require⟩
theorem cases_63e4f5ba690c_61 : Cases norm_63e4f5ba690c_61 .aligned .opposed := obligation _ _

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
-/
/- 原文节选　第十四条　公共汽车客运经营者应当对公共汽车及客运服务设施定期进行检查、养护和维修，保证其技术、安全性能和相关指标符合国家和行业标准。 -/
def norm_22902c37acd9_14 : Norm := ⟨"公共汽车客运经营者", "对公共汽车及客运服务设施定期进行检查、养护和维修，保证其技术、安全性能和相关指标符合国家和行业标准", .require⟩
theorem cases_22902c37acd9_14 : Cases norm_22902c37acd9_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公共汽车客运经营者应当做好驾驶员、乘务员的教育、培训、管理。 -/
def norm_22902c37acd9_33 : Norm := ⟨"公共汽车客运经营者", "做好驾驶员、乘务员的教育、培训、管理", .require⟩
theorem cases_22902c37acd9_33 : Cases norm_22902c37acd9_33 .aligned .opposed := obligation _ _

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
-/
/- 原文节选　第八条　市自然资源行政主管部门和城市园林绿化行政主管部门应当根据国家有关规定和本市实际，制定城市绿化规划建设指标，报省建设行政主管部门核准，并据此审核、审批各类建设项目的绿地规划和建设计划，依法监督城市绿化各项规划指标的实施。 -/
def norm_ea376b4fdee0_8 : Norm := ⟨"市自然资源行政主管部门和城市园林绿化行政主管部门", "根据国家有关规定和本市实际，制定城市绿化规划建设指标，报省建设行政主管部门核准，并据此审核、审批各类建设项目的绿地规划和建设计划，依法监督城市绿化各项规划指标的实施", .require⟩
theorem cases_ea376b4fdee0_8 : Cases norm_ea376b4fdee0_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市园林绿化管理部门及其工作人员应当及时受理举报，制止和查处有损城市绿地和园林设施的违法行为。 -/
def norm_ea376b4fdee0_25 : Norm := ⟨"城市园林绿化管理部门及其工作人员", "及时受理举报，制止和查处有损城市绿地和园林设施的违法行为", .require⟩
theorem cases_ea376b4fdee0_25 : Cases norm_ea376b4fdee0_25 .aligned .opposed := obligation _ _

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
-/
/- 原文节选　第九条　企业事业单位和其他生产经营单位应当遵守安全管理法律法规，建立健全安全管理规章制度，落实安全主体责任。 -/
def norm_8329ec8dcfcf_9 : Norm := ⟨"企业事业单位和其他生产经营单位", "遵守安全管理法律法规，建立健全安全管理规章制度，落实安全主体责任", .require⟩
theorem cases_8329ec8dcfcf_9 : Cases norm_8329ec8dcfcf_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市基础设施建设单位应当依据法律法规，高标准建设供水、供电、供气、供热、消防、排水防涝、交通、通信、卫生、人防工程等城市基础设施，并依据法律法规和标准同步建设相应的安全技术设施、安全监测监控设备，提升城市基础设施工程质量和安全保障水平，确保城市生命线工程系统的功能良好和正常运行。 -/
def norm_8329ec8dcfcf_17 : Norm := ⟨"城市基础设施建设单位", "依据法律法规，高标准建设供水、供电、供气、供热、消防、排水防涝、交通、通信、卫生、人防工程等城市基础设施，并依据法律法规和标准同步建设相应的安全技术设施、安全监测监控设备，提升城市基础设施工程质量和安全保障水平，确保城市生命线工程系统的功能良好和正常运行", .require⟩
theorem cases_8329ec8dcfcf_17 : Cases norm_8329ec8dcfcf_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　生产经营单位应当加强安全生产管理，依法建立健全全员安全生产责任制和安全生产规章制度，并加强对落实情况的监督考核。 -/
def norm_8329ec8dcfcf_34 : Norm := ⟨"生产经营单位", "加强安全生产管理，依法建立健全全员安全生产责任制和安全生产规章制度，并加强对落实情况的监督考核", .require⟩
theorem cases_8329ec8dcfcf_34 : Cases norm_8329ec8dcfcf_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　危险化学品企业应当建设完成重大危险源的视频监控系统、安全监控系统和监测预警系统。 -/
def norm_8329ec8dcfcf_35 : Norm := ⟨"危险化学品企业", "建设完成重大危险源的视频监控系统、安全监控系统和监测预警系统", .require⟩
theorem cases_8329ec8dcfcf_35 : Cases norm_8329ec8dcfcf_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　特种设备使用单位应当依法向负责特种设备安全监督管理的部门办理使用登记，取得使用登记证书。 -/
def norm_8329ec8dcfcf_37 : Norm := ⟨"特种设备使用单位", "依法向负责特种设备安全监督管理的部门办理使用登记，取得使用登记证书", .require⟩
theorem cases_8329ec8dcfcf_37 : Cases norm_8329ec8dcfcf_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　充电站建设单位应当将充电站运行维护纳入企业安全生产日常管理，依法及时报送隐患排查治理、风险管控和事故事件等安全信息。 -/
def norm_8329ec8dcfcf_47 : Norm := ⟨"充电站建设单位", "将充电站运行维护纳入企业安全生产日常管理，依法及时报送隐患排查治理、风险管控和事故事件等安全信息", .require⟩
theorem cases_8329ec8dcfcf_47 : Cases norm_8329ec8dcfcf_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　各级人民政府应当组织开展自然灾害、事故灾难、安全生产等知识普及和宣传教育培训，将城市安全发展培训纳入干部培训课程体系，提高干部推进城市安全发展的能力。 -/
def norm_8329ec8dcfcf_54 : Norm := ⟨"各级人民政府", "组织开展自然灾害、事故灾难、安全生产等知识普及和宣传教育培训，将城市安全发展培训纳入干部培训课程体系，提高干部推进城市安全发展的能力", .require⟩
theorem cases_8329ec8dcfcf_54 : Cases norm_8329ec8dcfcf_54 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　履行统一领导职责的人民政府应当组织有关部门及时对突发事件的起因、性质、过程和后果开展调查和分析，并对事发地人民政府应急体系建设情况、监测预警与风险管控、应急处置与救援等工作进行评估，制定改进措施，并向上一级人民政府提出报告。 -/
def norm_8329ec8dcfcf_63 : Norm := ⟨"履行统一领导职责的人民政府", "组织有关部门及时对突发事件的起因、性质、过程和后果开展调查和分析，并对事发地人民政府应急体系建设情况、监测预警与风险管控、应急处置与救援等工作进行评估，制定改进措施，并向上一级人民政府提出报告", .require⟩
theorem cases_8329ec8dcfcf_63 : Cases norm_8329ec8dcfcf_63 .aligned .opposed := obligation _ _

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
-/
/- 原文节选　第十五条　任何单位和个人不得擅自在城市建（构）筑物和公共设施及公共场所悬挂、张贴、刻画、喷涂、散发宣传标语、告示、招贴等宣传品。 -/
def norm_1fa8fa7fea79_15 : Norm := ⟨"任何单位和个人", "擅自在城市建（构）筑物和公共设施及公共场所悬挂、张贴、刻画、喷涂、散发宣传标语、告示、招贴等宣传品", .forbid⟩
theorem cases_1fa8fa7fea79_15 : Cases norm_1fa8fa7fea79_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　市市容环境卫生主管部门应当根据本市人口密度、流量和公共场所的需要，制定城市环境卫生设施专项规划，并纳入城市总体规划。 -/
def norm_1fa8fa7fea79_25 : Norm := ⟨"市市容环境卫生主管部门", "根据本市人口密度、流量和公共场所的需要，制定城市环境卫生设施专项规划，并纳入城市总体规划", .require⟩
theorem cases_1fa8fa7fea79_25 : Cases norm_1fa8fa7fea79_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自占用、移动、封闭、拆除和损坏环境卫生设施。 -/
def norm_1fa8fa7fea79_28 : Norm := ⟨"任何单位和个人", "擅自占用、移动、封闭、拆除和损坏环境卫生设施", .forbid⟩
theorem cases_1fa8fa7fea79_28 : Cases norm_1fa8fa7fea79_28 .opposed .aligned := prohibition _ _

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
-/
/- 原文节选　第六条　城市人民政府应当在制定城市供水发展规划的同时，制定节约用水发展规划，并根据节约用水发展规划制定节约用水年度计划。 -/
def norm_56c3efcd5cb8_6 : Norm := ⟨"城市人民政府", "在制定城市供水发展规划的同时，制定节约用水发展规划，并根据节约用水发展规划制定节约用水年度计划", .require⟩
theorem cases_56c3efcd5cb8_6 : Cases norm_56c3efcd5cb8_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市城市节约用水主管部门应当会同有关行业主管部门制定该行业的综合用水定额和单项用水定额，并根据城市供水能力、城市用水计划和行业用水定额，核定下达各用水单位的用水计划指标，按年进行考核。 -/
def norm_56c3efcd5cb8_7 : Norm := ⟨"市城市节约用水主管部门", "会同有关行业主管部门制定该行业的综合用水定额和单项用水定额，并根据城市供水能力、城市用水计划和行业用水定额，核定下达各用水单位的用水计划指标，按年进行考核", .require⟩
theorem cases_56c3efcd5cb8_7 : Cases norm_56c3efcd5cb8_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　供水单位应当按照城市用水计划和核定的用水指标供水，定期向市城市节约用水管理机构提供各用水单位的实际用水情况和有关资料。 -/
def norm_56c3efcd5cb8_8 : Norm := ⟨"供水单位", "按照城市用水计划和核定的用水指标供水，定期向市城市节约用水管理机构提供各用水单位的实际用水情况和有关资料", .require⟩
theorem cases_56c3efcd5cb8_8 : Cases norm_56c3efcd5cb8_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　用水单位应当指定部门和人员，具体负责城市节约用水管理工作，并按照规定向市城市节约用水管理机构或者县（区）城市节约用水主管部门报送有关统计资料。 -/
def norm_56c3efcd5cb8_9 : Norm := ⟨"用水单位", "指定部门和人员，具体负责城市节约用水管理工作，并按照规定向市城市节约用水管理机构或者县（区）城市节约用水主管部门报送有关统计资料", .require⟩
theorem cases_56c3efcd5cb8_9 : Cases norm_56c3efcd5cb8_9 .aligned .opposed := obligation _ _

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
-/
/- 原文节选　第十一条　企业事业单位和其他生产经营者应当履行防治大气污染的法定义务，执行国家和省人民政府规定的大气污染物排放和控制标准，采取有效措施，防治生产经营或者其他活动对大气环境造成的污染，对所造成的损害依法承担责任。 -/
def norm_50618bb65177_11 : Norm := ⟨"企业事业单位和其他生产经营者", "履行防治大气污染的法定义务，执行国家和省人民政府规定的大气污染物排放和控制标准，采取有效措施，防治生产经营或者其他活动对大气环境造成的污染，对所造成的损害依法承担责任", .require⟩
theorem cases_50618bb65177_11 : Cases norm_50618bb65177_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　企业事业单位和其他生产经营者应当按照国家规定对其排放的工业废气和国家规定名录中所列有毒有害大气污染物进行监测，并保存原始监测记录。 -/
def norm_50618bb65177_21 : Norm := ⟨"企业事业单位和其他生产经营者", "按照国家规定对其排放的工业废气和国家规定名录中所列有毒有害大气污染物进行监测，并保存原始监测记录", .require⟩
theorem cases_50618bb65177_21 : Cases norm_50618bb65177_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当制定扶持政策，鼓励和支持高排放机动车船、非道路移动机械提前报废，扶持在用重型柴油车加装或者更换符合要求的排放控制系统。 -/
def norm_50618bb65177_31 : Norm := ⟨"市人民政府", "制定扶持政策，鼓励和支持高排放机动车船、非道路移动机械提前报废，扶持在用重型柴油车加装或者更换符合要求的排放控制系统", .require⟩
theorem cases_50618bb65177_31 : Cases norm_50618bb65177_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　工业涂装企业应当使用低挥发性有机物含量的涂料，记录生产原料、辅料的使用量、废弃量、去向以及挥发性有机物含量。 -/
def norm_50618bb65177_38 : Norm := ⟨"工业涂装企业", "使用低挥发性有机物含量的涂料，记录生产原料、辅料的使用量、废弃量、去向以及挥发性有机物含量", .require⟩
theorem cases_50618bb65177_38 : Cases norm_50618bb65177_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_50618bb65177_47 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_50618bb65177_47 : Cases norm_50618bb65177_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　建设单位应当将防治扬尘污染所需费用列入工程造价，作为不可竞争费用，并在工程承包合同中明确施工单位防治扬尘污染的责任。 -/
def norm_50618bb65177_51 : Norm := ⟨"建设单位", "将防治扬尘污染所需费用列入工程造价，作为不可竞争费用，并在工程承包合同中明确施工单位防治扬尘污染的责任", .require⟩
theorem cases_50618bb65177_51 : Cases norm_50618bb65177_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　施工单位应当在施工工地设置硬质围挡，围挡之间以及围挡与防溢座之间无缝隙，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。 -/
def norm_50618bb65177_52 : Norm := ⟨"施工单位", "在施工工地设置硬质围挡，围挡之间以及围挡与防溢座之间无缝隙，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施", .require⟩
theorem cases_50618bb65177_52 : Cases norm_50618bb65177_52 .aligned .opposed := obligation _ _

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
-/
/- 原文节选　第四条　市人民政府应当将客运出租汽车行业发展纳入本市综合交通运输体系发展规划，建立客运出租汽车管理综合协调机制，统筹发展巡游车和网约车，促进业态融合，构建多样化、差异化出行体系，维护公平竞争的市场秩序。 -/
def norm_b5f79c8eeb78_4 : Norm := ⟨"市人民政府", "将客运出租汽车行业发展纳入本市综合交通运输体系发展规划，建立客运出租汽车管理综合协调机制，统筹发展巡游车和网约车，促进业态融合，构建多样化、差异化出行体系，维护公平竞争的市场秩序", .require⟩
theorem cases_b5f79c8eeb78_4 : Cases norm_b5f79c8eeb78_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　巡游车经营者不得出租或者擅自转让巡游车车辆经营权。 -/
def norm_b5f79c8eeb78_13 : Norm := ⟨"巡游车经营者", "出租或者擅自转让巡游车车辆经营权", .forbid⟩
theorem cases_b5f79c8eeb78_13 : Cases norm_b5f79c8eeb78_13 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　客运出租汽车经营者应当依法建立健全安全生产责任制、安全生产管理制度和安全生产操作规程，设置安全生产管理机构，依法配备安全生产管理人员，开展行业领域风险评估和隐患排查工作，将事故隐患排查治理情况如实记录并向从业人员通报。 -/
def norm_b5f79c8eeb78_41 : Norm := ⟨"客运出租汽车经营者", "依法建立健全安全生产责任制、安全生产管理制度和安全生产操作规程，设置安全生产管理机构，依法配备安全生产管理人员，开展行业领域风险评估和隐患排查工作，将事故隐患排查治理情况如实记录并向从业人员通报", .require⟩
theorem cases_b5f79c8eeb78_41 : Cases norm_b5f79c8eeb78_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　客运出租汽车经营者应当加强对从业人员的安全生产、职业技能、职业道德等方面的培训教育并如实记录，按照规定如实告知有关的安全生产事项，全面提升从业人员素质，确保客运出租汽车经营服务安全。 -/
def norm_b5f79c8eeb78_42 : Norm := ⟨"客运出租汽车经营者", "加强对从业人员的安全生产、职业技能、职业道德等方面的培训教育并如实记录，按照规定如实告知有关的安全生产事项，全面提升从业人员素质，确保客运出租汽车经营服务安全", .require⟩
theorem cases_b5f79c8eeb78_42 : Cases norm_b5f79c8eeb78_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　客运出租汽车经营者应当将车辆配备的具有行驶记录功能的卫星定位装置和智能视频监控装置接入监控平台，对其车辆与驾驶员实行动态监控。 -/
def norm_b5f79c8eeb78_43 : Norm := ⟨"客运出租汽车经营者", "将车辆配备的具有行驶记录功能的卫星定位装置和智能视频监控装置接入监控平台，对其车辆与驾驶员实行动态监控", .require⟩
theorem cases_b5f79c8eeb78_43 : Cases norm_b5f79c8eeb78_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　客运出租汽车经营者应当建立应急救援队伍，制定有关交通事故、自然灾害、突发公共卫生事件以及其他突发事件的客运出租汽车经营服务应急预案，报所属地交通运输主管部门备案，并定期组织演练。 -/
def norm_b5f79c8eeb78_44 : Norm := ⟨"客运出租汽车经营者", "建立应急救援队伍，制定有关交通事故、自然灾害、突发公共卫生事件以及其他突发事件的客运出租汽车经营服务应急预案，报所属地交通运输主管部门备案，并定期组织演练", .require⟩
theorem cases_b5f79c8eeb78_44 : Cases norm_b5f79c8eeb78_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　发展改革部门应当会同交通运输主管部门加强客运出租汽车运价监测，完善巡游车定价机制。 -/
def norm_b5f79c8eeb78_47 : Norm := ⟨"发展改革部门", "会同交通运输主管部门加强客运出租汽车运价监测，完善巡游车定价机制", .require⟩
theorem cases_b5f79c8eeb78_47 : Cases norm_b5f79c8eeb78_47 .aligned .opposed := obligation _ _

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
-/
/- 原文节选　第十条　市政设施行政主管部门应当建立公众参与制度，组织引导公众参与市政设施的规划、建设和管理工作，充分尊重和听取公众意见，接受公众监督。 -/
def norm_2d08586e9de8_10 : Norm := ⟨"市政设施行政主管部门", "建立公众参与制度，组织引导公众参与市政设施的规划、建设和管理工作，充分尊重和听取公众意见，接受公众监督", .require⟩
theorem cases_2d08586e9de8_10 : Cases norm_2d08586e9de8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市政设施行政主管部门应当根据本地降雨量规律和暴雨内涝风险情况，逐步提高城市防洪排涝设施建设标准。 -/
def norm_2d08586e9de8_18 : Norm := ⟨"市政设施行政主管部门", "根据本地降雨量规律和暴雨内涝风险情况，逐步提高城市防洪排涝设施建设标准", .require⟩
theorem cases_2d08586e9de8_18 : Cases norm_2d08586e9de8_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市政设施行政主管部门应当加强对市政设施养护维修的监督检查，防止安全事故发生。 -/
def norm_2d08586e9de8_22 : Norm := ⟨"市政设施行政主管部门", "加强对市政设施养护维修的监督检查，防止安全事故发生", .require⟩
theorem cases_2d08586e9de8_22 : Cases norm_2d08586e9de8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市政设施行政主管部门及其市政设施维护管理机构应当制定市政设施突发事件应急预案，建立突发事件应急处置机制，成立突发事件应急队伍，配备相应的应急救援装备和物资，每半年至少组织一次应急演练，确保在发生突发事件时能够及时处置。 -/
def norm_2d08586e9de8_23 : Norm := ⟨"市政设施行政主管部门及其市政设施维护管理机构", "制定市政设施突发事件应急预案，建立突发事件应急处置机制，成立突发事件应急队伍，配备相应的应急救援装备和物资，每半年至少组织一次应急演练，确保在发生突发事件时能够及时处置", .require⟩
theorem cases_2d08586e9de8_23 : Cases norm_2d08586e9de8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市政设施行政主管部门及其市政设施维护管理机构应当建立城市内涝防治预警、联动机制，对易涝点的管理责任到人，对排水设施进行日常巡查和定期检测，及时排查治理雨污混接管道、清疏堵塞的排水管网，保障汛期排水设施安全运行。 -/
def norm_2d08586e9de8_24 : Norm := ⟨"市政设施行政主管部门及其市政设施维护管理机构", "建立城市内涝防治预警、联动机制，对易涝点的管理责任到人，对排水设施进行日常巡查和定期检测，及时排查治理雨污混接管道、清疏堵塞的排水管网，保障汛期排水设施安全运行", .require⟩
theorem cases_2d08586e9de8_24 : Cases norm_2d08586e9de8_24 .aligned .opposed := obligation _ _

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
-/
/- 原文节选　第七条　殡葬主管部门应当加强殡葬职工队伍建设，提高殡葬职工的职业道德水准和业务素质，改善殡葬职工的工作环境和生活条件。 -/
def norm_1bbf353f357e_7 : Norm := ⟨"殡葬主管部门", "加强殡葬职工队伍建设，提高殡葬职工的职业道德水准和业务素质，改善殡葬职工的工作环境和生活条件", .require⟩
theorem cases_1bbf353f357e_7 : Cases norm_1bbf353f357e_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　民政部门应当对殡仪馆、火葬场、殡仪服务站、骨灰堂、公墓、农村公益性墓地等殡葬服务单位和殡葬设备、殡葬用品制造、销售单位加强管理，进行监督检查。 -/
def norm_1bbf353f357e_25 : Norm := ⟨"民政部门", "对殡仪馆、火葬场、殡仪服务站、骨灰堂、公墓、农村公益性墓地等殡葬服务单位和殡葬设备、殡葬用品制造、销售单位加强管理，进行监督检查", .require⟩
theorem cases_1bbf353f357e_25 : Cases norm_1bbf353f357e_25 .aligned .opposed := obligation _ _

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
-/
/- 原文节选　第八条　各级人民政府及有关部门应当采取多种形式，组织开展气象灾害防御知识的宣传普及，提高社会公众的防灾减灾意识和应急避险能力。 -/
def norm_dd3e8bf2a08b_8 : Norm := ⟨"各级人民政府及有关部门", "采取多种形式，组织开展气象灾害防御知识的宣传普及，提高社会公众的防灾减灾意识和应急避险能力", .require⟩
theorem cases_dd3e8bf2a08b_8 : Cases norm_dd3e8bf2a08b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市气象主管机构应当会同有关行业主管部门，确定气象灾害防御重点单位，并向社会公布。 -/
def norm_dd3e8bf2a08b_17 : Norm := ⟨"市气象主管机构", "会同有关行业主管部门，确定气象灾害防御重点单位，并向社会公布", .require⟩
theorem cases_dd3e8bf2a08b_17 : Cases norm_dd3e8bf2a08b_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　气象灾害发生地的县（区）人民政府应当组织有关部门开展灾情调查工作。 -/
def norm_dd3e8bf2a08b_28 : Norm := ⟨"气象灾害发生地的县（区）人民政府", "组织有关部门开展灾情调查工作", .require⟩
theorem cases_dd3e8bf2a08b_28 : Cases norm_dd3e8bf2a08b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府及有关部门和单位应当根据本地降雨情况，做好暴雨和短时强降水防御应对工作。 -/
def norm_dd3e8bf2a08b_31 : Norm := ⟨"各级人民政府及有关部门和单位", "根据本地降雨情况，做好暴雨和短时强降水防御应对工作", .require⟩
theorem cases_dd3e8bf2a08b_31 : Cases norm_dd3e8bf2a08b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当将防雷减灾工作纳入公共安全监督管理范围。 -/
def norm_dd3e8bf2a08b_32 : Norm := ⟨"各级人民政府", "将防雷减灾工作纳入公共安全监督管理范围", .require⟩
theorem cases_dd3e8bf2a08b_32 : Cases norm_dd3e8bf2a08b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　冰雹多发区域的各级人民政府应当组织气象、农业农村、林业等有关部门和单位，加强冰雹灾害的调查，确定重点防范区，适时开展人工防雹作业。 -/
def norm_dd3e8bf2a08b_33 : Norm := ⟨"冰雹多发区域的各级人民政府", "组织气象、农业农村、林业等有关部门和单位，加强冰雹灾害的调查，确定重点防范区，适时开展人工防雹作业", .require⟩
theorem cases_dd3e8bf2a08b_33 : Cases norm_dd3e8bf2a08b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府及有关部门和单位应当根据本地降雪、寒潮、霜冻发生情况，加强供热、供水、电力、通信等管线和道路的巡查，做好管线冰冻、道路结冰防范和交通疏导，引导群众做好防寒保暖准备。 -/
def norm_dd3e8bf2a08b_35 : Norm := ⟨"各级人民政府及有关部门和单位", "根据本地降雪、寒潮、霜冻发生情况，加强供热、供水、电力、通信等管线和道路的巡查，做好管线冰冻、道路结冰防范和交通疏导，引导群众做好防寒保暖准备", .require⟩
theorem cases_dd3e8bf2a08b_35 : Cases norm_dd3e8bf2a08b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　供电企业应当根据气象主管机构提供的高温天气预报预警信息，做好供电准备、电网运营监控和电力调配工作。 -/
def norm_dd3e8bf2a08b_36 : Norm := ⟨"供电企业", "根据气象主管机构提供的高温天气预报预警信息，做好供电准备、电网运营监控和电力调配工作", .require⟩
theorem cases_dd3e8bf2a08b_36 : Cases norm_dd3e8bf2a08b_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　人工影响天气作业单位应当为实施作业的人员办理人身意外伤害保险，并由当地人民政府将作业人员纳入公益性岗位管理或者给予适当报酬。 -/
def norm_dd3e8bf2a08b_42 : Norm := ⟨"人工影响天气作业单位", "为实施作业的人员办理人身意外伤害保险，并由当地人民政府将作业人员纳入公益性岗位管理或者给予适当报酬", .require⟩
theorem cases_dd3e8bf2a08b_42 : Cases norm_dd3e8bf2a08b_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　气象灾害防御相关行业组织应当加强行业自律，制定行业规范，开展防灾减灾培训，提升专业技术能力和行业服务水平，配合有关部门做好气象灾害防御工作。 -/
def norm_dd3e8bf2a08b_45 : Norm := ⟨"气象灾害防御相关行业组织", "加强行业自律，制定行业规范，开展防灾减灾培训，提升专业技术能力和行业服务水平，配合有关部门做好气象灾害防御工作", .require⟩
theorem cases_dd3e8bf2a08b_45 : Cases norm_dd3e8bf2a08b_45 .aligned .opposed := obligation _ _

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
-/
/- 原文节选　第七条　城市规划部门和行业主管部门应当根据食用清真食品的少数民族分布状况，合理规划和指导设置生产、经营清真食品的网点，妥善处理与相邻非清真食品经营的关系。 -/
def norm_b7995debe37b_7 : Norm := ⟨"城市规划部门和行业主管部门", "根据食用清真食品的少数民族分布状况，合理规划和指导设置生产、经营清真食品的网点，妥善处理与相邻非清真食品经营的关系", .require⟩
theorem cases_b7995debe37b_7 : Cases norm_b7995debe37b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　民族事务行政管理部门及其工作人员必须忠于职守，秉公执法，及时受理人民群众的举报、投诉，认真查处清真食品生产、经营活动中的违法行为。 -/
def norm_b7995debe37b_12 : Norm := ⟨"民族事务行政管理部门及其工作人员", "忠于职守，秉公执法，及时受理人民群众的举报、投诉，认真查处清真食品生产、经营活动中的违法行为", .require⟩
theorem cases_b7995debe37b_12 : Cases norm_b7995debe37b_12 .aligned .opposed := obligation _ _

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
-/
/- 原文节选　第八条　燃气行业协会应当加强行业自律管理，督促燃气经营者提高服务质量和技术水平。 -/
def norm_5e104a6dae02_8 : Norm := ⟨"燃气行业协会", "加强行业自律管理，督促燃气经营者提高服务质量和技术水平", .require⟩
theorem cases_5e104a6dae02_8 : Cases norm_5e104a6dae02_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当建立健全燃气应急储备制度，规划建设燃气应急气源储备基地，组织编制燃气应急预案，采取综合措施提高燃气应急保障能力。 -/
def norm_5e104a6dae02_15 : Norm := ⟨"市人民政府", "建立健全燃气应急储备制度，规划建设燃气应急气源储备基地，组织编制燃气应急预案，采取综合措施提高燃气应急保障能力", .require⟩
theorem cases_5e104a6dae02_15 : Cases norm_5e104a6dae02_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　管道燃气经营者应当与燃气用户签订供用气合同，并按照相关法律法规和本条例的规定以及供用气合同的约定，对其供气范围内的市政燃气设施、建筑区划内业主专有部分以外的燃气设施承担运行、维护、抢修和更新改造的责任，对单位燃气用户的燃气设施承担相应的管理责任。 -/
def norm_5e104a6dae02_18 : Norm := ⟨"管道燃气经营者", "与燃气用户签订供用气合同，并按照相关法律法规和本条例的规定以及供用气合同的约定，对其供气范围内的市政燃气设施、建筑区划内业主专有部分以外的燃气设施承担运行、维护、抢修和更新改造的责任，对单位燃气用户的燃气设施承担相应的管理责任", .require⟩
theorem cases_5e104a6dae02_18 : Cases norm_5e104a6dae02_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　燃气经营者应当向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气。 -/
def norm_5e104a6dae02_20 : Norm := ⟨"燃气经营者", "向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气", .require⟩
theorem cases_5e104a6dae02_20 : Cases norm_5e104a6dae02_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　燃气经营者应当每两年对居民用户燃气计量装置出口后的用户设施以及燃气器具的安装、使用情况免费进行一次安全检查，并对用户安全用气给予技术指导。 -/
def norm_5e104a6dae02_21 : Norm := ⟨"燃气经营者", "每两年对居民用户燃气计量装置出口后的用户设施以及燃气器具的安装、使用情况免费进行一次安全检查，并对用户安全用气给予技术指导", .require⟩
theorem cases_5e104a6dae02_21 : Cases norm_5e104a6dae02_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　燃气经营者应当建立健全安全管理制度和技术操作规程，加强对燃气设施的安全检查和设备检修，做好安全工作和事故的预防、处理。 -/
def norm_5e104a6dae02_29 : Norm := ⟨"燃气经营者", "建立健全安全管理制度和技术操作规程，加强对燃气设施的安全检查和设备检修，做好安全工作和事故的预防、处理", .require⟩
theorem cases_5e104a6dae02_29 : Cases norm_5e104a6dae02_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府燃气管理部门应当会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。 -/
def norm_5e104a6dae02_34 : Norm := ⟨"县级以上人民政府燃气管理部门", "会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布", .require⟩
theorem cases_5e104a6dae02_34 : Cases norm_5e104a6dae02_34 .aligned .opposed := obligation _ _

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
-/
/- 原文节选　第十七条　单位和个人应当遵守城市生活饮用水水源保护的法律法规，维护供水设施，防止水污染。 -/
def norm_8633607682b5_17 : Norm := ⟨"单位和个人", "遵守城市生活饮用水水源保护的法律法规，维护供水设施，防止水污染", .require⟩
theorem cases_8633607682b5_17 : Cases norm_8633607682b5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　个人应当自觉参加本单位、社区居民委员会组织的爱国卫生活动，遵守公共环境卫生规定，维护公共环境卫生，爱护公共卫生设施，养成文明卫生习惯，形成健康生活方式。 -/
def norm_8633607682b5_24 : Norm := ⟨"个人", "自觉参加本单位、社区居民委员会组织的爱国卫生活动，遵守公共环境卫生规定，维护公共环境卫生，爱护公共卫生设施，养成文明卫生习惯，形成健康生活方式", .require⟩
theorem cases_8633607682b5_24 : Cases norm_8633607682b5_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　中小学和学前教育机构应当按照国家和省有关要求开设健康教育课程，开展健康教育活动，培养学生健康的生活方式和行为习惯。 -/
def norm_8633607682b5_33 : Norm := ⟨"中小学和学前教育机构", "按照国家和省有关要求开设健康教育课程，开展健康教育活动，培养学生健康的生活方式和行为习惯", .require⟩
theorem cases_8633607682b5_33 : Cases norm_8633607682b5_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　单位和个人应当遵守公共场所控制吸烟的有关法规和规定，控制吸烟，减少烟草烟雾危害。 -/
def norm_8633607682b5_34 : Norm := ⟨"单位和个人", "遵守公共场所控制吸烟的有关法规和规定，控制吸烟，减少烟草烟雾危害", .require⟩
theorem cases_8633607682b5_34 : Cases norm_8633607682b5_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　物业服务企业应当按照国家标准和技术规范，对其管理区域内公共场所、共用设施的病媒生物实施预防控制，并在物业服务合同中载明。 -/
def norm_8633607682b5_39 : Norm := ⟨"物业服务企业", "按照国家标准和技术规范，对其管理区域内公共场所、共用设施的病媒生物实施预防控制，并在物业服务合同中载明", .require⟩
theorem cases_8633607682b5_39 : Cases norm_8633607682b5_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　单位应当配合爱卫办组织的爱国卫生监督考核工作，根据要求提供相关资料，对存在的问题进行整改。 -/
def norm_8633607682b5_45 : Norm := ⟨"单位", "配合爱卫办组织的爱国卫生监督考核工作，根据要求提供相关资料，对存在的问题进行整改", .require⟩
theorem cases_8633607682b5_45 : Cases norm_8633607682b5_45 .aligned .opposed := obligation _ _

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
-/
/- 原文节选　第九条　市物业服务管理行业协会应当加强行业自律管理，规范行业行为，促进物业服务人及从业人员依法经营、诚信服务,提升物业服务水平。 -/
def norm_1688784fbd3c_9 : Norm := ⟨"市物业服务管理行业协会", "加强行业自律管理，规范行业行为，促进物业服务人及从业人员依法经营、诚信服务,提升物业服务水平", .require⟩
theorem cases_1688784fbd3c_9 : Cases norm_1688784fbd3c_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　业主委员会应当建立接待制度，接受业主、物业使用人的咨询、投诉和监督。 -/
def norm_1688784fbd3c_23 : Norm := ⟨"业主委员会", "建立接待制度，接受业主、物业使用人的咨询、投诉和监督", .require⟩
theorem cases_1688784fbd3c_23 : Cases norm_1688784fbd3c_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　住宅物业的建设单位应当通过招标投标方式选聘物业服务人进行前期物业服务，并签订前期物业服务合同。 -/
def norm_1688784fbd3c_37 : Norm := ⟨"住宅物业的建设单位", "通过招标投标方式选聘物业服务人进行前期物业服务，并签订前期物业服务合同", .require⟩
theorem cases_1688784fbd3c_37 : Cases norm_1688784fbd3c_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　新建物业的建设单位应当按照国家规定的保修期限和保修范围，承担物业的保修责任。 -/
def norm_1688784fbd3c_39 : Norm := ⟨"新建物业的建设单位", "按照国家规定的保修期限和保修范围，承担物业的保修责任", .require⟩
theorem cases_1688784fbd3c_39 : Cases norm_1688784fbd3c_39 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　业主应当遵守管理规约，按照物业服务合同约定履行义务。 -/
def norm_1688784fbd3c_56 : Norm := ⟨"业主", "遵守管理规约，按照物业服务合同约定履行义务", .require⟩
theorem cases_1688784fbd3c_56 : Cases norm_1688784fbd3c_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市人民政府应当建立覆盖建设单位、物业服务人、物业服务企业负责人、物业服务项目负责人、业主委员会和物业管理委员会成员等的物业服务管理信用体系。 -/
def norm_1688784fbd3c_58 : Norm := ⟨"市人民政府", "建立覆盖建设单位、物业服务人、物业服务企业负责人、物业服务项目负责人、业主委员会和物业管理委员会成员等的物业服务管理信用体系", .require⟩
theorem cases_1688784fbd3c_58 : Cases norm_1688784fbd3c_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　市住房和城乡建设行政主管部门应当与法院、仲裁机构、相关部门、物业服务管理行业协会、街道办事处、乡（镇）人民政府和公用企事业单位等建立物业服务管理信用信息汇集共享机制，及时收集物业服务管理相关信用信息。 -/
def norm_1688784fbd3c_59 : Norm := ⟨"市住房和城乡建设行政主管部门", "与法院、仲裁机构、相关部门、物业服务管理行业协会、街道办事处、乡（镇）人民政府和公用企事业单位等建立物业服务管理信用信息汇集共享机制，及时收集物业服务管理相关信用信息", .require⟩
theorem cases_1688784fbd3c_59 : Cases norm_1688784fbd3c_59 .aligned .opposed := obligation _ _

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
-/
/- 原文节选　第十一条　村（居）民委员会应当充分发挥基层群众性自治组织作用，履行法定职责，协助乡镇人民政府（街道办事处）做好基层治理相关工作。 -/
def norm_a6cc13ee45bf_11 : Norm := ⟨"村（居）民委员会", "充分发挥基层群众性自治组织作用，履行法定职责，协助乡镇人民政府（街道办事处）做好基层治理相关工作", .require⟩
theorem cases_a6cc13ee45bf_11 : Cases norm_a6cc13ee45bf_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　村（居）民委员会应当对涉及村（居）民切身利益的公共事务、公益事业以及村（居）民反映的实际困难和矛盾纠纷，组织村（居）民以及其他利益相关方开展协商。 -/
def norm_a6cc13ee45bf_16 : Norm := ⟨"村（居）民委员会", "对涉及村（居）民切身利益的公共事务、公益事业以及村（居）民反映的实际困难和矛盾纠纷，组织村（居）民以及其他利益相关方开展协商", .require⟩
theorem cases_a6cc13ee45bf_16 : Cases norm_a6cc13ee45bf_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　村（居）民委员会应当实行村（居）务公开制度，及时公布依法需要公开的事项，接受村（居）民监督。 -/
def norm_a6cc13ee45bf_17 : Norm := ⟨"村（居）民委员会", "实行村（居）务公开制度，及时公布依法需要公开的事项，接受村（居）民监督", .require⟩
theorem cases_a6cc13ee45bf_17 : Cases norm_a6cc13ee45bf_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县（区）人民政府应当依法制定并公开乡镇人民政府（街道办事处）履行职责事项清单，并实行动态调整。 -/
def norm_a6cc13ee45bf_19 : Norm := ⟨"县（区）人民政府", "依法制定并公开乡镇人民政府（街道办事处）履行职责事项清单，并实行动态调整", .require⟩
theorem cases_a6cc13ee45bf_19 : Cases norm_a6cc13ee45bf_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县（区）人民政府及其有关部门应当落实村（社区）综合服务税收、公用事业收费、用工保险等优惠政策。 -/
def norm_a6cc13ee45bf_37 : Norm := ⟨"县（区）人民政府及其有关部门", "落实村（社区）综合服务税收、公用事业收费、用工保险等优惠政策", .require⟩
theorem cases_a6cc13ee45bf_37 : Cases norm_a6cc13ee45bf_37 .aligned .opposed := obligation _ _

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
-/
/- 原文节选　第十一条　市科学技术行政主管部门应当会同有关部门制定本地区科学技术资源共享扶持政策，推动区域科学技术资源的整合与共享。 -/
def norm_7e245bdd920b_11 : Norm := ⟨"市科学技术行政主管部门", "会同有关部门制定本地区科学技术资源共享扶持政策，推动区域科学技术资源的整合与共享", .require⟩
theorem cases_7e245bdd920b_11 : Cases norm_7e245bdd920b_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　国有企业应当建立技术创新目标责任制，将研发投入强度、研发机构建设、新产品销售收入、知识产权收益、执行国家产业政策、创新人才团队建设等作为企业负责人绩效考核的重要指标。 -/
def norm_7e245bdd920b_24 : Norm := ⟨"国有企业", "建立技术创新目标责任制，将研发投入强度、研发机构建设、新产品销售收入、知识产权收益、执行国家产业政策、创新人才团队建设等作为企业负责人绩效考核的重要指标", .require⟩
theorem cases_7e245bdd920b_24 : Cases norm_7e245bdd920b_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当建立以技术创新市场为导向的科技人才评价标准，完善科技人员的考核评价和技术职务聘用制度，将科学研究、技术创新和科技成果推广应用、产业化情况作为考核评价和技术职务聘用的重要依据。 -/
def norm_7e245bdd920b_36 : Norm := ⟨"市人民政府", "建立以技术创新市场为导向的科技人才评价标准，完善科技人员的考核评价和技术职务聘用制度，将科学研究、技术创新和科技成果推广应用、产业化情况作为考核评价和技术职务聘用的重要依据", .require⟩
theorem cases_7e245bdd920b_36 : Cases norm_7e245bdd920b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府应当完善和拓展与甘肃省科技厅建立的厅市会商机制，发挥厅市会商对本市科学技术进步的促进作用。 -/
def norm_7e245bdd920b_38 : Norm := ⟨"市人民政府", "完善和拓展与甘肃省科技厅建立的厅市会商机制，发挥厅市会商对本市科学技术进步的促进作用", .require⟩
theorem cases_7e245bdd920b_38 : Cases norm_7e245bdd920b_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市科学技术行政主管部门应当组织建立健全科技项目专家评审制度和评审专家的遴选、回避、问责制度。 -/
def norm_7e245bdd920b_45 : Norm := ⟨"市科学技术行政主管部门", "组织建立健全科技项目专家评审制度和评审专家的遴选、回避、问责制度", .require⟩
theorem cases_7e245bdd920b_45 : Cases norm_7e245bdd920b_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市人民政府应当制定和完善保证本条例有效实施的相关配套制度。 -/
def norm_7e245bdd920b_54 : Norm := ⟨"市人民政府", "制定和完善保证本条例有效实施的相关配套制度", .require⟩
theorem cases_7e245bdd920b_54 : Cases norm_7e245bdd920b_54 .aligned .opposed := obligation _ _

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
-/
/- 原文节选　第十七条　市交通运输主管部门应当制定航道养护计划并组织实施，保持航道处于良好的技术状态，保障航道畅通。 -/
def norm_4f5ac9f18c67_17 : Norm := ⟨"市交通运输主管部门", "制定航道养护计划并组织实施，保持航道处于良好的技术状态，保障航道畅通", .require⟩
theorem cases_4f5ac9f18c67_17 : Cases norm_4f5ac9f18c67_17 .aligned .opposed := obligation _ _

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
-/
/- 原文节选　第八条　药品经营企业和使用单位应当按照国家规定，保障基本药物的配备和使用。 -/
def norm_42fd2c4c8f83_8 : Norm := ⟨"药品经营企业和使用单位", "按照国家规定，保障基本药物的配备和使用", .require⟩
theorem cases_42fd2c4c8f83_8 : Cases norm_42fd2c4c8f83_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立药品储备制度，保障发生灾情、疫情等突发事件时的药品供应。 -/
def norm_42fd2c4c8f83_9 : Norm := ⟨"市人民政府", "建立药品储备制度，保障发生灾情、疫情等突发事件时的药品供应", .require⟩
theorem cases_42fd2c4c8f83_9 : Cases norm_42fd2c4c8f83_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　医疗器械经营企业和使用单位必须从具有合法资格的医疗器械生产、经营企业购进医疗器械，并验明产品合格证明。 -/
def norm_42fd2c4c8f83_18 : Norm := ⟨"医疗器械经营企业和使用单位", "从具有合法资格的医疗器械生产、经营企业购进医疗器械，并验明产品合格证明", .require⟩
theorem cases_42fd2c4c8f83_18 : Cases norm_42fd2c4c8f83_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　医疗器械经营企业和使用单位不得经营、使用经检验不符合标准的医疗器械。 -/
def norm_42fd2c4c8f83_25 : Norm := ⟨"医疗器械经营企业和使用单位", "经营、使用经检验不符合标准的医疗器械", .forbid⟩
theorem cases_42fd2c4c8f83_25 : Cases norm_42fd2c4c8f83_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　医疗器械经营企业不得向个人销售高风险植入性医疗器械。 -/
def norm_42fd2c4c8f83_26 : Norm := ⟨"医疗器械经营企业", "向个人销售高风险植入性医疗器械", .forbid⟩
theorem cases_42fd2c4c8f83_26 : Cases norm_42fd2c4c8f83_26 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　市药监部门应当加强药品和医疗器械流通电子网络监控及其制度建设，推进药品和医疗器械流通管理网络信息化。 -/
def norm_42fd2c4c8f83_30 : Norm := ⟨"市药监部门", "加强药品和医疗器械流通电子网络监控及其制度建设，推进药品和医疗器械流通管理网络信息化", .require⟩
theorem cases_42fd2c4c8f83_30 : Cases norm_42fd2c4c8f83_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　药品和医疗器械经营企业和使用单位应当依法执行政府价格政策，按照规定明码标价。 -/
def norm_42fd2c4c8f83_31 : Norm := ⟨"药品和医疗器械经营企业和使用单位", "依法执行政府价格政策，按照规定明码标价", .require⟩
theorem cases_42fd2c4c8f83_31 : Cases norm_42fd2c4c8f83_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上药监部门应当在药品、医疗器械经营企业和使用单位的显著位置公开举报电话。 -/
def norm_42fd2c4c8f83_41 : Norm := ⟨"县级以上药监部门", "在药品、医疗器械经营企业和使用单位的显著位置公开举报电话", .require⟩
theorem cases_42fd2c4c8f83_41 : Cases norm_42fd2c4c8f83_41 .aligned .opposed := obligation _ _

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
-/
/- 原文节选　第四条　市人民政府应当加强对轨道交通管理的领导，建立轨道交通综合协调机制，统筹协调轨道交通规划、建设、融资、运营、安全及应急管理等重大事项。 -/
def norm_2472ad7ec116_4 : Norm := ⟨"市人民政府", "加强对轨道交通管理的领导，建立轨道交通综合协调机制，统筹协调轨道交通规划、建设、融资、运营、安全及应急管理等重大事项", .require⟩
theorem cases_2472ad7ec116_4 : Cases norm_2472ad7ec116_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　轨道交通建设和运营单位应当按照有关生态环保、绿色低碳标准，采取防噪声、防危险废物、防扬尘等措施，减少轨道交通运行对周边生态环境的影响。 -/
def norm_2472ad7ec116_23 : Norm := ⟨"轨道交通建设和运营单位", "按照有关生态环保、绿色低碳标准，采取防噪声、防危险废物、防扬尘等措施，减少轨道交通运行对周边生态环境的影响", .require⟩
theorem cases_2472ad7ec116_23 : Cases norm_2472ad7ec116_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地下管线的产权单位或管线管理使用单位应当加强对敷设在保护区内管线的巡查、维护和管理，保障管线安全，避免影响轨道交通安全。 -/
def norm_2472ad7ec116_28 : Norm := ⟨"地下管线的产权单位或管线管理使用单位", "加强对敷设在保护区内管线的巡查、维护和管理，保障管线安全，避免影响轨道交通安全", .require⟩
theorem cases_2472ad7ec116_28 : Cases norm_2472ad7ec116_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　轨道交通运营单位应当按照轨道交通服务规范的要求，安全、正点运送乘客，维护乘客合法权益。 -/
def norm_2472ad7ec116_30 : Norm := ⟨"轨道交通运营单位", "按照轨道交通服务规范的要求，安全、正点运送乘客，维护乘客合法权益", .require⟩
theorem cases_2472ad7ec116_30 : Cases norm_2472ad7ec116_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　轨道交通运营单位应当按照国家危险废物处置的规定，对产生的废机油、废铅酸蓄电池、废电缆等危险物依法进行处置。 -/
def norm_2472ad7ec116_42 : Norm := ⟨"轨道交通运营单位", "按照国家危险废物处置的规定，对产生的废机油、废铅酸蓄电池、废电缆等危险物依法进行处置", .require⟩
theorem cases_2472ad7ec116_42 : Cases norm_2472ad7ec116_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　轨道交通运营单位的工作人员应当具备与其岗位相适应的专业知识和技能。 -/
def norm_2472ad7ec116_47 : Norm := ⟨"轨道交通运营单位的工作人员", "具备与其岗位相适应的专业知识和技能", .require⟩
theorem cases_2472ad7ec116_47 : Cases norm_2472ad7ec116_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　轨道交通建设和运营单位应当建立应急救援队伍，配套建设应急救援场所及相应的设施，配备必要的应急救援器材、设备和物资，建立健全应急值守和报告制度，定期组织水灾、火灾、毒气、地震、停电、通讯故障、人为破坏、逃生救援等应急处置培训和应急演练，建立与地面交通应急处置联动机制。 -/
def norm_2472ad7ec116_51 : Norm := ⟨"轨道交通建设和运营单位", "建立应急救援队伍，配套建设应急救援场所及相应的设施，配备必要的应急救援器材、设备和物资，建立健全应急值守和报告制度，定期组织水灾、火灾、毒气、地震、停电、通讯故障、人为破坏、逃生救援等应急处置培训和应急演练，建立与地面交通应急处置联动机制", .require⟩
theorem cases_2472ad7ec116_51 : Cases norm_2472ad7ec116_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市交通运输主管部门应当建立信息发布制度，及时将轨道交通运营突发事件信息、救援信息和换乘信息向社会公告。 -/
def norm_2472ad7ec116_52 : Norm := ⟨"市交通运输主管部门", "建立信息发布制度，及时将轨道交通运营突发事件信息、救援信息和换乘信息向社会公告", .require⟩
theorem cases_2472ad7ec116_52 : Cases norm_2472ad7ec116_52 .aligned .opposed := obligation _ _

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
-/
/- 原文节选　第二十五条　共享自行车运营单位应当及时对停放的共享自行车进行日常调度，保持良好安全的车容车况。 -/
def norm_8e6dd975685d_25 : Norm := ⟨"共享自行车运营单位", "及时对停放的共享自行车进行日常调度，保持良好安全的车容车况", .require⟩
theorem cases_8e6dd975685d_25 : Cases norm_8e6dd975685d_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　建设工程设计单位应当严格按照道路交通安全的国家标准和规范进行设计，坚持以人为本、预防为主的设计原则，保证道路通行安全需要，有效避免交通事故发生。 -/
def norm_8e6dd975685d_31 : Norm := ⟨"建设工程设计单位", "严格按照道路交通安全的国家标准和规范进行设计，坚持以人为本、预防为主的设计原则，保证道路通行安全需要，有效避免交通事故发生", .require⟩
theorem cases_8e6dd975685d_31 : Cases norm_8e6dd975685d_31 .aligned .opposed := obligation _ _

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
-/
/- 原文节选　第八条　市人民政府应当与黄河干流沿线的白银市、甘南藏族自治州、临夏回族自治州（以下简称“三市（州）”）人民政府建立区域协同机制，共同推进黄河文化保护传承弘扬工作。 -/
def norm_e5b7f3e671d2_8 : Norm := ⟨"市人民政府", "与黄河干流沿线的白银市、甘南藏族自治州、临夏回族自治州（以下简称“三市（州）”）人民政府建立区域协同机制，共同推进黄河文化保护传承弘扬工作", .require⟩
theorem cases_e5b7f3e671d2_8 : Cases norm_e5b7f3e671d2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当根据保护需要设置黄河文化保护标识、标志牌。 -/
def norm_e5b7f3e671d2_12 : Norm := ⟨"市人民政府", "根据保护需要设置黄河文化保护标识、标志牌", .require⟩
theorem cases_e5b7f3e671d2_12 : Cases norm_e5b7f3e671d2_12 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府有关部门应当加强与三市（州）人民政府有关部门的执法协作，建立跨区域执法协调机制，健全信息共享、线索互移、联合调查等协作方式，实现跨区域联合执法。 -/
def norm_e5b7f3e671d2_41 : Norm := ⟨"市人民政府有关部门", "加强与三市（州）人民政府有关部门的执法协作，建立跨区域执法协调机制，健全信息共享、线索互移、联合调查等协作方式，实现跨区域联合执法", .require⟩
theorem cases_e5b7f3e671d2_41 : Cases norm_e5b7f3e671d2_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民代表大会常务委员会应当加强与三市（州）人民代表大会常务委员会的区域合作，充分发挥协商合作机制作用，联动开展立法、执法检查、视察、专题调研等活动，加强对黄河文化保护传承弘扬情况以及相关法律法规实施情况的监督。 -/
def norm_e5b7f3e671d2_42 : Norm := ⟨"市人民代表大会常务委员会", "加强与三市（州）人民代表大会常务委员会的区域合作，充分发挥协商合作机制作用，联动开展立法、执法检查、视察、专题调研等活动，加强对黄河文化保护传承弘扬情况以及相关法律法规实施情况的监督", .require⟩
theorem cases_e5b7f3e671d2_42 : Cases norm_e5b7f3e671d2_42 .aligned .opposed := obligation _ _

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
-/
/- 原文节选　第五条　市人民政府应当加强对大景区保护管理工作的组织领导，建立健全统筹协调机制，指导、协调大景区生态保护和高质量发展工作。 -/
def norm_02bf2fd9aeaf_5 : Norm := ⟨"市人民政府", "加强对大景区保护管理工作的组织领导，建立健全统筹协调机制，指导、协调大景区生态保护和高质量发展工作", .require⟩
theorem cases_02bf2fd9aeaf_5 : Cases norm_02bf2fd9aeaf_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　有关单位应当做好大景区内所属建（构）筑物、设施设备的定期检查、维修维护、环境卫生等工作。 -/
def norm_02bf2fd9aeaf_15 : Norm := ⟨"有关单位", "做好大景区内所属建（构）筑物、设施设备的定期检查、维修维护、环境卫生等工作", .require⟩
theorem cases_02bf2fd9aeaf_15 : Cases norm_02bf2fd9aeaf_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　大景区管理机构应当依法落实经自然资源、生态环境、住房和城乡建设、水务等主管部门审批的大景区建设项目，配合做好有关审批服务工作。 -/
def norm_02bf2fd9aeaf_16 : Norm := ⟨"大景区管理机构", "依法落实经自然资源、生态环境、住房和城乡建设、水务等主管部门审批的大景区建设项目，配合做好有关审批服务工作", .require⟩
theorem cases_02bf2fd9aeaf_16 : Cases norm_02bf2fd9aeaf_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　大景区管理机构应当加强对大景区内自然生态和人文景观的历史沿革、发展变化、资源状况、范围界限、开发建设、旅游接待、经营管理等方面的调查统计，形成完整档案资料并依法保护。 -/
def norm_02bf2fd9aeaf_20 : Norm := ⟨"大景区管理机构", "加强对大景区内自然生态和人文景观的历史沿革、发展变化、资源状况、范围界限、开发建设、旅游接待、经营管理等方面的调查统计，形成完整档案资料并依法保护", .require⟩
theorem cases_02bf2fd9aeaf_20 : Cases norm_02bf2fd9aeaf_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　大景区管理机构应当加强大景区内的绿化养护管理，对大景区内的植物群落、绿地树木、花坛花池及时养护修整。 -/
def norm_02bf2fd9aeaf_25 : Norm := ⟨"大景区管理机构", "加强大景区内的绿化养护管理，对大景区内的植物群落、绿地树木、花坛花池及时养护修整", .require⟩
theorem cases_02bf2fd9aeaf_25 : Cases norm_02bf2fd9aeaf_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　大景区管理机构应当做好林业有害生物防治工作，防止林业有害生物传播和蔓延。 -/
def norm_02bf2fd9aeaf_26 : Norm := ⟨"大景区管理机构", "做好林业有害生物防治工作，防止林业有害生物传播和蔓延", .require⟩
theorem cases_02bf2fd9aeaf_26 : Cases norm_02bf2fd9aeaf_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　大景区管理机构应当协同水务、林草、消防、自然资源、公安、气象、应急等有关部门，建立健全联动机制，做好防汛、防火、防雷、防震等自然灾害防治工作。 -/
def norm_02bf2fd9aeaf_27 : Norm := ⟨"大景区管理机构", "协同水务、林草、消防、自然资源、公安、气象、应急等有关部门，建立健全联动机制，做好防汛、防火、防雷、防震等自然灾害防治工作", .require⟩
theorem cases_02bf2fd9aeaf_27 : Cases norm_02bf2fd9aeaf_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　大景区管理机构应当加强大景区内的环境卫生设施建设和环境卫生监督管理。 -/
def norm_02bf2fd9aeaf_28 : Norm := ⟨"大景区管理机构", "加强大景区内的环境卫生设施建设和环境卫生监督管理", .require⟩
theorem cases_02bf2fd9aeaf_28 : Cases norm_02bf2fd9aeaf_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　大景区管理机构应当会同自然资源、公安机关交通管理部门规划大景区机动车和其他交通工具行驶路线及停放地点，合理布设停车场或者停车位，施划停车泊位线，设置明显的停车标志和行驶导向标志。 -/
def norm_02bf2fd9aeaf_29 : Norm := ⟨"大景区管理机构", "会同自然资源、公安机关交通管理部门规划大景区机动车和其他交通工具行驶路线及停放地点，合理布设停车场或者停车位，施划停车泊位线，设置明显的停车标志和行驶导向标志", .require⟩
theorem cases_02bf2fd9aeaf_29 : Cases norm_02bf2fd9aeaf_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　大景区管理机构应当建立动态监督管理机制，对景区内的景观、设施进行定期检查和维护，及时发现并制止各种破坏景观、设施和生态环境的行为。 -/
def norm_02bf2fd9aeaf_32 : Norm := ⟨"大景区管理机构", "建立动态监督管理机制，对景区内的景观、设施进行定期检查和维护，及时发现并制止各种破坏景观、设施和生态环境的行为", .require⟩
theorem cases_02bf2fd9aeaf_32 : Cases norm_02bf2fd9aeaf_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市文化和旅游主管部门应当统筹协调大景区文化旅游发展工作，指导大景区文化旅游规划编制、项目建设、行业服务标准规范、景区质量等级创建提升和品牌形象宣传推广工作。 -/
def norm_02bf2fd9aeaf_35 : Norm := ⟨"市文化和旅游主管部门", "统筹协调大景区文化旅游发展工作，指导大景区文化旅游规划编制、项目建设、行业服务标准规范、景区质量等级创建提升和品牌形象宣传推广工作", .require⟩
theorem cases_02bf2fd9aeaf_35 : Cases norm_02bf2fd9aeaf_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　大景区管理机构应当根据旅游安排、生态环境、文物保护、服务质量和安全保障的需要，确定旅游接待承载能力，实行游客容量控制。 -/
def norm_02bf2fd9aeaf_36 : Norm := ⟨"大景区管理机构", "根据旅游安排、生态环境、文物保护、服务质量和安全保障的需要，确定旅游接待承载能力，实行游客容量控制", .require⟩
theorem cases_02bf2fd9aeaf_36 : Cases norm_02bf2fd9aeaf_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　大景区管理机构应当根据大景区的建设规划和景观需要，对大景区内的经营商户总量和经营服务网点、经营商品、服务项目进行统一规划和管理。 -/
def norm_02bf2fd9aeaf_40 : Norm := ⟨"大景区管理机构", "根据大景区的建设规划和景观需要，对大景区内的经营商户总量和经营服务网点、经营商品、服务项目进行统一规划和管理", .require⟩
theorem cases_02bf2fd9aeaf_40 : Cases norm_02bf2fd9aeaf_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　大景区管理机构应当建立和完善旅游服务体系，及时公布景区服务咨询电话、旅游线路和游览注意事项等信息，发布景区承载量预警、灾害风险提示和活动举办情况等内容，为市民和游客提供信息咨询服务、保障服务、游览便捷服务和便民惠民服务。 -/
def norm_02bf2fd9aeaf_42 : Norm := ⟨"大景区管理机构", "建立和完善旅游服务体系，及时公布景区服务咨询电话、旅游线路和游览注意事项等信息，发布景区承载量预警、灾害风险提示和活动举办情况等内容，为市民和游客提供信息咨询服务、保障服务、游览便捷服务和便民惠民服务", .require⟩
theorem cases_02bf2fd9aeaf_42 : Cases norm_02bf2fd9aeaf_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　大景区管理机构应当加强大型展览、节假日游园活动的安全管理，落实应急措施，保障游客生命财产安全。 -/
def norm_02bf2fd9aeaf_44 : Norm := ⟨"大景区管理机构", "加强大型展览、节假日游园活动的安全管理，落实应急措施，保障游客生命财产安全", .require⟩
theorem cases_02bf2fd9aeaf_44 : Cases norm_02bf2fd9aeaf_44 .aligned .opposed := obligation _ _

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
-/
/- 原文节选　第六条　市人民政府应当将兰州牛肉拉面产业促进工作纳入国民经济和社会发展规划，做好兰州牛肉拉面产业促进顶层设计，明确兰州牛肉拉面全产业链发展的总体思路、基本原则、发展目标、重点任务、保障措施等主要事项。 -/
def norm_738d7c8bed5c_6 : Norm := ⟨"市人民政府", "将兰州牛肉拉面产业促进工作纳入国民经济和社会发展规划，做好兰州牛肉拉面产业促进顶层设计，明确兰州牛肉拉面全产业链发展的总体思路、基本原则、发展目标、重点任务、保障措施等主要事项", .require⟩
theorem cases_738d7c8bed5c_6 : Cases norm_738d7c8bed5c_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当推动兰州牛肉拉面产业标准化建设，以国家强制性标准为基础，结合地域特点和优势，突出兰州牛肉拉面地方特色风味，依法建立健全以地方标准、团体标准、企业标准等为支撑的兰州牛肉拉面全产业链标准体系。 -/
def norm_738d7c8bed5c_7 : Norm := ⟨"市人民政府", "推动兰州牛肉拉面产业标准化建设，以国家强制性标准为基础，结合地域特点和优势，突出兰州牛肉拉面地方特色风味，依法建立健全以地方标准、团体标准、企业标准等为支撑的兰州牛肉拉面全产业链标准体系", .require⟩
theorem cases_738d7c8bed5c_7 : Cases norm_738d7c8bed5c_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　兰州牛肉拉面相关行业协会应当加强行业自律，推动行业诚信建设，引导生产经营者依法公平竞争、合规经营。 -/
def norm_738d7c8bed5c_8 : Norm := ⟨"兰州牛肉拉面相关行业协会", "加强行业自律，推动行业诚信建设，引导生产经营者依法公平竞争、合规经营", .require⟩
theorem cases_738d7c8bed5c_8 : Cases norm_738d7c8bed5c_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　兰州牛肉拉面生产经营者应当建立健全食品安全追溯体系，依法如实记录并保存进货查验、出厂检验、食品销售等信息，实现从原材料种植养殖到采购、加工、贮存、销售等环节的食品安全信息可追溯。 -/
def norm_738d7c8bed5c_22 : Norm := ⟨"兰州牛肉拉面生产经营者", "建立健全食品安全追溯体系，依法如实记录并保存进货查验、出厂检验、食品销售等信息，实现从原材料种植养殖到采购、加工、贮存、销售等环节的食品安全信息可追溯", .require⟩
theorem cases_738d7c8bed5c_22 : Cases norm_738d7c8bed5c_22 .aligned .opposed := obligation _ _

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
-/
/- 原文节选　第八条　市林业行政主管部门应当协调保护区周边县、乡（镇）人民政府成立联防联保组织，负责制定保护公约，开展宣传教育，划定责任区，落实保护责任等有关事宜。 -/
def norm_0f0b676b9184_8 : Norm := ⟨"市林业行政主管部门", "协调保护区周边县、乡（镇）人民政府成立联防联保组织，负责制定保护公约，开展宣传教育，划定责任区，落实保护责任等有关事宜", .require⟩
theorem cases_0f0b676b9184_8 : Cases norm_0f0b676b9184_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　保护区管理机构应当建立健全野生动植物的保护和救护机制。 -/
def norm_0f0b676b9184_16 : Norm := ⟨"保护区管理机构", "建立健全野生动植物的保护和救护机制", .require⟩
theorem cases_0f0b676b9184_16 : Cases norm_0f0b676b9184_16 .aligned .opposed := obligation _ _

end LocalLaw.Duty
