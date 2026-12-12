import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_e2c60e2ae236_9 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_e2c60e2ae236_9 : Cases norm_e2c60e2ae236_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　常务委员会应当组织开展立法项目课题研究、论证评估，根据经济社会发展和民主法治建设的需要，科学确定立法项目。 -/
def norm_e2c60e2ae236_13 : Norm := ⟨"常务委员会", "组织开展立法项目课题研究、论证评估，根据经济社会发展和民主法治建设的需要，科学确定立法项目", .require⟩
theorem cases_e2c60e2ae236_13 : Cases norm_e2c60e2ae236_13 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　常务委员会应当加强立法宣传工作，通过召开新闻发布会等形式发布立法信息、介绍情况、回应关切。 -/
def norm_e2c60e2ae236_65 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过召开新闻发布会等形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_e2c60e2ae236_65 : Cases norm_e2c60e2ae236_65 .aligned .opposed := obligation _ _

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
-/
/- 原文节选　第十八条　村（社区）内的单位和个人应当依法承担农村生活垃圾产生者责任，履行生活垃圾源头减量和分类投放义务。 -/
def norm_1e8ce9ade0f5_18 : Norm := ⟨"村（社区）内的单位和个人", "依法承担农村生活垃圾产生者责任，履行生活垃圾源头减量和分类投放义务", .require⟩
theorem cases_1e8ce9ade0f5_18 : Cases norm_1e8ce9ade0f5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　农村生活垃圾处置单位应当执行垃圾处理的技术规范、操作规程和污染控制标准，按照有关规定安装使用监测设备，实时监测污染物排放情况，将污染排放数据实时公开，并与所在地生态环境主管部门的监控设备联网。 -/
def norm_1e8ce9ade0f5_26 : Norm := ⟨"农村生活垃圾处置单位", "执行垃圾处理的技术规范、操作规程和污染控制标准，按照有关规定安装使用监测设备，实时监测污染物排放情况，将污染排放数据实时公开，并与所在地生态环境主管部门的监控设备联网", .require⟩
theorem cases_1e8ce9ade0f5_26 : Cases norm_1e8ce9ade0f5_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当制定相关优惠和激励措施，引导、鼓励社会资本参与农村生活垃圾治理。 -/
def norm_1e8ce9ade0f5_30 : Norm := ⟨"各级人民政府", "制定相关优惠和激励措施，引导、鼓励社会资本参与农村生活垃圾治理", .require⟩
theorem cases_1e8ce9ade0f5_30 : Cases norm_1e8ce9ade0f5_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市环境卫生主管部门应当制定农村生活垃圾清扫、收集、贮存、运输、处置设施和场所建设运行规范。 -/
def norm_1e8ce9ade0f5_31 : Norm := ⟨"市环境卫生主管部门", "制定农村生活垃圾清扫、收集、贮存、运输、处置设施和场所建设运行规范", .require⟩
theorem cases_1e8ce9ade0f5_31 : Cases norm_1e8ce9ade0f5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当建立考核机制，将农村生活垃圾治理工作纳入政府及相关部门目标责任制考核内容。 -/
def norm_1e8ce9ade0f5_33 : Norm := ⟨"各级人民政府", "建立考核机制，将农村生活垃圾治理工作纳入政府及相关部门目标责任制考核内容", .require⟩
theorem cases_1e8ce9ade0f5_33 : Cases norm_1e8ce9ade0f5_33 .aligned .opposed := obligation _ _

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
-/
/- 原文节选　第十一条　古桂花树主管部门应当与养护责任人签订责任书，制订古桂花树日常养护方案，对养护责任人无偿提供养护知识培训和技术指导。 -/
def norm_1d395759dc42_11 : Norm := ⟨"古桂花树主管部门", "与养护责任人签订责任书，制订古桂花树日常养护方案，对养护责任人无偿提供养护知识培训和技术指导", .require⟩
theorem cases_1d395759dc42_11 : Cases norm_1d395759dc42_11 .aligned .opposed := obligation _ _

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
-/
/- 原文节选　第十三条　市人民政府应当建立古民居保护名录制度。 -/
def norm_d2cb3a6c9dc7_13 : Norm := ⟨"市人民政府", "建立古民居保护名录制度", .require⟩
theorem cases_d2cb3a6c9dc7_13 : Cases norm_d2cb3a6c9dc7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府文物行政主管部门应当建立古民居保护管理信息系统，对古民居保护利用实施动态管理。 -/
def norm_d2cb3a6c9dc7_17 : Norm := ⟨"市人民政府文物行政主管部门", "建立古民居保护管理信息系统，对古民居保护利用实施动态管理", .require⟩
theorem cases_d2cb3a6c9dc7_17 : Cases norm_d2cb3a6c9dc7_17 .aligned .opposed := obligation _ _

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
-/
/- 原文节选　第十条　市人民政府国土资源行政主管部门应当根据地热资源的普查情况，组织编制全市地热资源保护利用规划，经市人民政府批准后公布实施。 -/
def norm_78057e6cea68_10 : Norm := ⟨"市人民政府国土资源行政主管部门", "根据地热资源的普查情况，组织编制全市地热资源保护利用规划，经市人民政府批准后公布实施", .require⟩
theorem cases_78057e6cea68_10 : Cases norm_78057e6cea68_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得擅自修改、变更或者拒不执行已批准的地热资源保护利用规划。 -/
def norm_78057e6cea68_11 : Norm := ⟨"任何单位和个人", "擅自修改、变更或者拒不执行已批准的地热资源保护利用规划", .forbid⟩
theorem cases_78057e6cea68_11 : Cases norm_78057e6cea68_11 .opposed .aligned := prohibition _ _

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
-/
/- 原文节选　第二十条　林业主管部门应当对受保护的山体统一设立保护界桩和标志牌，标明山体名称、保护线、保护单位及投诉举报电话等。 -/
def norm_a8a6ce332521_20 : Norm := ⟨"林业主管部门", "对受保护的山体统一设立保护界桩和标志牌，标明山体名称、保护线、保护单位及投诉举报电话等", .require⟩
theorem cases_a8a6ce332521_20 : Cases norm_a8a6ce332521_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　林业主管部门应当会同国土资源、城乡规划、环境保护等主管部门调查认定破损山体和山体修复治理责任人。 -/
def norm_a8a6ce332521_27 : Norm := ⟨"林业主管部门", "会同国土资源、城乡规划、环境保护等主管部门调查认定破损山体和山体修复治理责任人", .require⟩
theorem cases_a8a6ce332521_27 : Cases norm_a8a6ce332521_27 .aligned .opposed := obligation _ _

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
-/
/- 原文节选　第十五条　任何单位和个人不得在城市树木、地面、建筑物、构筑物和其他公共设施上刻画、涂写。 -/
def norm_750efd66a66d_15 : Norm := ⟨"任何单位和个人", "在城市树木、地面、建筑物、构筑物和其他公共设施上刻画、涂写", .forbid⟩
theorem cases_750efd66a66d_15 : Cases norm_750efd66a66d_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_750efd66a66d_21 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_750efd66a66d_21 : Cases norm_750efd66a66d_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　任何单位和个人不得损坏城市树木花草和绿化设施。 -/
def norm_750efd66a66d_22 : Norm := ⟨"任何单位和个人", "损坏城市树木花草和绿化设施", .forbid⟩
theorem cases_750efd66a66d_22 : Cases norm_750efd66a66d_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得从事违法建设活动。 -/
def norm_750efd66a66d_28 : Norm := ⟨"任何单位和个人", "从事违法建设活动", .forbid⟩
theorem cases_750efd66a66d_28 : Cases norm_750efd66a66d_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　互联网租赁自行车运营企业应当按照市、县（市、区）人民政府确定的运营配额投放符合国家相关技术标准的车辆，并加强车辆管理，配备巡查人员，在城市管理执法部门规定的时间内清理随意停放、丢弃或者不能正常使用的车辆，保障运营车辆安全清洁、规范停放。 -/
def norm_750efd66a66d_33 : Norm := ⟨"互联网租赁自行车运营企业", "按照市、县（市、区）人民政府确定的运营配额投放符合国家相关技术标准的车辆，并加强车辆管理，配备巡查人员，在城市管理执法部门规定的时间内清理随意停放、丢弃或者不能正常使用的车辆，保障运营车辆安全清洁、规范停放", .require⟩
theorem cases_750efd66a66d_33 : Cases norm_750efd66a66d_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_750efd66a66d_34 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_750efd66a66d_34 : Cases norm_750efd66a66d_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　生态环境部门应当会同有关单位，在机关、医院、学校、住宅等噪声敏感建筑物集中区域和广场、公园等公共场所，合理设置噪声自动监测和显示设施，监测区域声环境质量，公布区域噪声最高限值。 -/
def norm_750efd66a66d_35 : Norm := ⟨"生态环境部门", "会同有关单位，在机关、医院、学校、住宅等噪声敏感建筑物集中区域和广场、公园等公共场所，合理设置噪声自动监测和显示设施，监测区域声环境质量，公布区域噪声最高限值", .require⟩
theorem cases_750efd66a66d_35 : Cases norm_750efd66a66d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　任何单位和个人不得在城市道路、公园、广场等公共区域，以及住宅小区业主共有区域搭建灵棚、摆设花圈挽幛、吹奏丧事鼓乐、抛撒和焚烧冥纸等丧葬祭奠物品。 -/
def norm_750efd66a66d_36 : Norm := ⟨"任何单位和个人", "在城市道路、公园、广场等公共区域，以及住宅小区业主共有区域搭建灵棚、摆设花圈挽幛、吹奏丧事鼓乐、抛撒和焚烧冥纸等丧葬祭奠物品", .forbid⟩
theorem cases_750efd66a66d_36 : Cases norm_750efd66a66d_36 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　任何单位和个人不得在城市建成区饲养鸡、鸭、鹅、兔、羊、猪、食用鸽等家畜家禽，因教学、科研等特殊需要饲养的，依照有关规定执行。 -/
def norm_750efd66a66d_37 : Norm := ⟨"任何单位和个人", "在城市建成区饲养鸡、鸭、鹅、兔、羊、猪、食用鸽等家畜家禽，因教学、科研等特殊需要饲养的，依照有关规定执行", .forbid⟩
theorem cases_750efd66a66d_37 : Cases norm_750efd66a66d_37 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　城市管理相关单位应当建立健全信息互通、资源共享、协调联动和案件移送机制，相互配合做好城市管理综合执法工作。 -/
def norm_750efd66a66d_41 : Norm := ⟨"城市管理相关单位", "建立健全信息互通、资源共享、协调联动和案件移送机制，相互配合做好城市管理综合执法工作", .require⟩
theorem cases_750efd66a66d_41 : Cases norm_750efd66a66d_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　城市管理相关单位应当建立健全城市管理行政执法和司法衔接机制，完善与公安机关、检察机关、审判机关信息共享、案情通报、案件移送等制度，依法处理妨碍城市管理执法和暴力抗法行为，加大城市管理执法行政处罚决定的行政和司法强制执行力度。 -/
def norm_750efd66a66d_43 : Norm := ⟨"城市管理相关单位", "建立健全城市管理行政执法和司法衔接机制，完善与公安机关、检察机关、审判机关信息共享、案情通报、案件移送等制度，依法处理妨碍城市管理执法和暴力抗法行为，加大城市管理执法行政处罚决定的行政和司法强制执行力度", .require⟩
theorem cases_750efd66a66d_43 : Cases norm_750efd66a66d_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　城市管理执法人员应当严格、规范、公正、文明执法，尊重和保护当事人合法权益。 -/
def norm_750efd66a66d_45 : Norm := ⟨"城市管理执法人员", "严格、规范、公正、文明执法，尊重和保护当事人合法权益", .require⟩
theorem cases_750efd66a66d_45 : Cases norm_750efd66a66d_45 .aligned .opposed := obligation _ _

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
-/
/- 原文节选　第七条　公民应当牢固树立中国特色社会主义共同理想，践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德。 -/
def norm_fadb820f5d6d_7 : Norm := ⟨"公民", "牢固树立中国特色社会主义共同理想，践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德", .require⟩
theorem cases_fadb820f5d6d_7 : Cases norm_fadb820f5d6d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当文明就医，遵守诊疗制度和医疗卫生服务秩序，尊重医疗卫生人员，配合开展诊疗活动，依法解决医疗纠纷，不威胁、辱骂、伤害医疗卫生人员和在医疗场所聚众滋事。 -/
def norm_fadb820f5d6d_16 : Norm := ⟨"公民", "文明就医，遵守诊疗制度和医疗卫生服务秩序，尊重医疗卫生人员，配合开展诊疗活动，依法解决医疗纠纷，不威胁、辱骂、伤害医疗卫生人员和在医疗场所聚众滋事", .require⟩
theorem cases_fadb820f5d6d_16 : Cases norm_fadb820f5d6d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公民应当文明上网，理性表达，抵制网络谣言，不编造和传播虚假、暴力、低俗、淫秽等违法信息，不利用网络进行赌博、诈骗，不侵害他人名誉、隐私、知识产权等合法权益。 -/
def norm_fadb820f5d6d_17 : Norm := ⟨"公民", "文明上网，理性表达，抵制网络谣言，不编造和传播虚假、暴力、低俗、淫秽等违法信息，不利用网络进行赌博、诈骗，不侵害他人名誉、隐私、知识产权等合法权益", .require⟩
theorem cases_fadb820f5d6d_17 : Cases norm_fadb820f5d6d_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　学校应当推进文明校园建设，开展文明行为教育和实践活动，树立良好师德师风，提升学生文明素养，营造文明风气。 -/
def norm_fadb820f5d6d_39 : Norm := ⟨"学校", "推进文明校园建设，开展文明行为教育和实践活动，树立良好师德师风，提升学生文明素养，营造文明风气", .require⟩
theorem cases_fadb820f5d6d_39 : Cases norm_fadb820f5d6d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　居（村）民委员会应当将文明行为规范纳入居民公约、村规民约，建立完善居（村）民议事制度，开展民间风气评议，弘扬时代新风，遏制不文明行为。 -/
def norm_fadb820f5d6d_40 : Norm := ⟨"居（村）民委员会", "将文明行为规范纳入居民公约、村规民约，建立完善居（村）民议事制度，开展民间风气评议，弘扬时代新风，遏制不文明行为", .require⟩
theorem cases_fadb820f5d6d_40 : Cases norm_fadb820f5d6d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　服务性行业窗口单位应当制定文明服务规范，创新服务理念，规范服务标准，优化服务环境，提供便捷高效优质服务，发挥文明服务示范作用。 -/
def norm_fadb820f5d6d_41 : Norm := ⟨"服务性行业窗口单位", "制定文明服务规范，创新服务理念，规范服务标准，优化服务环境，提供便捷高效优质服务，发挥文明服务示范作用", .require⟩
theorem cases_fadb820f5d6d_41 : Cases norm_fadb820f5d6d_41 .aligned .opposed := obligation _ _

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
-/
/- 原文节选　第二十七条　市人民政府应当对市中心城区滨水、临山区域开发强度和建筑物退让水体蓝线的距离等作出控制要求，并监督建设项目严格按照相关要求实施，保证视线通廊的开敞性，彰显自然山水风貌。 -/
def norm_a89886fb643f_27 : Norm := ⟨"市人民政府", "对市中心城区滨水、临山区域开发强度和建筑物退让水体蓝线的距离等作出控制要求，并监督建设项目严格按照相关要求实施，保证视线通廊的开敞性，彰显自然山水风貌", .require⟩
theorem cases_a89886fb643f_27 : Cases norm_a89886fb643f_27 .aligned .opposed := obligation _ _

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
-/
/- 原文节选　第九条　市人民政府应当组织生态环境、水行政等主管部门和流域县（市）人民政府，编制陆水流域综合规划，征求有关流域管理机构意见后，向社会公布实施。 -/
def norm_4f9ed77475b2_9 : Norm := ⟨"市人民政府", "组织生态环境、水行政等主管部门和流域县（市）人民政府，编制陆水流域综合规划，征求有关流域管理机构意见后，向社会公布实施", .require⟩
theorem cases_4f9ed77475b2_9 : Cases norm_4f9ed77475b2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　流域县（市）人民政府应当根据陆水流域综合规划组织编制区域综合规划，向社会公布实施，并报市人民政府备案。 -/
def norm_4f9ed77475b2_10 : Norm := ⟨"流域县（市）人民政府", "根据陆水流域综合规划组织编制区域综合规划，向社会公布实施，并报市人民政府备案", .require⟩
theorem cases_4f9ed77475b2_10 : Cases norm_4f9ed77475b2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　陆水流域综合规划和区域综合规划编制机关应当定期对规划实施情况进行评估，听取公众意见，向同级人民代表大会常务委员会提出评估报告，并附具征求意见的情况。 -/
def norm_4f9ed77475b2_12 : Norm := ⟨"陆水流域综合规划和区域综合规划编制机关", "定期对规划实施情况进行评估，听取公众意见，向同级人民代表大会常务委员会提出评估报告，并附具征求意见的情况", .require⟩
theorem cases_4f9ed77475b2_12 : Cases norm_4f9ed77475b2_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当制定陆水流域产业准入负面清单，并向社会公布。 -/
def norm_4f9ed77475b2_13 : Norm := ⟨"市人民政府", "制定陆水流域产业准入负面清单，并向社会公布", .require⟩
theorem cases_4f9ed77475b2_13 : Cases norm_4f9ed77475b2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府水行政主管部门应当会同生态环境、发展改革、自然资源和规划、农业农村等主管部门，依法制定陆水流域水量分配方案，征求有关流域管理机构和流域县（市）人民政府意见后，报市人民政府批准实施。 -/
def norm_4f9ed77475b2_15 : Norm := ⟨"市人民政府水行政主管部门", "会同生态环境、发展改革、自然资源和规划、农业农村等主管部门，依法制定陆水流域水量分配方案，征求有关流域管理机构和流域县（市）人民政府意见后，报市人民政府批准实施", .require⟩
theorem cases_4f9ed77475b2_15 : Cases norm_4f9ed77475b2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当组织水行政、应急管理、生态环境等主管部门并会同陆水试验枢纽管理机构，编制陆水流域水量调度应急预案，征求流域县（市）人民政府意见后实施。 -/
def norm_4f9ed77475b2_17 : Norm := ⟨"市人民政府", "组织水行政、应急管理、生态环境等主管部门并会同陆水试验枢纽管理机构，编制陆水流域水量调度应急预案，征求流域县（市）人民政府意见后实施", .require⟩
theorem cases_4f9ed77475b2_17 : Cases norm_4f9ed77475b2_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　流域县（市）人民政府应当组织水行政、自然资源和规划、交通运输等主管部门，依法划定本行政区域陆水流域河道管理范围，设立界桩和公告牌，并报市人民政府水行政主管部门备案。 -/
def norm_4f9ed77475b2_19 : Norm := ⟨"流域县（市）人民政府", "组织水行政、自然资源和规划、交通运输等主管部门，依法划定本行政区域陆水流域河道管理范围，设立界桩和公告牌，并报市人民政府水行政主管部门备案", .require⟩
theorem cases_4f9ed77475b2_19 : Cases norm_4f9ed77475b2_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府生态环境主管部门应当按照国家、省的有关规定，划定陆水流域水功能区，报市人民政府批准后，向社会公布并实施。 -/
def norm_4f9ed77475b2_23 : Norm := ⟨"市人民政府生态环境主管部门", "按照国家、省的有关规定，划定陆水流域水功能区，报市人民政府批准后，向社会公布并实施", .require⟩
theorem cases_4f9ed77475b2_23 : Cases norm_4f9ed77475b2_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府生态环境主管部门应当会同水行政主管部门在流域县（市）交界处、主要支流入河口设置地表水环境质量监测断面，确定监测断面水体水环境质量标准，定期监测并发布监测信息。 -/
def norm_4f9ed77475b2_24 : Norm := ⟨"市人民政府生态环境主管部门", "会同水行政主管部门在流域县（市）交界处、主要支流入河口设置地表水环境质量监测断面，确定监测断面水体水环境质量标准，定期监测并发布监测信息", .require⟩
theorem cases_4f9ed77475b2_24 : Cases norm_4f9ed77475b2_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府应当建立陆水流域生态保护补偿机制，制定陆水流域生态保护补偿办法，对因承担生态保护责任而使经济社会发展受到限制的区域予以补偿。 -/
def norm_4f9ed77475b2_47 : Norm := ⟨"市人民政府", "建立陆水流域生态保护补偿机制，制定陆水流域生态保护补偿办法，对因承担生态保护责任而使经济社会发展受到限制的区域予以补偿", .require⟩
theorem cases_4f9ed77475b2_47 : Cases norm_4f9ed77475b2_47 .aligned .opposed := obligation _ _

end LocalLaw.Duty
