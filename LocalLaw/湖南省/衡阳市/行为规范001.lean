import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
-/
/- 原文节选　第六条　市人民政府自然资源和规划部门应当根据本市国土空间总体规划和其他有关规划，组织编制滨水区域总体规划。 -/
def norm_0208da6facf8_6 : Norm := ⟨"市人民政府自然资源和规划部门", "根据本市国土空间总体规划和其他有关规划，组织编制滨水区域总体规划", .require⟩
theorem cases_0208da6facf8_6 : Cases norm_0208da6facf8_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府自然资源和规划部门应当向社会公布滨水区域风光带控制区、建设控制区的具体界线，并设立统一的界线标志。 -/
def norm_0208da6facf8_8 : Norm := ⟨"市人民政府自然资源和规划部门", "向社会公布滨水区域风光带控制区、建设控制区的具体界线，并设立统一的界线标志", .require⟩
theorem cases_0208da6facf8_8 : Cases norm_0208da6facf8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当建立监督考评机制，对滨水区域总体规划的制定、修改、实施情况进行监督检查，并每年向市人民代表大会常务委员会报告滨水区域总体规划实施情况，接受监督。 -/
def norm_0208da6facf8_14 : Norm := ⟨"市人民政府", "建立监督考评机制，对滨水区域总体规划的制定、修改、实施情况进行监督检查，并每年向市人民代表大会常务委员会报告滨水区域总体规划实施情况，接受监督", .require⟩
theorem cases_0208da6facf8_14 : Cases norm_0208da6facf8_14 .aligned .opposed := obligation _ _

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强立法工作组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用，注重提高立法质量。 -/
def norm_1085f4ddfce7_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强立法工作组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用，注重提高立法质量", .require⟩
theorem cases_1085f4ddfce7_6 : Cases norm_1085f4ddfce7_6 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　常务委员会应当根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。 -/
def norm_1085f4ddfce7_42 : Norm := ⟨"常务委员会", "根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见", .require⟩
theorem cases_1085f4ddfce7_42 : Cases norm_1085f4ddfce7_42 .aligned .opposed := obligation _ _

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
-/
/- 原文节选　第十二条　市人民政府应当根据本规定制定实施细则，包含犬只免疫和登记流程、犬只经营管理、犬只留检流程、违法养犬举报处置流程、大型犬标准、禁养犬名录等内容。 -/
def norm_92fda7f46466_12 : Norm := ⟨"市人民政府", "根据本规定制定实施细则，包含犬只免疫和登记流程、犬只经营管理、犬只留检流程、违法养犬举报处置流程、大型犬标准、禁养犬名录等内容", .require⟩
theorem cases_92fda7f46466_12 : Cases norm_92fda7f46466_12 .aligned .opposed := obligation _ _

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
-/
/- 原文节选　第十条　各级人民政府应当建立露天焚烧秸秆举报制度，鼓励对露天焚烧秸秆的行为进行举报。 -/
def norm_d9b303518fd9_10 : Norm := ⟨"各级人民政府", "建立露天焚烧秸秆举报制度，鼓励对露天焚烧秸秆的行为进行举报", .require⟩
theorem cases_d9b303518fd9_10 : Cases norm_d9b303518fd9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当根据国土空间规划和村庄规划合理布局、建设秸秆收贮点（站），开展秸秆收集、贮存服务。 -/
def norm_d9b303518fd9_13 : Norm := ⟨"各级人民政府", "根据国土空间规划和村庄规划合理布局、建设秸秆收贮点（站），开展秸秆收集、贮存服务", .require⟩
theorem cases_d9b303518fd9_13 : Cases norm_d9b303518fd9_13 .aligned .opposed := obligation _ _

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
-/
/- 原文节选　第八条　乡（镇）人民政府应当组织编制多规合一的村庄规划，统筹安排宅基地用地。 -/
def norm_200235256754_8 : Norm := ⟨"乡（镇）人民政府", "组织编制多规合一的村庄规划，统筹安排宅基地用地", .require⟩
theorem cases_200235256754_8 : Cases norm_200235256754_8 .aligned .opposed := obligation _ _

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
-/
/- 原文节选　第四条　衡阳市人民政府应当统筹规划、科学指导南岳区建立、健全综合管理体制，加强对南岳区综合管理工作的领导和监督。 -/
def norm_9713ae27cae4_4 : Norm := ⟨"衡阳市人民政府", "统筹规划、科学指导南岳区建立、健全综合管理体制，加强对南岳区综合管理工作的领导和监督", .require⟩
theorem cases_9713ae27cae4_4 : Cases norm_9713ae27cae4_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　南岳区人民政府应当加强道路交通秩序管理，保障辖区内道路交通安全、畅通。 -/
def norm_9713ae27cae4_10 : Norm := ⟨"南岳区人民政府", "加强道路交通秩序管理，保障辖区内道路交通安全、畅通", .require⟩
theorem cases_9713ae27cae4_10 : Cases norm_9713ae27cae4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　南岳区人民政府应当对兴隆水库、大禾田水库等集中供水饮用水水源、溪流严格保护，按照划定的一级保护区、二级保护区设立界碑和警示标志，并向社会公布。 -/
def norm_9713ae27cae4_18 : Norm := ⟨"南岳区人民政府", "对兴隆水库、大禾田水库等集中供水饮用水水源、溪流严格保护，按照划定的一级保护区、二级保护区设立界碑和警示标志，并向社会公布", .require⟩
theorem cases_9713ae27cae4_18 : Cases norm_9713ae27cae4_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自在景观单元、宗教活动场所、城市绿化带等公共区域攀折、刻划、损毁树木或者损坏绿地、采摘花朵和果实。 -/
def norm_9713ae27cae4_23 : Norm := ⟨"任何单位和个人", "擅自在景观单元、宗教活动场所、城市绿化带等公共区域攀折、刻划、损毁树木或者损坏绿地、采摘花朵和果实", .forbid⟩
theorem cases_9713ae27cae4_23 : Cases norm_9713ae27cae4_23 .opposed .aligned := prohibition _ _

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
-/
/- 原文节选　第七条　市人民政府应当组织住房和城乡建设、自然资源和规划、文化文物等部门，根据国土空间总体规划，编制历史文化名城保护规划。 -/
def norm_691de0cbc7a1_7 : Norm := ⟨"市人民政府", "组织住房和城乡建设、自然资源和规划、文化文物等部门，根据国土空间总体规划，编制历史文化名城保护规划", .require⟩
theorem cases_691de0cbc7a1_7 : Cases norm_691de0cbc7a1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府住房和城乡建设主管部门应当建立历史文化名城保护管理系统，对纳入保护名录的保护对象建立保护档案和相关数据库，记载保护对象历史、权属、测绘数据、利用情况、相关研究成果等信息，为单位和个人查阅信息、共享研究成果、开展保护利用提供便利。 -/
def norm_691de0cbc7a1_14 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "建立历史文化名城保护管理系统，对纳入保护名录的保护对象建立保护档案和相关数据库，记载保护对象历史、权属、测绘数据、利用情况、相关研究成果等信息，为单位和个人查阅信息、共享研究成果、开展保护利用提供便利", .require⟩
theorem cases_691de0cbc7a1_14 : Cases norm_691de0cbc7a1_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当建立历史文化名城保护补偿制度，对单位和个人因历史文化名城保护而受到的合法权益损失给予补偿。 -/
def norm_691de0cbc7a1_24 : Norm := ⟨"市人民政府", "建立历史文化名城保护补偿制度，对单位和个人因历史文化名城保护而受到的合法权益损失给予补偿", .require⟩
theorem cases_691de0cbc7a1_24 : Cases norm_691de0cbc7a1_24 .aligned .opposed := obligation _ _

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
-/
/- 原文节选　第十二条　市城市管理部门应当会同住房和城乡建设、城乡规划、环境保护、交通运输、工商、卫生计生等部门，制定本市的城市容貌标准，经市人民政府批准后公布，在本条例适用的区域内实施。 -/
def norm_756c57fa6d76_12 : Norm := ⟨"市城市管理部门", "会同住房和城乡建设、城乡规划、环境保护、交通运输、工商、卫生计生等部门，制定本市的城市容貌标准，经市人民政府批准后公布，在本条例适用的区域内实施", .require⟩
theorem cases_756c57fa6d76_12 : Cases norm_756c57fa6d76_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　临街和广场周边的店铺经营者不得超出门窗、外墙进行店外经营、作业或者展示、堆放、晾晒物品。 -/
def norm_756c57fa6d76_16 : Norm := ⟨"临街和广场周边的店铺经营者", "超出门窗、外墙进行店外经营、作业或者展示、堆放、晾晒物品", .forbid⟩
theorem cases_756c57fa6d76_16 : Cases norm_756c57fa6d76_16 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　城市管理部门和公安机关交通管理部门应当合理施划公共停车泊位。 -/
def norm_756c57fa6d76_18 : Norm := ⟨"城市管理部门和公安机关交通管理部门", "合理施划公共停车泊位", .require⟩
theorem cases_756c57fa6d76_18 : Cases norm_756c57fa6d76_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　餐饮经营者及其他集中产生餐厨垃圾的单位应当委托具有资质的企业统一收集、运输和处置餐厨垃圾。 -/
def norm_756c57fa6d76_34 : Norm := ⟨"餐饮经营者及其他集中产生餐厨垃圾的单位", "委托具有资质的企业统一收集、运输和处置餐厨垃圾", .require⟩
theorem cases_756c57fa6d76_34 : Cases norm_756c57fa6d76_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市管理部门应当依照法定程序、权限开展执法活动，保障当事人依法享有的陈述、申辩等法定权利。 -/
def norm_756c57fa6d76_37 : Norm := ⟨"城市管理部门", "依照法定程序、权限开展执法活动，保障当事人依法享有的陈述、申辩等法定权利", .require⟩
theorem cases_756c57fa6d76_37 : Cases norm_756c57fa6d76_37 .aligned .opposed := obligation _ _

/- 《衡阳市城市道路挖掘施工管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf
-/
/- 原文节选　第五条　城市道路挖掘建设单位应当保障施工资金，避免延长工期。 -/
def norm_29b665f23472_5 : Norm := ⟨"城市道路挖掘建设单位", "保障施工资金，避免延长工期", .require⟩
theorem cases_29b665f23472_5 : Cases norm_29b665f23472_5 .aligned .opposed := obligation _ _

/- 《衡阳市慈善促进若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc
-/
/- 原文节选　第五条　市人民政府应当建立慈善激励制度，对在慈善事业发展中做出突出贡献、社会影响较大的自然人、法人、非法人组织、慈善项目和慈善信托等给予褒扬。 -/
def norm_972c0a77ac30_5 : Norm := ⟨"市人民政府", "建立慈善激励制度，对在慈善事业发展中做出突出贡献、社会影响较大的自然人、法人、非法人组织、慈善项目和慈善信托等给予褒扬", .require⟩
theorem cases_972c0a77ac30_5 : Cases norm_972c0a77ac30_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　慈善组织应当依法建立健全内部治理结构，完善决策、执行、监督制度和议事规则。 -/
def norm_972c0a77ac30_8 : Norm := ⟨"慈善组织", "依法建立健全内部治理结构，完善决策、执行、监督制度和议事规则", .require⟩
theorem cases_972c0a77ac30_8 : Cases norm_972c0a77ac30_8 .aligned .opposed := obligation _ _

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
-/
/- 原文节选　第五条　建设单位应当将扬尘污染防治费用列入工程造价，在招标文件中要求投标人制定施工现场扬尘污染防治方案，在施工承包合同中明确施工单位扬尘污染防治责任并督促落实。 -/
def norm_0fa6217eeb6c_5 : Norm := ⟨"建设单位", "将扬尘污染防治费用列入工程造价，在招标文件中要求投标人制定施工现场扬尘污染防治方案，在施工承包合同中明确施工单位扬尘污染防治责任并督促落实", .require⟩
theorem cases_0fa6217eeb6c_5 : Cases norm_0fa6217eeb6c_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　施工单位应当制定施工现场扬尘污染防治实施方案，落实扬尘污染防治措施，在施工工地围挡外围公示扬尘污染防治措施、负责人、扬尘污染监督管理主管部门、举报方式等信息，接受社会监督。 -/
def norm_0fa6217eeb6c_6 : Norm := ⟨"施工单位", "制定施工现场扬尘污染防治实施方案，落实扬尘污染防治措施，在施工工地围挡外围公示扬尘污染防治措施、负责人、扬尘污染监督管理主管部门、举报方式等信息，接受社会监督", .require⟩
theorem cases_0fa6217eeb6c_6 : Cases norm_0fa6217eeb6c_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　矿山企业应当实施分区作业，采取密闭、围挡、遮盖、清扫、洒水等措施，采用先进工艺，防止扬尘污染，同时进行生态修复。 -/
def norm_0fa6217eeb6c_15 : Norm := ⟨"矿山企业", "实施分区作业，采取密闭、围挡、遮盖、清扫、洒水等措施，采用先进工艺，防止扬尘污染，同时进行生态修复", .require⟩
theorem cases_0fa6217eeb6c_15 : Cases norm_0fa6217eeb6c_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　负有扬尘污染防治监督管理职责的部门应当依法及时公开扬尘污染违法信息及处理结果，为公众参与和监督扬尘污染防治提供便利。 -/
def norm_0fa6217eeb6c_22 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "依法及时公开扬尘污染违法信息及处理结果，为公众参与和监督扬尘污染防治提供便利", .require⟩
theorem cases_0fa6217eeb6c_22 : Cases norm_0fa6217eeb6c_22 .aligned .opposed := obligation _ _

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
-/
/- 原文节选　第七条　公民应当热爱祖国，践行社会主义核心价值观，传承中华民族传统美德，积极参与社会公德、职业道德、家庭美德和个人品德建设，树立文明新风，弘扬社会正气。 -/
def norm_5c08062ae83b_7 : Norm := ⟨"公民", "热爱祖国，践行社会主义核心价值观，传承中华民族传统美德，积极参与社会公德、职业道德、家庭美德和个人品德建设，树立文明新风，弘扬社会正气", .require⟩
theorem cases_5c08062ae83b_7 : Cases norm_5c08062ae83b_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　有关部门和单位应当按照各自职责做好见义勇为人员及其家庭的确认、奖励、保护、优抚、救助等权益保障工作。 -/
def norm_5c08062ae83b_25 : Norm := ⟨"有关部门和单位", "按照各自职责做好见义勇为人员及其家庭的确认、奖励、保护、优抚、救助等权益保障工作", .require⟩
theorem cases_5c08062ae83b_25 : Cases norm_5c08062ae83b_25 .aligned .opposed := obligation _ _

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
-/
/- 原文节选　第二十条　市人民政府城市管理主管部门应当会同公安机关交通管理部门制定道路临时停车泊位编码规则，对停车泊位进行统一编码管理。 -/
def norm_6354d1eb0403_20 : Norm := ⟨"市人民政府城市管理主管部门", "会同公安机关交通管理部门制定道路临时停车泊位编码规则，对停车泊位进行统一编码管理", .require⟩
theorem cases_6354d1eb0403_20 : Cases norm_6354d1eb0403_20 .aligned .opposed := obligation _ _

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
-/
/- 原文节选　第六条　公民应当积极参与爱国卫生活动，自觉维护公共环境卫生。 -/
def norm_5f325bef89f7_6 : Norm := ⟨"公民", "积极参与爱国卫生活动，自觉维护公共环境卫生", .require⟩
theorem cases_5f325bef89f7_6 : Cases norm_5f325bef89f7_6 .aligned .opposed := obligation _ _

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
-/
/- 原文节选　第八条　村（居）民委员会应当配合违法建设的防控与查处，发现违法建设后及时劝阻，并向查处部门、乡（镇）人民政府或者街道办事处报告。 -/
def norm_bb257f50462f_8 : Norm := ⟨"村（居）民委员会", "配合违法建设的防控与查处，发现违法建设后及时劝阻，并向查处部门、乡（镇）人民政府或者街道办事处报告", .require⟩
theorem cases_bb257f50462f_8 : Cases norm_bb257f50462f_8 .aligned .opposed := obligation _ _

end LocalLaw.Duty
