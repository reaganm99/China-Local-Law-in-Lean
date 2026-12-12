import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
-/
/- 原文节选　第六十三条　市人民代表大会常务委员会应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_fe4c05c628f2_63 : Norm := ⟨"市人民代表大会常务委员会", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_fe4c05c628f2_63 : Cases norm_fe4c05c628f2_63 .aligned .opposed := obligation _ _

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
-/
/- 原文节选　第七条　市人民政府应当加强汪氏家族墓地保护管理工作的领导。 -/
def norm_cc4364dfccc8_7 : Norm := ⟨"市人民政府", "加强汪氏家族墓地保护管理工作的领导", .require⟩
theorem cases_cc4364dfccc8_7 : Cases norm_cc4364dfccc8_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市文物行政主管部门应当加强对汪氏家族墓地保护、管理和利用工作的指导、监督、协调。 -/
def norm_cc4364dfccc8_8 : Norm := ⟨"市文物行政主管部门", "加强对汪氏家族墓地保护、管理和利用工作的指导、监督、协调", .require⟩
theorem cases_cc4364dfccc8_8 : Cases norm_cc4364dfccc8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　漳县文物行政主管部门应当会同有关部门制定汪氏家族墓地保护管理应急预案。 -/
def norm_cc4364dfccc8_14 : Norm := ⟨"漳县文物行政主管部门", "会同有关部门制定汪氏家族墓地保护管理应急预案", .require⟩
theorem cases_cc4364dfccc8_14 : Cases norm_cc4364dfccc8_14 .aligned .opposed := obligation _ _

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
-/
/- 原文节选　第十五条　供热经营企业应当按时连续稳定供热。 -/
def norm_f61ebcd47d51_15 : Norm := ⟨"供热经营企业", "按时连续稳定供热", .require⟩
theorem cases_f61ebcd47d51_15 : Cases norm_f61ebcd47d51_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　供热经营企业应当确保供热设施正常运行，供热参数符合标准。 -/
def norm_f61ebcd47d51_17 : Norm := ⟨"供热经营企业", "确保供热设施正常运行，供热参数符合标准", .require⟩
theorem cases_f61ebcd47d51_17 : Cases norm_f61ebcd47d51_17 .aligned .opposed := obligation _ _

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
-/
/- 原文节选　第五条　岷县当归行业组织应当加强行业自律，遵守行业规范，提升服务能力，开展技能培训、技术交流、信息共享、品牌推介、行业诚信建设等活动，保护知识产权，维护品牌信誉。 -/
def norm_4ea9200a929a_5 : Norm := ⟨"岷县当归行业组织", "加强行业自律，遵守行业规范，提升服务能力，开展技能培训、技术交流、信息共享、品牌推介、行业诚信建设等活动，保护知识产权，维护品牌信誉", .require⟩
theorem cases_4ea9200a929a_5 : Cases norm_4ea9200a929a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　岷县当归生产经营者应当履行生态环境保护义务，改良土壤，培肥地力，合理安排岷县当归生产。 -/
def norm_4ea9200a929a_12 : Norm := ⟨"岷县当归生产经营者", "履行生态环境保护义务，改良土壤，培肥地力，合理安排岷县当归生产", .require⟩
theorem cases_4ea9200a929a_12 : Cases norm_4ea9200a929a_12 .aligned .opposed := obligation _ _

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
-/
/- 原文节选　第三条　县区人民政府应当加强对物业管理工作的组织领导。 -/
def norm_a5538cdc7801_3 : Norm := ⟨"县区人民政府", "加强对物业管理工作的组织领导", .require⟩
theorem cases_a5538cdc7801_3 : Cases norm_a5538cdc7801_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　建设单位应当在规划报建图中明确标明物业服务用房的位置和面积，并纳入建设计划，同步设计、同步施工、同步交付使用。 -/
def norm_a5538cdc7801_5 : Norm := ⟨"建设单位", "在规划报建图中明确标明物业服务用房的位置和面积，并纳入建设计划，同步设计、同步施工、同步交付使用", .require⟩
theorem cases_a5538cdc7801_5 : Cases norm_a5538cdc7801_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设单位应当提供前期物业服务管理的配套设施设备，购买的固定资产归全体业主所有，由物业服务人管理使用。 -/
def norm_a5538cdc7801_10 : Norm := ⟨"建设单位", "提供前期物业服务管理的配套设施设备，购买的固定资产归全体业主所有，由物业服务人管理使用", .require⟩
theorem cases_a5538cdc7801_10 : Cases norm_a5538cdc7801_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　建设单位应当在交付物业之前，制定临时管理规约，业主大会成立后，由业主大会制定管理规约，原临时管理规约同时失效。 -/
def norm_a5538cdc7801_19 : Norm := ⟨"建设单位", "在交付物业之前，制定临时管理规约，业主大会成立后，由业主大会制定管理规约，原临时管理规约同时失效", .require⟩
theorem cases_a5538cdc7801_19 : Cases norm_a5538cdc7801_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　建设单位或业主大会授权业主委员会应当与物业服务人签订物业服务合同。 -/
def norm_a5538cdc7801_29 : Norm := ⟨"建设单位或业主大会授权业主委员会", "与物业服务人签订物业服务合同", .require⟩
theorem cases_a5538cdc7801_29 : Cases norm_a5538cdc7801_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　业主应当按照物业服务合同约定按时交纳物业服务费。 -/
def norm_a5538cdc7801_35 : Norm := ⟨"业主", "按照物业服务合同约定按时交纳物业服务费", .require⟩
theorem cases_a5538cdc7801_35 : Cases norm_a5538cdc7801_35 .aligned .opposed := obligation _ _

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
-/
/- 原文节选　第十九条　县（区）红色资源行政主管部门应当与红色资源保护责任人签订保护管理协议，约定保护内容、措施及保护责任人的权利和义务。 -/
def norm_36b7e20ad8e0_19 : Norm := ⟨"县（区）红色资源行政主管部门", "与红色资源保护责任人签订保护管理协议，约定保护内容、措施及保护责任人的权利和义务", .require⟩
theorem cases_36b7e20ad8e0_19 : Cases norm_36b7e20ad8e0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县（区）人民政府应当对存在坍塌、损坏、灭失等重大安全隐患的红色资源及时进行抢救性保护和修复。 -/
def norm_36b7e20ad8e0_20 : Norm := ⟨"县（区）人民政府", "对存在坍塌、损坏、灭失等重大安全隐患的红色资源及时进行抢救性保护和修复", .require⟩
theorem cases_36b7e20ad8e0_20 : Cases norm_36b7e20ad8e0_20 .aligned .opposed := obligation _ _

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
-/
/- 原文节选　第六条　市文物主管部门应当加强对马家窑遗址、辛店遗址和寺洼遗址保护工作的指导、协调、监督、管理。 -/
def norm_d193f1f3c781_6 : Norm := ⟨"市文物主管部门", "加强对马家窑遗址、辛店遗址和寺洼遗址保护工作的指导、协调、监督、管理", .require⟩
theorem cases_d193f1f3c781_6 : Cases norm_d193f1f3c781_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　临洮县人民政府及其有关部门应当加强对马家窑遗址、辛店遗址和寺洼遗址考古成果的整理阐释、资料收集、文物管理、信息发布和推介宣传，依托马家窑遗址、辛店遗址和寺洼遗址及其文物资源，打造有影响力的史前黄河文化标识体系，提升马家窑文化品牌，加强辛店文化、寺洼文化品牌建设。 -/
def norm_d193f1f3c781_22 : Norm := ⟨"临洮县人民政府及其有关部门", "加强对马家窑遗址、辛店遗址和寺洼遗址考古成果的整理阐释、资料收集、文物管理、信息发布和推介宣传，依托马家窑遗址、辛店遗址和寺洼遗址及其文物资源，打造有影响力的史前黄河文化标识体系，提升马家窑文化品牌，加强辛店文化、寺洼文化品牌建设", .require⟩
theorem cases_d193f1f3c781_22 : Cases norm_d193f1f3c781_22 .aligned .opposed := obligation _ _

end LocalLaw.Duty
