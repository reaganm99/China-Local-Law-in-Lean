import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
-/
/- 原文节选　第八条　各级人民政府及其有关部门应当加强海洋环境保护法律、法规的宣传教育，鼓励海洋环境科学技术的研究开发和先进适用技术的推广应用，鼓励、支持单位和个人开展保护海洋环境的公益性活动。 -/
def norm_a22f20a4fa58_8 : Norm := ⟨"各级人民政府及其有关部门", "加强海洋环境保护法律、法规的宣传教育，鼓励海洋环境科学技术的研究开发和先进适用技术的推广应用，鼓励、支持单位和个人开展保护海洋环境的公益性活动", .require⟩
theorem cases_a22f20a4fa58_8 : Cases norm_a22f20a4fa58_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　三都澳海域养殖单位和个人应当对渔排养殖管理房化粪池进行改造，建设生态净化池，实现生活污水达标排放。 -/
def norm_a22f20a4fa58_13 : Norm := ⟨"三都澳海域养殖单位和个人", "对渔排养殖管理房化粪池进行改造，建设生态净化池，实现生活污水达标排放", .require⟩
theorem cases_a22f20a4fa58_13 : Cases norm_a22f20a4fa58_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当在条件具备时，根据国土空间用途管制要求、海水动力条件和有关规定，经科学论证后，规划设置三都澳海域陆源污染物深海排污口，实行澳外离岸排放。 -/
def norm_a22f20a4fa58_21 : Norm := ⟨"市人民政府", "在条件具备时，根据国土空间用途管制要求、海水动力条件和有关规定，经科学论证后，规划设置三都澳海域陆源污染物深海排污口，实行澳外离岸排放", .require⟩
theorem cases_a22f20a4fa58_21 : Cases norm_a22f20a4fa58_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府生态环境主管部门应当会同有关部门，及时编制本行政区域有关三都澳海域生态环境保护规划，报市人民政府批准后公布实施，并报市人民代表大会常务委员会备案。 -/
def norm_a22f20a4fa58_26 : Norm := ⟨"市人民政府生态环境主管部门", "会同有关部门，及时编制本行政区域有关三都澳海域生态环境保护规划，报市人民政府批准后公布实施，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_a22f20a4fa58_26 : Cases norm_a22f20a4fa58_26 .aligned .opposed := obligation _ _

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当完善立法机制，加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_be098a8d2e5b_6 : Norm := ⟨"市人民代表大会及其常务委员会", "完善立法机制，加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_be098a8d2e5b_6 : Cases norm_be098a8d2e5b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　常务委员会法制工作委员会应当会同有关专门委员会、常务委员会其他工作机构、市人民政府司法行政部门，在广泛征求意见的基础上对立项申请报告进行审查，编制立法规划、年度立法计划。 -/
def norm_be098a8d2e5b_10 : Norm := ⟨"常务委员会法制工作委员会", "会同有关专门委员会、常务委员会其他工作机构、市人民政府司法行政部门，在广泛征求意见的基础上对立项申请报告进行审查，编制立法规划、年度立法计划", .require⟩
theorem cases_be098a8d2e5b_10 : Cases norm_be098a8d2e5b_10 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　常务委员会应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_be098a8d2e5b_52 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_be098a8d2e5b_52 : Cases norm_be098a8d2e5b_52 .aligned .opposed := obligation _ _

/- 《宁德市公筷公勺使用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b89eaf2d3b8a
-/
/- 原文节选　第四条　市商务部门应当会同市场监督管理、卫生健康部门在本规定实施后六个月内，制定公筷公勺使用指引。 -/
def norm_d3f8e51faa1d_4 : Norm := ⟨"市商务部门", "会同市场监督管理、卫生健康部门在本规定实施后六个月内，制定公筷公勺使用指引", .require⟩
theorem cases_d3f8e51faa1d_4 : Cases norm_d3f8e51faa1d_4 .aligned .opposed := obligation _ _

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
-/
/- 原文节选　第五条　本市各级人民政府及有关部门应当通过报纸、广播、电视、网络等媒体开展噪声污染防治法律、法规、规章和知识的宣传教育，增强公众噪声污染防治意识，引导公众依法参与噪声污染防治工作，加强公众对噪声污染防治工作的监督。 -/
def norm_b1ed619d3fc4_5 : Norm := ⟨"本市各级人民政府及有关部门", "通过报纸、广播、电视、网络等媒体开展噪声污染防治法律、法规、规章和知识的宣传教育，增强公众噪声污染防治意识，引导公众依法参与噪声污染防治工作，加强公众对噪声污染防治工作的监督", .require⟩
theorem cases_b1ed619d3fc4_5 : Cases norm_b1ed619d3fc4_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　生态环境主管部门应当会同公安机关等有关部门建立噪声自动监测网络，按规定在市区交通要道、公共场所、人口密集居住区等噪声敏感区域合理设置噪声自动监测点位和监测、显示设施。 -/
def norm_b1ed619d3fc4_7 : Norm := ⟨"生态环境主管部门", "会同公安机关等有关部门建立噪声自动监测网络，按规定在市区交通要道、公共场所、人口密集居住区等噪声敏感区域合理设置噪声自动监测点位和监测、显示设施", .require⟩
theorem cases_b1ed619d3fc4_7 : Cases norm_b1ed619d3fc4_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府生态环境主管部门应当按照有关规定，对实行噪声排污许可管理的企业事业单位和其他生产经营者实行排污许可分类管理。 -/
def norm_b1ed619d3fc4_10 : Norm := ⟨"市人民政府生态环境主管部门", "按照有关规定，对实行噪声排污许可管理的企业事业单位和其他生产经营者实行排污许可分类管理", .require⟩
theorem cases_b1ed619d3fc4_10 : Cases norm_b1ed619d3fc4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　施工单位应当按照规定制定建筑施工污染防治实施方案，采取有效措施，减少振动，降低噪声。 -/
def norm_b1ed619d3fc4_15 : Norm := ⟨"施工单位", "按照规定制定建筑施工污染防治实施方案，采取有效措施，减少振动，降低噪声", .require⟩
theorem cases_b1ed619d3fc4_15 : Cases norm_b1ed619d3fc4_15 .aligned .opposed := obligation _ _

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
-/
/- 原文节选　第九条　住建部门应当根据停车场专项规划和机动车停放需求，会同公安机关交通管理等相关部门，组织编制公共停车场年度建设计划，报本级人民政府批准后实施。 -/
def norm_9fa9361329b2_9 : Norm := ⟨"住建部门", "根据停车场专项规划和机动车停放需求，会同公安机关交通管理等相关部门，组织编制公共停车场年度建设计划，报本级人民政府批准后实施", .require⟩
theorem cases_9fa9361329b2_9 : Cases norm_9fa9361329b2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市城乡规划主管部门应当会同市住建、公安机关交通管理等部门每两年对建筑物停车位配建标准进行评估，并根据评估结果制定或者适时调整建筑物停车位配建标准，报市政府批准后实施。 -/
def norm_9fa9361329b2_11 : Norm := ⟨"市城乡规划主管部门", "会同市住建、公安机关交通管理等部门每两年对建筑物停车位配建标准进行评估，并根据评估结果制定或者适时调整建筑物停车位配建标准，报市政府批准后实施", .require⟩
theorem cases_9fa9361329b2_11 : Cases norm_9fa9361329b2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得将投入使用的停车场改作他用或者停止使用，确需变更的，经县级以上公安机关交通管理部门同意，报原审批部门批准，并由原审批部门将有关情况向社会公布。 -/
def norm_9fa9361329b2_17 : Norm := ⟨"任何单位和个人", "将投入使用的停车场改作他用或者停止使用，确需变更的，经县级以上公安机关交通管理部门同意，报原审批部门批准，并由原审批部门将有关情况向社会公布", .forbid⟩
theorem cases_9fa9361329b2_17 : Cases norm_9fa9361329b2_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　立体停车场经营者应当按照特种设备管理有关规定向安全监督管理部门办理使用登记，取得使用登记证书。 -/
def norm_9fa9361329b2_23 : Norm := ⟨"立体停车场经营者", "按照特种设备管理有关规定向安全监督管理部门办理使用登记，取得使用登记证书", .require⟩
theorem cases_9fa9361329b2_23 : Cases norm_9fa9361329b2_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自施划、撤销路内停车泊位或者设置障碍影响车辆在停车泊位内停放。 -/
def norm_9fa9361329b2_31 : Norm := ⟨"任何单位和个人", "擅自施划、撤销路内停车泊位或者设置障碍影响车辆在停车泊位内停放", .forbid⟩
theorem cases_9fa9361329b2_31 : Cases norm_9fa9361329b2_31 .opposed .aligned := prohibition _ _

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
-/
/- 原文节选　第十四条　城市道路管理部门应当负责保持城市道路、桥梁、隧道及其附属设施完好。 -/
def norm_1afae8ff2aa6_14 : Norm := ⟨"城市道路管理部门", "负责保持城市道路、桥梁、隧道及其附属设施完好", .require⟩
theorem cases_1afae8ff2aa6_14 : Cases norm_1afae8ff2aa6_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　互联网租赁交通工具运营企业应当按照指定地点、数量有序投放车辆，履行车辆停放管理责任，采取电子停车围栏等措施规范停放秩序，及时清理违规停放、存在安全隐患等影响通行或者市容市貌的车辆。 -/
def norm_1afae8ff2aa6_24 : Norm := ⟨"互联网租赁交通工具运营企业", "按照指定地点、数量有序投放车辆，履行车辆停放管理责任，采取电子停车围栏等措施规范停放秩序，及时清理违规停放、存在安全隐患等影响通行或者市容市貌的车辆", .require⟩
theorem cases_1afae8ff2aa6_24 : Cases norm_1afae8ff2aa6_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城市管理主管部门以及相关执法部门应当加强对市容和环境卫生的监督管理工作，综合运用物联网、大数据等现代信息技术。 -/
def norm_1afae8ff2aa6_39 : Norm := ⟨"城市管理主管部门以及相关执法部门", "加强对市容和环境卫生的监督管理工作，综合运用物联网、大数据等现代信息技术", .require⟩
theorem cases_1afae8ff2aa6_39 : Cases norm_1afae8ff2aa6_39 .aligned .opposed := obligation _ _

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
-/
/- 原文节选　第六条　广告协会等行业组织应当加强行业自律，规范行业管理，配合相关部门做好户外广告和招牌设置的管理和服务工作。 -/
def norm_8469af3207e6_6 : Norm := ⟨"广告协会等行业组织", "加强行业自律，规范行业管理，配合相关部门做好户外广告和招牌设置的管理和服务工作", .require⟩
theorem cases_8469af3207e6_6 : Cases norm_8469af3207e6_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市城市管理主管部门应当组织编制户外广告和招牌设置导则，经市人民政府批准后公布实施。 -/
def norm_8469af3207e6_8 : Norm := ⟨"市城市管理主管部门", "组织编制户外广告和招牌设置导则，经市人民政府批准后公布实施", .require⟩
theorem cases_8469af3207e6_8 : Cases norm_8469af3207e6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城市管理主管部门应当将户外广告和招牌设置管理纳入智能化城市管理平台，主动公开户外广告设置专项规划、户外广告和招牌设置导则、相关标准和技术规范等，方便设置人、利害关系人、社会公众查询和监督。 -/
def norm_8469af3207e6_10 : Norm := ⟨"城市管理主管部门", "将户外广告和招牌设置管理纳入智能化城市管理平台，主动公开户外广告设置专项规划、户外广告和招牌设置导则、相关标准和技术规范等，方便设置人、利害关系人、社会公众查询和监督", .require⟩
theorem cases_8469af3207e6_10 : Cases norm_8469af3207e6_10 .aligned .opposed := obligation _ _

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
-/
/- 原文节选　第五条　电动自行车行业协会应当建立健全团体标准和行业自律制度，开展对电动自行车销售的指导、服务工作，引导行业健康发展，协助人民政府有关行政主管部门做好电动自行车的管理工作。 -/
def norm_1663955cf742_5 : Norm := ⟨"电动自行车行业协会", "建立健全团体标准和行业自律制度，开展对电动自行车销售的指导、服务工作，引导行业健康发展，协助人民政府有关行政主管部门做好电动自行车的管理工作", .require⟩
theorem cases_1663955cf742_5 : Cases norm_1663955cf742_5 .aligned .opposed := obligation _ _

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
-/
/- 原文节选　第十九条　本市各级人民政府及有关部门应当主动化解履行职责过程中产生的矛盾纠纷，加强与司法行政部门、人民法院、人民检察院以及仲裁机构的协调联动，主动履职、自行纠错、依法和解或者参与调解，实质性化解争议。 -/
def norm_cc412dd96e5b_19 : Norm := ⟨"本市各级人民政府及有关部门", "主动化解履行职责过程中产生的矛盾纠纷，加强与司法行政部门、人民法院、人民检察院以及仲裁机构的协调联动，主动履职、自行纠错、依法和解或者参与调解，实质性化解争议", .require⟩
theorem cases_cc412dd96e5b_19 : Cases norm_cc412dd96e5b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　本市各级人民政府和平安建设主管机构应当加强社会治安综合治理中心（以下简称“综治中心”）规范化建设，推动各部门依法履职、形成合力，提升矛盾纠纷多元化解法治化水平。 -/
def norm_cc412dd96e5b_20 : Norm := ⟨"本市各级人民政府和平安建设主管机构", "加强社会治安综合治理中心（以下简称“综治中心”）规范化建设，推动各部门依法履职、形成合力，提升矛盾纠纷多元化解法治化水平", .require⟩
theorem cases_cc412dd96e5b_20 : Cases norm_cc412dd96e5b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　司法行政部门和有关行业主管部门应当加强对调解组织和人民调解员的培训、监督和管理，建立健全调解组织和人民调解员名册管理、考评、奖惩、退出等制度。 -/
def norm_cc412dd96e5b_23 : Norm := ⟨"司法行政部门和有关行业主管部门", "加强对调解组织和人民调解员的培训、监督和管理，建立健全调解组织和人民调解员名册管理、考评、奖惩、退出等制度", .require⟩
theorem cases_cc412dd96e5b_23 : Cases norm_cc412dd96e5b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　本市各级人民政府以及有关部门应当建立健全预防化解矛盾纠纷工作人员职业保障机制。 -/
def norm_cc412dd96e5b_24 : Norm := ⟨"本市各级人民政府以及有关部门", "建立健全预防化解矛盾纠纷工作人员职业保障机制", .require⟩
theorem cases_cc412dd96e5b_24 : Cases norm_cc412dd96e5b_24 .aligned .opposed := obligation _ _

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
-/
/- 原文节选　第八条　市人民政府生态环境主管部门应当在本条例实施后一年内会同市有关主管部门和相关县（区）人民政府，编制流域水生态环境保护规划，经市人民政府研究同意，提请市人民代表大会常务委员会审议批准后向社会公开。 -/
def norm_7d4f54d272e5_8 : Norm := ⟨"市人民政府生态环境主管部门", "在本条例实施后一年内会同市有关主管部门和相关县（区）人民政府，编制流域水生态环境保护规划，经市人民政府研究同意，提请市人民代表大会常务委员会审议批准后向社会公开", .require⟩
theorem cases_7d4f54d272e5_8 : Cases norm_7d4f54d272e5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　相关县（区）人民政府应当组织协调有关部门落实流域河道保洁和清淤疏浚责任，改善水域环境。 -/
def norm_7d4f54d272e5_18 : Norm := ⟨"相关县（区）人民政府", "组织协调有关部门落实流域河道保洁和清淤疏浚责任，改善水域环境", .require⟩
theorem cases_7d4f54d272e5_18 : Cases norm_7d4f54d272e5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当采取封山育林、植树造林等措施提高流域植被覆盖率，增强水源涵养能力，防止水土流失。 -/
def norm_7d4f54d272e5_22 : Norm := ⟨"各级人民政府", "采取封山育林、植树造林等措施提高流域植被覆盖率，增强水源涵养能力，防止水土流失", .require⟩
theorem cases_7d4f54d272e5_22 : Cases norm_7d4f54d272e5_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　相关县（区）人民政府应当依法划定畜禽养殖禁养区和可养区。 -/
def norm_7d4f54d272e5_30 : Norm := ⟨"相关县（区）人民政府", "依法划定畜禽养殖禁养区和可养区", .require⟩
theorem cases_7d4f54d272e5_30 : Cases norm_7d4f54d272e5_30 .aligned .opposed := obligation _ _

end LocalLaw.Duty
