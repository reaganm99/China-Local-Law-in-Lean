import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《舟山市陆源污水间接排放海洋管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340
-/
/- 原文节选　第六条　排污单位应当采取防外溢、防渗漏等有效措施，收集和处理产生的全部污水，防止污染环境。 -/
def norm_46095584ded9_6 : Norm := ⟨"排污单位", "采取防外溢、防渗漏等有效措施，收集和处理产生的全部污水，防止污染环境", .require⟩
theorem cases_46095584ded9_6 : Cases norm_46095584ded9_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　工业废水集中处理设施运营单位应当根据自身处理工艺能力，明确向其排放的工业废水的水质水量等要求。 -/
def norm_46095584ded9_9 : Norm := ⟨"工业废水集中处理设施运营单位", "根据自身处理工艺能力，明确向其排放的工业废水的水质水量等要求", .require⟩
theorem cases_46095584ded9_9 : Cases norm_46095584ded9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　生态环境部门应当加强对工业废水集中处理设施运营单位与向工业废水集中处理设施排放工业废水的排污单位签订污水处理合同的指导服务。 -/
def norm_46095584ded9_10 : Norm := ⟨"生态环境部门", "加强对工业废水集中处理设施运营单位与向工业废水集中处理设施排放工业废水的排污单位签订污水处理合同的指导服务", .require⟩
theorem cases_46095584ded9_10 : Cases norm_46095584ded9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　污水集中处理设施运营单位应当接收并处理排污单位符合排水许可证规定或者污水处理合同约定排放的陆源污水。 -/
def norm_46095584ded9_11 : Norm := ⟨"污水集中处理设施运营单位", "接收并处理排污单位符合排水许可证规定或者污水处理合同约定排放的陆源污水", .require⟩
theorem cases_46095584ded9_11 : Cases norm_46095584ded9_11 .aligned .opposed := obligation _ _

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
-/
/- 原文节选　第十六条　农业农村行政主管部门应当合理设置狂犬病免疫点并及时汇总、整理犬只免疫信息，建立犬只免疫数据库。 -/
def norm_771c48d5516c_16 : Norm := ⟨"农业农村行政主管部门", "合理设置狂犬病免疫点并及时汇总、整理犬只免疫信息，建立犬只免疫数据库", .require⟩
theorem cases_771c48d5516c_16 : Cases norm_771c48d5516c_16 .aligned .opposed := obligation _ _

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
-/
/- 原文节选　第五条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。 -/
def norm_f406f8e72cc4_5 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_f406f8e72cc4_5 : Cases norm_f406f8e72cc4_5 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　市人民代表大会常务委员会应当根据需要及时组织开展地方性法规清理工作。 -/
def norm_f406f8e72cc4_59 : Norm := ⟨"市人民代表大会常务委员会", "根据需要及时组织开展地方性法规清理工作", .require⟩
theorem cases_f406f8e72cc4_59 : Cases norm_f406f8e72cc4_59 .aligned .opposed := obligation _ _

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
-/
/- 原文节选　第八条　保护区管理机构应当建立公众参与机制，为公民、法人以及其他组织参与和监督保护区管理活动提供便利。 -/
def norm_8ea69aa23dd1_8 : Norm := ⟨"保护区管理机构", "建立公众参与机制，为公民、法人以及其他组织参与和监督保护区管理活动提供便利", .require⟩
theorem cases_8ea69aa23dd1_8 : Cases norm_8ea69aa23dd1_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　保护区管理机构应当组织保护区内有关单位共同制定保护区及其周围区域海洋污染、生态破坏及自然灾害应急预案，并报保护区所在地县（区）人民政府备案。 -/
def norm_8ea69aa23dd1_20 : Norm := ⟨"保护区管理机构", "组织保护区内有关单位共同制定保护区及其周围区域海洋污染、生态破坏及自然灾害应急预案，并报保护区所在地县（区）人民政府备案", .require⟩
theorem cases_8ea69aa23dd1_20 : Cases norm_8ea69aa23dd1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当确定保护区内机动车控制总量，规定准许进入保护区机动车的类型、环境保护要求等条件。 -/
def norm_8ea69aa23dd1_21 : Norm := ⟨"市人民政府", "确定保护区内机动车控制总量，规定准许进入保护区机动车的类型、环境保护要求等条件", .require⟩
theorem cases_8ea69aa23dd1_21 : Cases norm_8ea69aa23dd1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　保护区管理机构应当定期对保护区内海洋资源与生态环境状况进行调查监测，并根据监测结果对生态保护、资源恢复、生态环境整治和资源开发利用等活动的效果组织评估，适时提出调整保护区内保护与开发计划的方案。 -/
def norm_8ea69aa23dd1_22 : Norm := ⟨"保护区管理机构", "定期对保护区内海洋资源与生态环境状况进行调查监测，并根据监测结果对生态保护、资源恢复、生态环境整治和资源开发利用等活动的效果组织评估，适时提出调整保护区内保护与开发计划的方案", .require⟩
theorem cases_8ea69aa23dd1_22 : Cases norm_8ea69aa23dd1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　保护区所在地县（区）旅游主管部门应当会同保护区管理机构编制保护区旅游规划，确定旅游开发强度和游客最大承载量。 -/
def norm_8ea69aa23dd1_26 : Norm := ⟨"保护区所在地县（区）旅游主管部门", "会同保护区管理机构编制保护区旅游规划，确定旅游开发强度和游客最大承载量", .require⟩
theorem cases_8ea69aa23dd1_26 : Cases norm_8ea69aa23dd1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　保护区所在地县（区）渔业行政主管部门应当会同保护区管理机构提出保护区内允许捕捞利用的海洋生物资源种类、可捕标准、准用渔具和捕捞方法，经依法批准后公布执行。 -/
def norm_8ea69aa23dd1_28 : Norm := ⟨"保护区所在地县（区）渔业行政主管部门", "会同保护区管理机构提出保护区内允许捕捞利用的海洋生物资源种类、可捕标准、准用渔具和捕捞方法，经依法批准后公布执行", .require⟩
theorem cases_8ea69aa23dd1_28 : Cases norm_8ea69aa23dd1_28 .aligned .opposed := obligation _ _

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
-/
/- 原文节选　第四条　各级人民政府应当将城市绿化事业发展纳入国民经济和社会发展计划，加强城市绿化的科学研究，推广先进技术，提高城市绿化的科技水平和艺术水平，保障城市绿化所需资金。 -/
def norm_c4dc3e24eb88_4 : Norm := ⟨"各级人民政府", "将城市绿化事业发展纳入国民经济和社会发展计划，加强城市绿化的科学研究，推广先进技术，提高城市绿化的科技水平和艺术水平，保障城市绿化所需资金", .require⟩
theorem cases_c4dc3e24eb88_4 : Cases norm_c4dc3e24eb88_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当组织推动全民义务植树活动和群众性城市绿化工作，增强群众绿化意识。 -/
def norm_c4dc3e24eb88_5 : Norm := ⟨"各级人民政府", "组织推动全民义务植树活动和群众性城市绿化工作，增强群众绿化意识", .require⟩
theorem cases_c4dc3e24eb88_5 : Cases norm_c4dc3e24eb88_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市城市绿化行政主管部门应当会同市自然资源主管部门编制城市绿地系统专项规划，经国土空间规划一致性审查后，报市人民政府批准，其主要内容纳入国土空间详细规划。 -/
def norm_c4dc3e24eb88_6 : Norm := ⟨"市城市绿化行政主管部门", "会同市自然资源主管部门编制城市绿地系统专项规划，经国土空间规划一致性审查后，报市人民政府批准，其主要内容纳入国土空间详细规划", .require⟩
theorem cases_c4dc3e24eb88_6 : Cases norm_c4dc3e24eb88_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　住房城乡建设行政主管部门应当会同自然资源、城市绿化、交通运输、文广旅体等行政主管部门编制本地区绿道建设规划，制定年度建设目标和实施计划，组织开展绿道网建设。 -/
def norm_c4dc3e24eb88_13 : Norm := ⟨"住房城乡建设行政主管部门", "会同自然资源、城市绿化、交通运输、文广旅体等行政主管部门编制本地区绿道建设规划，制定年度建设目标和实施计划，组织开展绿道网建设", .require⟩
theorem cases_c4dc3e24eb88_13 : Cases norm_c4dc3e24eb88_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自改变或占用国土空间规划确定的城市绿化用地。 -/
def norm_c4dc3e24eb88_26 : Norm := ⟨"任何单位和个人", "擅自改变或占用国土空间规划确定的城市绿化用地", .forbid⟩
theorem cases_c4dc3e24eb88_26 : Cases norm_c4dc3e24eb88_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自占用公园绿地。 -/
def norm_c4dc3e24eb88_27 : Norm := ⟨"任何单位和个人", "擅自占用公园绿地", .forbid⟩
theorem cases_c4dc3e24eb88_27 : Cases norm_c4dc3e24eb88_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　城市绿化行政主管部门应当建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预警防控体系。 -/
def norm_c4dc3e24eb88_33 : Norm := ⟨"城市绿化行政主管部门", "建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预警防控体系", .require⟩
theorem cases_c4dc3e24eb88_33 : Cases norm_c4dc3e24eb88_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市绿化行政主管部门应当加强城市绿化资源调查、监测和监控，完善城市绿化管理信息系统，依法公开城市绿化工作的相关信息。 -/
def norm_c4dc3e24eb88_34 : Norm := ⟨"城市绿化行政主管部门", "加强城市绿化资源调查、监测和监控，完善城市绿化管理信息系统，依法公开城市绿化工作的相关信息", .require⟩
theorem cases_c4dc3e24eb88_34 : Cases norm_c4dc3e24eb88_34 .aligned .opposed := obligation _ _

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
-/
/- 原文节选　第二十一条　市人民政府应当建设完善巡游车电话召车系统，公布电话召车服务号码，为老年人、残疾人等困难群体召车提供便利。 -/
def norm_f6201bbfb285_21 : Norm := ⟨"市人民政府", "建设完善巡游车电话召车系统，公布电话召车服务号码，为老年人、残疾人等困难群体召车提供便利", .require⟩
theorem cases_f6201bbfb285_21 : Cases norm_f6201bbfb285_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　交通运输主管部门应当依法对出租汽车行业实行包容审慎监管，全面推行“双随机、一公开”监管机制，综合运用说服教育、劝导示范、行政指导、信用承诺等非强制性管理形式。 -/
def norm_f6201bbfb285_24 : Norm := ⟨"交通运输主管部门", "依法对出租汽车行业实行包容审慎监管，全面推行“双随机、一公开”监管机制，综合运用说服教育、劝导示范、行政指导、信用承诺等非强制性管理形式", .require⟩
theorem cases_f6201bbfb285_24 : Cases norm_f6201bbfb285_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　交通运输主管部门应当加强对车载卫星定位终端设备、智能视频监控报警装置等设备装置的检查，依托省道路运输监管平台，通过电话召车系统、信息交互平台，开展网络远程监测监管。 -/
def norm_f6201bbfb285_25 : Norm := ⟨"交通运输主管部门", "加强对车载卫星定位终端设备、智能视频监控报警装置等设备装置的检查，依托省道路运输监管平台，通过电话召车系统、信息交互平台，开展网络远程监测监管", .require⟩
theorem cases_f6201bbfb285_25 : Cases norm_f6201bbfb285_25 .aligned .opposed := obligation _ _

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
-/
/- 原文节选　第十一条　民政部门应当会同自然资源和规划部门统筹布局居家养老服务用房,明确各片区居家养老服务用房布点要求,编制养老服务设施专项规划,经本级人民政府批准后实施。 -/
def norm_85b183fcd6e9_11 : Norm := ⟨"民政部门", "会同自然资源和规划部门统筹布局居家养老服务用房,明确各片区居家养老服务用房布点要求,编制养老服务设施专项规划,经本级人民政府批准后实施", .require⟩
theorem cases_85b183fcd6e9_11 : Cases norm_85b183fcd6e9_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　民政部门应当建立老年人养老服务需求评估制度,对老年人的家庭经济情况、身体状况、养老服务需求进行定期评估。 -/
def norm_85b183fcd6e9_21 : Norm := ⟨"民政部门", "建立老年人养老服务需求评估制度,对老年人的家庭经济情况、身体状况、养老服务需求进行定期评估", .require⟩
theorem cases_85b183fcd6e9_21 : Cases norm_85b183fcd6e9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市民政部门应当会同发展和改革、财政等部门根据居家养老服务需求和服务内容,制定政府提供居家养老公共服务的指导性目录,明确服务种类、性质、内容和标准,报市人民政府批准后公布实施。 -/
def norm_85b183fcd6e9_22 : Norm := ⟨"市民政部门", "会同发展和改革、财政等部门根据居家养老服务需求和服务内容,制定政府提供居家养老公共服务的指导性目录,明确服务种类、性质、内容和标准,报市人民政府批准后公布实施", .require⟩
theorem cases_85b183fcd6e9_22 : Cases norm_85b183fcd6e9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当建立全市统一的智慧养老服务综合信息平台,公布政府提供的基本养老服务项目、居家养老服务机构名录及其提供的服务项目等信息,提供简便快捷的养老政务服务、公共服务和链接市场服务。 -/
def norm_85b183fcd6e9_26 : Norm := ⟨"市人民政府", "建立全市统一的智慧养老服务综合信息平台,公布政府提供的基本养老服务项目、居家养老服务机构名录及其提供的服务项目等信息,提供简便快捷的养老政务服务、公共服务和链接市场服务", .require⟩
theorem cases_85b183fcd6e9_26 : Cases norm_85b183fcd6e9_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　民政部门应当对优秀养老护理员予以奖励,并支持参与劳动模范、道德标兵等评选。 -/
def norm_85b183fcd6e9_35 : Norm := ⟨"民政部门", "对优秀养老护理员予以奖励,并支持参与劳动模范、道德标兵等评选", .require⟩
theorem cases_85b183fcd6e9_35 : Cases norm_85b183fcd6e9_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　医疗机构应当为老年人预约就诊、双向转诊、急诊急救等医疗服务提供便利。 -/
def norm_85b183fcd6e9_42 : Norm := ⟨"医疗机构", "为老年人预约就诊、双向转诊、急诊急救等医疗服务提供便利", .require⟩
theorem cases_85b183fcd6e9_42 : Cases norm_85b183fcd6e9_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　民政部门应当会同财政、自然资源和规划、住建等部门对居家养老服务机构关于居家养老服务设施的配置和使用情况、服务质量和收费情况、服务设施安全情况等进行评估,并加强评估结果应用。 -/
def norm_85b183fcd6e9_45 : Norm := ⟨"民政部门", "会同财政、自然资源和规划、住建等部门对居家养老服务机构关于居家养老服务设施的配置和使用情况、服务质量和收费情况、服务设施安全情况等进行评估,并加强评估结果应用", .require⟩
theorem cases_85b183fcd6e9_45 : Cases norm_85b183fcd6e9_45 .aligned .opposed := obligation _ _

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
-/
/- 原文节选　第五条　城市管理行政主管部门和其他有关部门应当建立户外广告和招牌设置监督管理工作的信息公开、信息互通、举报投诉处理和市场主体信用联合惩戒机制。 -/
def norm_ac2e5769b9c7_5 : Norm := ⟨"城市管理行政主管部门和其他有关部门", "建立户外广告和招牌设置监督管理工作的信息公开、信息互通、举报投诉处理和市场主体信用联合惩戒机制", .require⟩
theorem cases_ac2e5769b9c7_5 : Cases norm_ac2e5769b9c7_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　广告行业组织应当完善行业自律机制，加强行业规范引导，推动户外广告行业诚信建设、健康发展。 -/
def norm_ac2e5769b9c7_6 : Norm := ⟨"广告行业组织", "完善行业自律机制，加强行业规范引导，推动户外广告行业诚信建设、健康发展", .require⟩
theorem cases_ac2e5769b9c7_6 : Cases norm_ac2e5769b9c7_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市城市管理行政主管部门应当组织编制户外广告和招牌设置的技术规范，经市人民政府批准后实施。 -/
def norm_ac2e5769b9c7_10 : Norm := ⟨"市城市管理行政主管部门", "组织编制户外广告和招牌设置的技术规范，经市人民政府批准后实施", .require⟩
theorem cases_ac2e5769b9c7_10 : Cases norm_ac2e5769b9c7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城市管理行政主管部门应当公开户外广告专项规划、户外广告和招牌设置技术规范，方便公众查询和监督。 -/
def norm_ac2e5769b9c7_12 : Norm := ⟨"城市管理行政主管部门", "公开户外广告专项规划、户外广告和招牌设置技术规范，方便公众查询和监督", .require⟩
theorem cases_ac2e5769b9c7_12 : Cases norm_ac2e5769b9c7_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理行政主管部门应当建立健全户外广告设置监督检查制度，督促设置人履行维护管理、安全保障责任，并采取有效措施排除安全隐患。 -/
def norm_ac2e5769b9c7_30 : Norm := ⟨"城市管理行政主管部门", "建立健全户外广告设置监督检查制度，督促设置人履行维护管理、安全保障责任，并采取有效措施排除安全隐患", .require⟩
theorem cases_ac2e5769b9c7_30 : Cases norm_ac2e5769b9c7_30 .aligned .opposed := obligation _ _

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
-/
/- 原文节选　第二十六条　各级普法机构应当将与文明行为相关的法律、法规纳入普法内容。 -/
def norm_93f0a4f444e3_26 : Norm := ⟨"各级普法机构", "将与文明行为相关的法律、法规纳入普法内容", .require⟩
theorem cases_93f0a4f444e3_26 : Cases norm_93f0a4f444e3_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当根据本条例规定，制定相应实施办法。 -/
def norm_93f0a4f444e3_40 : Norm := ⟨"市人民政府", "根据本条例规定，制定相应实施办法", .require⟩
theorem cases_93f0a4f444e3_40 : Cases norm_93f0a4f444e3_40 .aligned .opposed := obligation _ _

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
-/
/- 原文节选　第四条　市人民政府应当加强对风景区规划、建设、保护和管理工作的领导,建立协调工作机制,统筹解决重大事项、重大问题。 -/
def norm_c9b5e131215f_4 : Norm := ⟨"市人民政府", "加强对风景区规划、建设、保护和管理工作的领导,建立协调工作机制,统筹解决重大事项、重大问题", .require⟩
theorem cases_c9b5e131215f_4 : Cases norm_c9b5e131215f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　风景区管理机构与具有执法权的相关行政管理部门应当建立协作配合机制,通过执法计划协调、联合执法等方式,明确具体执法事项衔接分工。 -/
def norm_c9b5e131215f_6 : Norm := ⟨"风景区管理机构与具有执法权的相关行政管理部门", "建立协作配合机制,通过执法计划协调、联合执法等方式,明确具体执法事项衔接分工", .require⟩
theorem cases_c9b5e131215f_6 : Cases norm_c9b5e131215f_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　风景区管理机构应当加强对风景名胜资源的保护,建立健全各项规章制度。 -/
def norm_c9b5e131215f_16 : Norm := ⟨"风景区管理机构", "加强对风景名胜资源的保护,建立健全各项规章制度", .require⟩
theorem cases_c9b5e131215f_16 : Cases norm_c9b5e131215f_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　风景区管理机构应当建设巡护路网、有害生物防治和疫源疫病防控等监测设施,对有关风景区保护的国土空间规划实施和资源保护情况实行动态监测。 -/
def norm_c9b5e131215f_25 : Norm := ⟨"风景区管理机构", "建设巡护路网、有害生物防治和疫源疫病防控等监测设施,对有关风景区保护的国土空间规划实施和资源保护情况实行动态监测", .require⟩
theorem cases_c9b5e131215f_25 : Cases norm_c9b5e131215f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　风景区管理机构应当科学管理和合理利用风景名胜资源,制定风景区管理制度,保障旅游者安全,维护风景区内的公共秩序。 -/
def norm_c9b5e131215f_26 : Norm := ⟨"风景区管理机构", "科学管理和合理利用风景名胜资源,制定风景区管理制度,保障旅游者安全,维护风景区内的公共秩序", .require⟩
theorem cases_c9b5e131215f_26 : Cases norm_c9b5e131215f_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　风景区管理机构应当根据有关风景区保护的国土空间规划确定的承载容量,完善必要的供水、供电、旅游者服务中心、停车场、通讯、医疗、无障碍设施等生活、交通、服务和安全设施,并设置规范的风景区标志、路标和安全警示等标牌。 -/
def norm_c9b5e131215f_27 : Norm := ⟨"风景区管理机构", "根据有关风景区保护的国土空间规划确定的承载容量,完善必要的供水、供电、旅游者服务中心、停车场、通讯、医疗、无障碍设施等生活、交通、服务和安全设施,并设置规范的风景区标志、路标和安全警示等标牌", .require⟩
theorem cases_c9b5e131215f_27 : Cases norm_c9b5e131215f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　风景区管理机构应当建立安全保障制度,制定和完善突发事件应急预案,健全自然灾害、事故灾难、公共卫生事件和社会安全事件应急防范措施,并组织开展重点安全检查,排除安全隐患。 -/
def norm_c9b5e131215f_28 : Norm := ⟨"风景区管理机构", "建立安全保障制度,制定和完善突发事件应急预案,健全自然灾害、事故灾难、公共卫生事件和社会安全事件应急防范措施,并组织开展重点安全检查,排除安全隐患", .require⟩
theorem cases_c9b5e131215f_28 : Cases norm_c9b5e131215f_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　风景区管理机构应当加强突发事件应急管理,在通往风景区的主要道路或者风景区周边区域利用各种信息平台及时发布相关警示信息。 -/
def norm_c9b5e131215f_29 : Norm := ⟨"风景区管理机构", "加强突发事件应急管理,在通往风景区的主要道路或者风景区周边区域利用各种信息平台及时发布相关警示信息", .require⟩
theorem cases_c9b5e131215f_29 : Cases norm_c9b5e131215f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　风景区管理机构应当合理确定旅游者接待规模。 -/
def norm_c9b5e131215f_30 : Norm := ⟨"风景区管理机构", "合理确定旅游者接待规模", .require⟩
theorem cases_c9b5e131215f_30 : Cases norm_c9b5e131215f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　风景区管理机构和有关部门应当加强对风景区内商品和服务价格的监督检查。 -/
def norm_c9b5e131215f_31 : Norm := ⟨"风景区管理机构和有关部门", "加强对风景区内商品和服务价格的监督检查", .require⟩
theorem cases_c9b5e131215f_31 : Cases norm_c9b5e131215f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　风景区管理机构应当加强社会信用管理,落实守信联合激励和失信联合惩戒制度,提高社会诚信意识和信用水平。 -/
def norm_c9b5e131215f_36 : Norm := ⟨"风景区管理机构", "加强社会信用管理,落实守信联合激励和失信联合惩戒制度,提高社会诚信意识和信用水平", .require⟩
theorem cases_c9b5e131215f_36 : Cases norm_c9b5e131215f_36 .aligned .opposed := obligation _ _

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
-/
/- 原文节选　第九条　县（区）人民政府应当制定年度计划，有序推进海岛旅游环境综合整治，统筹专项资金，加大对海岛民宿集聚区交通、环卫、旅游、医疗、通信、消防等基础设施和公共服务配套设施的支持力度。 -/
def norm_2c5f88ec1d8a_9 : Norm := ⟨"县（区）人民政府", "制定年度计划，有序推进海岛旅游环境综合整治，统筹专项资金，加大对海岛民宿集聚区交通、环卫、旅游、医疗、通信、消防等基础设施和公共服务配套设施的支持力度", .require⟩
theorem cases_2c5f88ec1d8a_9 : Cases norm_2c5f88ec1d8a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　文化旅游部门应当会同农业农村部门加强海岛民宿宣传推介，将海岛民宿纳入文化旅游消费惠民、会展节庆活动内容范围，扩大海岛民宿的知名度和影响力。 -/
def norm_2c5f88ec1d8a_12 : Norm := ⟨"文化旅游部门", "会同农业农村部门加强海岛民宿宣传推介，将海岛民宿纳入文化旅游消费惠民、会展节庆活动内容范围，扩大海岛民宿的知名度和影响力", .require⟩
theorem cases_2c5f88ec1d8a_12 : Cases norm_2c5f88ec1d8a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　文化旅游部门应当会同人力资源和社会保障等部门制定民宿人才培养计划和激励政策，支持设有旅游人才培养相关专业的高等院校、中等职业学校与民宿经营者合作设立民宿人才培养基地、创业基地、暑期实践基地。 -/
def norm_2c5f88ec1d8a_14 : Norm := ⟨"文化旅游部门", "会同人力资源和社会保障等部门制定民宿人才培养计划和激励政策，支持设有旅游人才培养相关专业的高等院校、中等职业学校与民宿经营者合作设立民宿人才培养基地、创业基地、暑期实践基地", .require⟩
theorem cases_2c5f88ec1d8a_14 : Cases norm_2c5f88ec1d8a_14 .aligned .opposed := obligation _ _

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
-/
/- 原文节选　第三十条　市人民政府应当建立船舶污染物的转移处置监管信息系统，实现数据资源共享，提升联合监管能力。 -/
def norm_490b523c692c_30 : Norm := ⟨"市人民政府", "建立船舶污染物的转移处置监管信息系统，实现数据资源共享，提升联合监管能力", .require⟩
theorem cases_490b523c692c_30 : Cases norm_490b523c692c_30 .aligned .opposed := obligation _ _

/- 《舟山市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b
-/
/- 原文节选　第五条　县（区）应急管理部门应当按照总量控制、保障安全、合理布局的原则，在征求乡（镇）人民政府、街道办事处的意见后确定烟花爆竹零售网点的布设。 -/
def norm_e0cfd87f881b_5 : Norm := ⟨"县（区）应急管理部门", "按照总量控制、保障安全、合理布局的原则，在征求乡（镇）人民政府、街道办事处的意见后确定烟花爆竹零售网点的布设", .require⟩
theorem cases_e0cfd87f881b_5 : Cases norm_e0cfd87f881b_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　单位和个人应当按照产品说明书的要求文明燃放烟花爆竹。 -/
def norm_e0cfd87f881b_10 : Norm := ⟨"单位和个人", "按照产品说明书的要求文明燃放烟花爆竹", .require⟩
theorem cases_e0cfd87f881b_10 : Cases norm_e0cfd87f881b_10 .aligned .opposed := obligation _ _

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
-/
/- 原文节选　第七条　物业管理行政主管部门和其他相关行政管理部门应当在物业管理区域内显著位置公布投诉、举报受理方式，按照职能分工履行职责，及时受理物业管理区域内业主和相关单位的投诉、举报，依法调查处理违法行为。 -/
def norm_74c4a0b62f43_7 : Norm := ⟨"物业管理行政主管部门和其他相关行政管理部门", "在物业管理区域内显著位置公布投诉、举报受理方式，按照职能分工履行职责，及时受理物业管理区域内业主和相关单位的投诉、举报，依法调查处理违法行为", .require⟩
theorem cases_74c4a0b62f43_7 : Cases norm_74c4a0b62f43_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　物业管理相关行业协会应当加强行业自律管理，规范从业行为，促进诚信经营。 -/
def norm_74c4a0b62f43_8 : Norm := ⟨"物业管理相关行业协会", "加强行业自律管理，规范从业行为，促进诚信经营", .require⟩
theorem cases_74c4a0b62f43_8 : Cases norm_74c4a0b62f43_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设单位应当按照规定比例配置物业服务用房，最低不少于五十平方米。 -/
def norm_74c4a0b62f43_11 : Norm := ⟨"建设单位", "按照规定比例配置物业服务用房，最低不少于五十平方米", .require⟩
theorem cases_74c4a0b62f43_11 : Cases norm_74c4a0b62f43_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　建设单位应当按照国家和省有关法律、法规的规定，选聘前期物业服务企业，签订物业服务合同。 -/
def norm_74c4a0b62f43_35 : Norm := ⟨"建设单位", "按照国家和省有关法律、法规的规定，选聘前期物业服务企业，签订物业服务合同", .require⟩
theorem cases_74c4a0b62f43_35 : Cases norm_74c4a0b62f43_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　物业服务企业应当在接管物业项目时对物业共用部位、共用设施设备进行承接查验。 -/
def norm_74c4a0b62f43_38 : Norm := ⟨"物业服务企业", "在接管物业项目时对物业共用部位、共用设施设备进行承接查验", .require⟩
theorem cases_74c4a0b62f43_38 : Cases norm_74c4a0b62f43_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　业主应当依照物业服务合同的约定按时足额支付物业服务费。 -/
def norm_74c4a0b62f43_42 : Norm := ⟨"业主", "依照物业服务合同的约定按时足额支付物业服务费", .require⟩
theorem cases_74c4a0b62f43_42 : Cases norm_74c4a0b62f43_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　建设单位应当按照规定向物业所在地物业管理行政主管部门一次性代为交存首期建筑物及其附属设施的维修资金，并在物业交付时向业主收取。 -/
def norm_74c4a0b62f43_58 : Norm := ⟨"建设单位", "按照规定向物业所在地物业管理行政主管部门一次性代为交存首期建筑物及其附属设施的维修资金，并在物业交付时向业主收取", .require⟩
theorem cases_74c4a0b62f43_58 : Cases norm_74c4a0b62f43_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　市人民政府和市物业管理行政主管部门应当根据本条例制定相关配套制度。 -/
def norm_74c4a0b62f43_67 : Norm := ⟨"市人民政府和市物业管理行政主管部门", "根据本条例制定相关配套制度", .require⟩
theorem cases_74c4a0b62f43_67 : Cases norm_74c4a0b62f43_67 .aligned .opposed := obligation _ _

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
-/
/- 原文节选　第九条　瓶装燃气经营者应当按照规定与用户签订书面供用气协议，明确双方的权利和义务。 -/
def norm_d280b65c46e7_9 : Norm := ⟨"瓶装燃气经营者", "按照规定与用户签订书面供用气协议，明确双方的权利和义务", .require⟩
theorem cases_d280b65c46e7_9 : Cases norm_d280b65c46e7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　瓶装燃气经营者应当制定配送服务管理制度，建立线上线下相结合的服务体系，配备与经营规模相适应的配送人员，公布配送服务规范、服务平台、服务电话等信息，提供高效、便民、精确的配送服务。 -/
def norm_d280b65c46e7_11 : Norm := ⟨"瓶装燃气经营者", "制定配送服务管理制度，建立线上线下相结合的服务体系，配备与经营规模相适应的配送人员，公布配送服务规范、服务平台、服务电话等信息，提供高效、便民、精确的配送服务", .require⟩
theorem cases_d280b65c46e7_11 : Cases norm_d280b65c46e7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　瓶装燃气经营者应当加强对瓶装燃气配送人员的培训考核和从业行为管理，对配送安全承担主体责任。 -/
def norm_d280b65c46e7_16 : Norm := ⟨"瓶装燃气经营者", "加强对瓶装燃气配送人员的培训考核和从业行为管理，对配送安全承担主体责任", .require⟩
theorem cases_d280b65c46e7_16 : Cases norm_d280b65c46e7_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市管理部门应当会同有关部门和机构制定瓶装燃气运输与配送事故处置应急预案，建立瓶装燃气安全预警联动机制。 -/
def norm_d280b65c46e7_20 : Norm := ⟨"城市管理部门", "会同有关部门和机构制定瓶装燃气运输与配送事故处置应急预案，建立瓶装燃气安全预警联动机制", .require⟩
theorem cases_d280b65c46e7_20 : Cases norm_d280b65c46e7_20 .aligned .opposed := obligation _ _

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
-/
/- 原文节选　第六条　市场监督管理部门应当加强电梯安全宣传教育，增强社会公众安全意识。 -/
def norm_c08b5b96b71b_6 : Norm := ⟨"市场监督管理部门", "加强电梯安全宣传教育，增强社会公众安全意识", .require⟩
theorem cases_c08b5b96b71b_6 : Cases norm_c08b5b96b71b_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　电梯行业协会应当制定行业服务规范，建立行业自律机制，发挥行业作用。 -/
def norm_c08b5b96b71b_8 : Norm := ⟨"电梯行业协会", "制定行业服务规范，建立行业自律机制，发挥行业作用", .require⟩
theorem cases_c08b5b96b71b_8 : Cases norm_c08b5b96b71b_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市市场监督管理部门应当会同市住房和城乡建设等部门按照法律、法规、规章以及相关技术规范、标准，结合本市实际组织制定电梯选型配置的具体规定。 -/
def norm_c08b5b96b71b_9 : Norm := ⟨"市市场监督管理部门", "会同市住房和城乡建设等部门按照法律、法规、规章以及相关技术规范、标准，结合本市实际组织制定电梯选型配置的具体规定", .require⟩
theorem cases_c08b5b96b71b_9 : Cases norm_c08b5b96b71b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　建设单位应当组织土建工程设计、施工、监理和电梯制造、安装等单位对涉及电梯安装施工的土建工程进行检查，符合要求后方可进行电梯安装施工。 -/
def norm_c08b5b96b71b_11 : Norm := ⟨"建设单位", "组织土建工程设计、施工、监理和电梯制造、安装等单位对涉及电梯安装施工的土建工程进行检查，符合要求后方可进行电梯安装施工", .require⟩
theorem cases_c08b5b96b71b_11 : Cases norm_c08b5b96b71b_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市场监督管理部门应当建立电梯安全应急处置指挥平台，纳入当地应急救援体系，统一协调指挥电梯应急救援工作。 -/
def norm_c08b5b96b71b_28 : Norm := ⟨"市场监督管理部门", "建立电梯安全应急处置指挥平台，纳入当地应急救援体系，统一协调指挥电梯应急救援工作", .require⟩
theorem cases_c08b5b96b71b_28 : Cases norm_c08b5b96b71b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市场监督管理部门应当对接受电梯安全应急处置指挥平台调度参与应急救援的社会力量予以奖励，具体办法由市市场监督管理部门会同市财政部门制定。 -/
def norm_c08b5b96b71b_31 : Norm := ⟨"市场监督管理部门", "对接受电梯安全应急处置指挥平台调度参与应急救援的社会力量予以奖励，具体办法由市市场监督管理部门会同市财政部门制定", .require⟩
theorem cases_c08b5b96b71b_31 : Cases norm_c08b5b96b71b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　电梯使用单位应当按照安全技术规范的要求制定电梯应急专项预案并进行演练。 -/
def norm_c08b5b96b71b_32 : Norm := ⟨"电梯使用单位", "按照安全技术规范的要求制定电梯应急专项预案并进行演练", .require⟩
theorem cases_c08b5b96b71b_32 : Cases norm_c08b5b96b71b_32 .aligned .opposed := obligation _ _

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
-/
/- 原文节选　第三十五条　市科技行政主管部门应当会同有关部门，整合各类科技资源，建立全市科技资源信息系统，向社会公布科技资源的分布、使用情况，促进科技资源的公开与共享。 -/
def norm_f721f1f9ba54_35 : Norm := ⟨"市科技行政主管部门", "会同有关部门，整合各类科技资源，建立全市科技资源信息系统，向社会公布科技资源的分布、使用情况，促进科技资源的公开与共享", .require⟩
theorem cases_f721f1f9ba54_35 : Cases norm_f721f1f9ba54_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当实行科技创新目标管理责任制，对县（区）人民政府和市级有关部门负责人的科技创新促进工作进行考核，考核结果作为奖惩、任免职务的重要依据之一。 -/
def norm_f721f1f9ba54_39 : Norm := ⟨"市人民政府", "实行科技创新目标管理责任制，对县（区）人民政府和市级有关部门负责人的科技创新促进工作进行考核，考核结果作为奖惩、任免职务的重要依据之一", .require⟩
theorem cases_f721f1f9ba54_39 : Cases norm_f721f1f9ba54_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府及其有关部门应当根据本条例有关规定制定具体实施办法。 -/
def norm_f721f1f9ba54_46 : Norm := ⟨"市人民政府及其有关部门", "根据本条例有关规定制定具体实施办法", .require⟩
theorem cases_f721f1f9ba54_46 : Cases norm_f721f1f9ba54_46 .aligned .opposed := obligation _ _

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
-/
/- 原文节选　第二十九条　网格化工作机构应当为法官、检察官、人民警察、律师、信访工作人员、人民调解员等进入网格开展法治宣传、便民服务、排查化解矛盾纠纷提供协助和保障。 -/
def norm_17ccaf099dbb_29 : Norm := ⟨"网格化工作机构", "为法官、检察官、人民警察、律师、信访工作人员、人民调解员等进入网格开展法治宣传、便民服务、排查化解矛盾纠纷提供协助和保障", .require⟩
theorem cases_17ccaf099dbb_29 : Cases norm_17ccaf099dbb_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　网格化工作机构应当与村(居)民委员会、业主委员会和物业服务人加强联动,形成基层社会治理合力。 -/
def norm_17ccaf099dbb_30 : Norm := ⟨"网格化工作机构", "与村(居)民委员会、业主委员会和物业服务人加强联动,形成基层社会治理合力", .require⟩
theorem cases_17ccaf099dbb_30 : Cases norm_17ccaf099dbb_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市网格化工作机构应当会同相关部门加强网格化服务管理的数字化建设,依托一体化智能化公共数据平台,建立全市统一、共享共用的网格化服务管理信息应用,制定网格化相关数据采集标准。 -/
def norm_17ccaf099dbb_31 : Norm := ⟨"市网格化工作机构", "会同相关部门加强网格化服务管理的数字化建设,依托一体化智能化公共数据平台,建立全市统一、共享共用的网格化服务管理信息应用,制定网格化相关数据采集标准", .require⟩
theorem cases_17ccaf099dbb_31 : Cases norm_17ccaf099dbb_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　网格化工作机构应当会同有关业务主管部门建立专职网格员职业技能培训机制,按照每年全覆盖的要求开展服务管理的职业道德和专业技能培训,提高综合素质和服务管理能力。 -/
def norm_17ccaf099dbb_40 : Norm := ⟨"网格化工作机构", "会同有关业务主管部门建立专职网格员职业技能培训机制,按照每年全覆盖的要求开展服务管理的职业道德和专业技能培训,提高综合素质和服务管理能力", .require⟩
theorem cases_17ccaf099dbb_40 : Cases norm_17ccaf099dbb_40 .aligned .opposed := obligation _ _

end LocalLaw.Duty
