import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_fa6f03e0910b_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_fa6f03e0910b_6 : Cases norm_fa6f03e0910b_6 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　常务委员会应当建立健全立法专家顾问制度，完善立法专家结构和管理办法。 -/
def norm_fa6f03e0910b_51 : Norm := ⟨"常务委员会", "建立健全立法专家顾问制度，完善立法专家结构和管理办法", .require⟩
theorem cases_fa6f03e0910b_51 : Cases norm_fa6f03e0910b_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　常务委员会应当加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_fa6f03e0910b_56 : Norm := ⟨"常务委员会", "加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_fa6f03e0910b_56 : Cases norm_fa6f03e0910b_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力。 -/
def norm_fa6f03e0910b_57 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力", .require⟩
theorem cases_fa6f03e0910b_57 : Cases norm_fa6f03e0910b_57 .aligned .opposed := obligation _ _

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
-/
/- 原文节选　第十一条　南汀河流域各级人民政府及其有关部门应当加强南汀河流域保护管理的宣传教育，普及生态环境保护知识，增强公众生态环境保护意识。 -/
def norm_48c4a5102875_11 : Norm := ⟨"南汀河流域各级人民政府及其有关部门", "加强南汀河流域保护管理的宣传教育，普及生态环境保护知识，增强公众生态环境保护意识", .require⟩
theorem cases_48c4a5102875_11 : Cases norm_48c4a5102875_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　南汀河流域县区人民政府应当采取封山育林、退耕还林还草、植树造林等植被恢复措施，增加林草植被，增强水源涵养能力，改善南汀河流域生态环境。 -/
def norm_48c4a5102875_18 : Norm := ⟨"南汀河流域县区人民政府", "采取封山育林、退耕还林还草、植树造林等植被恢复措施，增加林草植被，增强水源涵养能力，改善南汀河流域生态环境", .require⟩
theorem cases_48c4a5102875_18 : Cases norm_48c4a5102875_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　南汀河流域各级人民政府应当在南汀河保护管理范围内科学规划和分步实施排洪沟、排导槽、挡土墙、谷坊、拦沙坝等工程，预防和治理水土流失。 -/
def norm_48c4a5102875_21 : Norm := ⟨"南汀河流域各级人民政府", "在南汀河保护管理范围内科学规划和分步实施排洪沟、排导槽、挡土墙、谷坊、拦沙坝等工程，预防和治理水土流失", .require⟩
theorem cases_48c4a5102875_21 : Cases norm_48c4a5102875_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　南汀河流域县区人民政府应当鼓励、引导发展循环经济，实行资源综合利用。 -/
def norm_48c4a5102875_25 : Norm := ⟨"南汀河流域县区人民政府", "鼓励、引导发展循环经济，实行资源综合利用", .require⟩
theorem cases_48c4a5102875_25 : Cases norm_48c4a5102875_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　南汀河流域县区水行政部门应当根据采砂规划编制河道采砂年度计划。 -/
def norm_48c4a5102875_37 : Norm := ⟨"南汀河流域县区水行政部门", "根据采砂规划编制河道采砂年度计划", .require⟩
theorem cases_48c4a5102875_37 : Cases norm_48c4a5102875_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府应当根据本条例制定实施办法。 -/
def norm_48c4a5102875_49 : Norm := ⟨"市人民政府", "根据本条例制定实施办法", .require⟩
theorem cases_48c4a5102875_49 : Cases norm_48c4a5102875_49 .aligned .opposed := obligation _ _

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
-/
/- 原文节选　第十一条　单位和城镇居民应当根据价格主管部门核定的收费标准，支付垃圾清运费和污水处理费。 -/
def norm_8ddda9670c42_11 : Norm := ⟨"单位和城镇居民", "根据价格主管部门核定的收费标准，支付垃圾清运费和污水处理费", .require⟩
theorem cases_8ddda9670c42_11 : Cases norm_8ddda9670c42_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得侵占、拆除、损坏公共清洁设施或者擅自改变其用途。 -/
def norm_8ddda9670c42_19 : Norm := ⟨"任何单位和个人", "侵占、拆除、损坏公共清洁设施或者擅自改变其用途", .forbid⟩
theorem cases_8ddda9670c42_19 : Cases norm_8ddda9670c42_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　城市集贸市场管理单位应当严格规范经营者货物堆放，保持摊位和经营场地整洁，垃圾实行日产日清。 -/
def norm_8ddda9670c42_23 : Norm := ⟨"城市集贸市场管理单位", "严格规范经营者货物堆放，保持摊位和经营场地整洁，垃圾实行日产日清", .require⟩
theorem cases_8ddda9670c42_23 : Cases norm_8ddda9670c42_23 .aligned .opposed := obligation _ _

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
-/
/- 原文节选　第十八条　城市绿地的养护和管理单位应当建立健全管理制度，严格执行城市绿化养护技术规范。 -/
def norm_977cd93c1be2_18 : Norm := ⟨"城市绿地的养护和管理单位", "建立健全管理制度，严格执行城市绿化养护技术规范", .require⟩
theorem cases_977cd93c1be2_18 : Cases norm_977cd93c1be2_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_977cd93c1be2_20 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_977cd93c1be2_20 : Cases norm_977cd93c1be2_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自改变城市绿地的性质。 -/
def norm_977cd93c1be2_21 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地的性质", .forbid⟩
theorem cases_977cd93c1be2_21 : Cases norm_977cd93c1be2_21 .opposed .aligned := prohibition _ _

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
-/
/- 原文节选　第四条　各级人民政府应当落实生态保护红线主体责任，将河道采砂纳入河（湖）长制体系管理，实行行政首长负责制。 -/
def norm_6d735a5fd9fc_4 : Norm := ⟨"各级人民政府", "落实生态保护红线主体责任，将河道采砂纳入河（湖）长制体系管理，实行行政首长负责制", .require⟩
theorem cases_6d735a5fd9fc_4 : Cases norm_6d735a5fd9fc_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县（区）人民政府应当建立河道采砂计量准运监控系统，对河道采砂现场进行监控管理。 -/
def norm_6d735a5fd9fc_17 : Norm := ⟨"县（区）人民政府", "建立河道采砂计量准运监控系统，对河道采砂现场进行监控管理", .require⟩
theorem cases_6d735a5fd9fc_17 : Cases norm_6d735a5fd9fc_17 .aligned .opposed := obligation _ _

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
-/
/- 原文节选　第十条　卫生健康主管部门应当加强健康教育与健康促进的指导、培训、监测和评价。 -/
def norm_4811a425e0f0_10 : Norm := ⟨"卫生健康主管部门", "加强健康教育与健康促进的指导、培训、监测和评价", .require⟩
theorem cases_4811a425e0f0_10 : Cases norm_4811a425e0f0_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　教育体育主管部门应当将健康教育纳入素质教育内容。 -/
def norm_4811a425e0f0_11 : Norm := ⟨"教育体育主管部门", "将健康教育纳入素质教育内容", .require⟩
theorem cases_4811a425e0f0_11 : Cases norm_4811a425e0f0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市场监管主管部门应当加强对食品生产经营单位食品安全的监督管理，推行明厨亮灶和食品生产经营风险分级管理，保障食品安全。 -/
def norm_4811a425e0f0_18 : Norm := ⟨"市场监管主管部门", "加强对食品生产经营单位食品安全的监督管理，推行明厨亮灶和食品生产经营风险分级管理，保障食品安全", .require⟩
theorem cases_4811a425e0f0_18 : Cases norm_4811a425e0f0_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　卫生健康主管部门应当按照国家标准对市政供水、自备供水、居民小区供水、二次供水等开展水质监测和监督。 -/
def norm_4811a425e0f0_19 : Norm := ⟨"卫生健康主管部门", "按照国家标准对市政供水、自备供水、居民小区供水、二次供水等开展水质监测和监督", .require⟩
theorem cases_4811a425e0f0_19 : Cases norm_4811a425e0f0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当合理规划布局农（集）贸市场，推进标准化建设，规范市场功能分区设置，根据实际情况逐步取消市场活禽交易或者独立设置活禽、水产品售卖宰杀区域，维护市场及周边环境卫生。 -/
def norm_4811a425e0f0_21 : Norm := ⟨"各级人民政府", "合理规划布局农（集）贸市场，推进标准化建设，规范市场功能分区设置，根据实际情况逐步取消市场活禽交易或者独立设置活禽、水产品售卖宰杀区域，维护市场及周边环境卫生", .require⟩
theorem cases_4811a425e0f0_21 : Cases norm_4811a425e0f0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　住房和城乡建设主管部门应当推动物业服务企业或者业主委员会规范管理住宅小区的环境卫生。 -/
def norm_4811a425e0f0_22 : Norm := ⟨"住房和城乡建设主管部门", "推动物业服务企业或者业主委员会规范管理住宅小区的环境卫生", .require⟩
theorem cases_4811a425e0f0_22 : Cases norm_4811a425e0f0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当健全公共卫生体系，建立重大疫情预警机制，完善防控救治体系和应急能力建设，在发生传染病疫情等突发公共卫生事件期间，落实联防联控措施。 -/
def norm_4811a425e0f0_23 : Norm := ⟨"各级人民政府", "健全公共卫生体系，建立重大疫情预警机制，完善防控救治体系和应急能力建设，在发生传染病疫情等突发公共卫生事件期间，落实联防联控措施", .require⟩
theorem cases_4811a425e0f0_23 : Cases norm_4811a425e0f0_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当根据病媒生物活动规律和预防控制需要，采取综合防制措施，开展病媒生物预防控制工作。 -/
def norm_4811a425e0f0_26 : Norm := ⟨"各级人民政府", "根据病媒生物活动规律和预防控制需要，采取综合防制措施，开展病媒生物预防控制工作", .require⟩
theorem cases_4811a425e0f0_26 : Cases norm_4811a425e0f0_26 .aligned .opposed := obligation _ _

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
-/
/- 原文节选　第十四条　县人民政府应当加强鲁史古镇应急能力建设，制定应急处置预案，提高古镇防灾减灾救灾能力。 -/
def norm_eee20221e20c_14 : Norm := ⟨"县人民政府", "加强鲁史古镇应急能力建设，制定应急处置预案，提高古镇防灾减灾救灾能力", .require⟩
theorem cases_eee20221e20c_14 : Cases norm_eee20221e20c_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县人民政府应当依据本条例制定实施办法。 -/
def norm_eee20221e20c_24 : Norm := ⟨"县人民政府", "依据本条例制定实施办法", .require⟩
theorem cases_eee20221e20c_24 : Cases norm_eee20221e20c_24 .aligned .opposed := obligation _ _

end LocalLaw.Duty
