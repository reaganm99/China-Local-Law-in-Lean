import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
-/
/- 原文节选　第八条　常务委员会法制工作机构应当根据各方面提出的立法项目，在常务委员会每届任期的最后一年拟订下一届五年立法规划建议草案，由新一届的常务委员会审议决定。 -/
def norm_c3732a083d8c_8 : Norm := ⟨"常务委员会法制工作机构", "根据各方面提出的立法项目，在常务委员会每届任期的最后一年拟订下一届五年立法规划建议草案，由新一届的常务委员会审议决定", .require⟩
theorem cases_c3732a083d8c_8 : Cases norm_c3732a083d8c_8 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_c3732a083d8c_47 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_c3732a083d8c_47 : Cases norm_c3732a083d8c_47 .aligned .opposed := obligation _ _

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
-/
/- 原文节选　第八条　物业服务行业协会应当加强行业自律，规范行业经营行为，推动物业服务标准化、规范化、法治化建设进程，维护公平竞争的住宅物业服务市场秩序，促进物业服务行业健康发展。 -/
def norm_a0ee6a018fa7_8 : Norm := ⟨"物业服务行业协会", "加强行业自律，规范行业经营行为，推动物业服务标准化、规范化、法治化建设进程，维护公平竞争的住宅物业服务市场秩序，促进物业服务行业健康发展", .require⟩
theorem cases_a0ee6a018fa7_8 : Cases norm_a0ee6a018fa7_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设单位应当按照规定在物业管理区域内配置必要的物业管理用房。 -/
def norm_a0ee6a018fa7_25 : Norm := ⟨"建设单位", "按照规定在物业管理区域内配置必要的物业管理用房", .require⟩
theorem cases_a0ee6a018fa7_25 : Cases norm_a0ee6a018fa7_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　业主应当按照约定向物业服务人支付物业费。 -/
def norm_a0ee6a018fa7_27 : Norm := ⟨"业主", "按照约定向物业服务人支付物业费", .require⟩
theorem cases_a0ee6a018fa7_27 : Cases norm_a0ee6a018fa7_27 .aligned .opposed := obligation _ _

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
-/
/- 原文节选　第二十六条　木材经营加工企业应当建立原料和产品出入库台账。 -/
def norm_e13c6e9a5fe4_26 : Norm := ⟨"木材经营加工企业", "建立原料和产品出入库台账", .require⟩
theorem cases_e13c6e9a5fe4_26 : Cases norm_e13c6e9a5fe4_26 .aligned .opposed := obligation _ _

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
-/
/- 原文节选　第二十八条　住房和城乡建设主管部门应当会同有关部门制定建筑垃圾处置安全事故灾难应急预案，建立应急处理工作机制，保证紧急或者特殊情况下建筑垃圾的安全运输和处理。 -/
def norm_331d1c6e4aec_28 : Norm := ⟨"住房和城乡建设主管部门", "会同有关部门制定建筑垃圾处置安全事故灾难应急预案，建立应急处理工作机制，保证紧急或者特殊情况下建筑垃圾的安全运输和处理", .require⟩
theorem cases_331d1c6e4aec_28 : Cases norm_331d1c6e4aec_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　建筑垃圾再生利用企业应当采取措施，防止存放的建筑垃圾污染周边环境。 -/
def norm_331d1c6e4aec_32 : Norm := ⟨"建筑垃圾再生利用企业", "采取措施，防止存放的建筑垃圾污染周边环境", .require⟩
theorem cases_331d1c6e4aec_32 : Cases norm_331d1c6e4aec_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何企业和个人不得采用列入国家淘汰名录的技术、工艺和设备生产建筑垃圾综合利用产品。 -/
def norm_331d1c6e4aec_34 : Norm := ⟨"任何企业和个人", "采用列入国家淘汰名录的技术、工艺和设备生产建筑垃圾综合利用产品", .forbid⟩
theorem cases_331d1c6e4aec_34 : Cases norm_331d1c6e4aec_34 .opposed .aligned := prohibition _ _

/- 原文节选　第三十九条　住房和城乡建设主管部门应当将建设单位、施工单位排放建筑垃圾情况和运输企业或者个人建筑垃圾运输的情况纳入诚信综合评价体系进行管理。 -/
def norm_331d1c6e4aec_39 : Norm := ⟨"住房和城乡建设主管部门", "将建设单位、施工单位排放建筑垃圾情况和运输企业或者个人建筑垃圾运输的情况纳入诚信综合评价体系进行管理", .require⟩
theorem cases_331d1c6e4aec_39 : Cases norm_331d1c6e4aec_39 .aligned .opposed := obligation _ _

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
-/
/- 原文节选　第十一条　城市绿化行政主管部门应当会同规划行政主管部门，依据国土空间总体规划编制城市绿化规划，划定城市绿线和生态控制线，报本级人民政府批准后实施，并向社会公布，接受社会监督。 -/
def norm_bd3a2edd12a5_11 : Norm := ⟨"城市绿化行政主管部门", "会同规划行政主管部门，依据国土空间总体规划编制城市绿化规划，划定城市绿线和生态控制线，报本级人民政府批准后实施，并向社会公布，接受社会监督", .require⟩
theorem cases_bd3a2edd12a5_11 : Cases norm_bd3a2edd12a5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　建设单位应当按照建设工程规划许可证的规定和批准的附属城市绿地建设设计方案进行施工。 -/
def norm_bd3a2edd12a5_18 : Norm := ⟨"建设单位", "按照建设工程规划许可证的规定和批准的附属城市绿地建设设计方案进行施工", .require⟩
theorem cases_bd3a2edd12a5_18 : Cases norm_bd3a2edd12a5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自砍伐树木。 -/
def norm_bd3a2edd12a5_26 : Norm := ⟨"任何单位和个人", "擅自砍伐树木", .forbid⟩
theorem cases_bd3a2edd12a5_26 : Cases norm_bd3a2edd12a5_26 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　城市绿化行政主管部门和林草行政主管部门应当加强绿化植物的防疫和有害生物防治，编制有害生物灾害事件应急预案，健全有害生物预警预防控制体系。 -/
def norm_bd3a2edd12a5_33 : Norm := ⟨"城市绿化行政主管部门和林草行政主管部门", "加强绿化植物的防疫和有害生物防治，编制有害生物灾害事件应急预案，健全有害生物预警预防控制体系", .require⟩
theorem cases_bd3a2edd12a5_33 : Cases norm_bd3a2edd12a5_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市绿化行政主管部门应当建立、健全城市绿化信息公开制度，依法及时向社会公布城市绿化规划、建设、养护、管理的信息。 -/
def norm_bd3a2edd12a5_34 : Norm := ⟨"城市绿化行政主管部门", "建立、健全城市绿化信息公开制度，依法及时向社会公布城市绿化规划、建设、养护、管理的信息", .require⟩
theorem cases_bd3a2edd12a5_34 : Cases norm_bd3a2edd12a5_34 .aligned .opposed := obligation _ _

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
-/
/- 原文节选　第六条　各级人民政府和有关主管部门应当加强扬尘污染防治法律、法规的宣传教育。 -/
def norm_7b82deb6ddfb_6 : Norm := ⟨"各级人民政府和有关主管部门", "加强扬尘污染防治法律、法规的宣传教育", .require⟩
theorem cases_7b82deb6ddfb_6 : Cases norm_7b82deb6ddfb_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　生态环境主管部门应当会同有关部门按照有关规定，确定本市重点扬尘污染源，加强对重点扬尘污染源的监测、监控、检查，定期公布扬尘污染状况的环境信息。 -/
def norm_7b82deb6ddfb_9 : Norm := ⟨"生态环境主管部门", "会同有关部门按照有关规定，确定本市重点扬尘污染源，加强对重点扬尘污染源的监测、监控、检查，定期公布扬尘污染状况的环境信息", .require⟩
theorem cases_7b82deb6ddfb_9 : Cases norm_7b82deb6ddfb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设单位应当将扬尘污染防治费用列入工程造价，在招标文件和施工承包合同中明确施工单位扬尘污染防治责任，督促施工单位落实扬尘污染防治措施。 -/
def norm_7b82deb6ddfb_10 : Norm := ⟨"建设单位", "将扬尘污染防治费用列入工程造价，在招标文件和施工承包合同中明确施工单位扬尘污染防治责任，督促施工单位落实扬尘污染防治措施", .require⟩
theorem cases_7b82deb6ddfb_10 : Cases norm_7b82deb6ddfb_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　负有扬尘污染防治监督管理职责的部门应当建立投诉举报制度，公布投诉举报渠道，方便公众投诉举报。 -/
def norm_7b82deb6ddfb_27 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立投诉举报制度，公布投诉举报渠道，方便公众投诉举报", .require⟩
theorem cases_7b82deb6ddfb_27 : Cases norm_7b82deb6ddfb_27 .aligned .opposed := obligation _ _

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
-/
/- 原文节选　第十六条　公民应当自觉维护校园环境和爱护教育教学设施，不以任何方式侮辱、谩骂、威胁、殴打教师和其他教育工作者，不以任何方式在校园内外聚众滋事，扰乱教育教学秩序。 -/
def norm_59343dd7948c_16 : Norm := ⟨"公民", "自觉维护校园环境和爱护教育教学设施，不以任何方式侮辱、谩骂、威胁、殴打教师和其他教育工作者，不以任何方式在校园内外聚众滋事，扰乱教育教学秩序", .require⟩
theorem cases_59343dd7948c_16 : Cases norm_59343dd7948c_16 .aligned .opposed := obligation _ _

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
-/
/- 原文节选　第十九条　公安机关交通管理部门应当采取增设登记办理点、简化办理程序、逐步推行带牌销售等方式，为电动车所有人办理电动车登记提供便利。 -/
def norm_dd769864939c_19 : Norm := ⟨"公安机关交通管理部门", "采取增设登记办理点、简化办理程序、逐步推行带牌销售等方式，为电动车所有人办理电动车登记提供便利", .require⟩
theorem cases_dd769864939c_19 : Cases norm_dd769864939c_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市住房和城乡建设部门应当会同相关部门指导本市住宅小区电动车集中停放场所及充电设施配套建设。 -/
def norm_dd769864939c_39 : Norm := ⟨"市住房和城乡建设部门", "会同相关部门指导本市住宅小区电动车集中停放场所及充电设施配套建设", .require⟩
theorem cases_dd769864939c_39 : Cases norm_dd769864939c_39 .aligned .opposed := obligation _ _

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
-/
/- 原文节选　第十三条　锁阳城遗址文物保护管理机构应当建立监督举报机制，及时受理公众对破坏锁阳城遗址和周边环境行为的举报。 -/
def norm_a9636c9b0856_13 : Norm := ⟨"锁阳城遗址文物保护管理机构", "建立监督举报机制，及时受理公众对破坏锁阳城遗址和周边环境行为的举报", .require⟩
theorem cases_a9636c9b0856_13 : Cases norm_a9636c9b0856_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　瓜州县人民政府应当组织文物、自然资源、水务、气象、地震等相关部门，加强对锁阳城遗址本体的预警监测和周围的地质监测、地质灾害评估，定期对防洪设施进行检查和维护，制定灾害应急预案，定期组织演练，防治自然灾害，确保遗址安全。 -/
def norm_a9636c9b0856_15 : Norm := ⟨"瓜州县人民政府", "组织文物、自然资源、水务、气象、地震等相关部门，加强对锁阳城遗址本体的预警监测和周围的地质监测、地质灾害评估，定期对防洪设施进行检查和维护，制定灾害应急预案，定期组织演练，防治自然灾害，确保遗址安全", .require⟩
theorem cases_a9636c9b0856_15 : Cases norm_a9636c9b0856_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　锁阳城遗址文物保护管理机构应当在锁阳城遗址保护范围配备安防、消防、急救等设施和设备，按照安全保护的应急预案，定期进行演练，确保游客、文物和遗址环境的安全。 -/
def norm_a9636c9b0856_16 : Norm := ⟨"锁阳城遗址文物保护管理机构", "在锁阳城遗址保护范围配备安防、消防、急救等设施和设备，按照安全保护的应急预案，定期进行演练，确保游客、文物和遗址环境的安全", .require⟩
theorem cases_a9636c9b0856_16 : Cases norm_a9636c9b0856_16 .aligned .opposed := obligation _ _

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
-/
/- 原文节选　第二十五条　各级人民政府应当落实河长制、湖长制、库长制，建立健全河流、湖泊、水库污染预防管控机制。 -/
def norm_0d34ae0a35ec_25 : Norm := ⟨"各级人民政府", "落实河长制、湖长制、库长制，建立健全河流、湖泊、水库污染预防管控机制", .require⟩
theorem cases_0d34ae0a35ec_25 : Cases norm_0d34ae0a35ec_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当加强农村饮用水水源周边环境综合整治，完善生活污水、垃圾和病死畜禽的集中收集处理设施，防止污染水源。 -/
def norm_0d34ae0a35ec_26 : Norm := ⟨"各级人民政府", "加强农村饮用水水源周边环境综合整治，完善生活污水、垃圾和病死畜禽的集中收集处理设施，防止污染水源", .require⟩
theorem cases_0d34ae0a35ec_26 : Cases norm_0d34ae0a35ec_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty
