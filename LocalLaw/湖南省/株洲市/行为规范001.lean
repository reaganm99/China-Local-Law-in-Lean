import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
-/
/- 原文节选　第七条　市人民代表大会常务委员会应当根据实际需要设立基层立法联系点、地方立法研究中心，聘请立法咨询专家，深入听取基层群众、专家学者和有关方面对地方性法规草案和立法工作的意见。 -/
def norm_ed2baa808c77_7 : Norm := ⟨"市人民代表大会常务委员会", "根据实际需要设立基层立法联系点、地方立法研究中心，聘请立法咨询专家，深入听取基层群众、专家学者和有关方面对地方性法规草案和立法工作的意见", .require⟩
theorem cases_ed2baa808c77_7 : Cases norm_ed2baa808c77_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　常务委员会立法工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。 -/
def norm_ed2baa808c77_34 : Norm := ⟨"常务委员会立法工作机构", "将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见", .require⟩
theorem cases_ed2baa808c77_34 : Cases norm_ed2baa808c77_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民代表大会及其常务委员会应当根据需要适时修改或者废止有关地方性法规。 -/
def norm_ed2baa808c77_42 : Norm := ⟨"市人民代表大会及其常务委员会", "根据需要适时修改或者废止有关地方性法规", .require⟩
theorem cases_ed2baa808c77_42 : Cases norm_ed2baa808c77_42 .aligned .opposed := obligation _ _

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
-/
/- 原文节选　第六条　市公安机关应当会同市自然资源和规划、发展和改革、数据管理、城市管理、交通运输、市场监管、住房和城乡建设、水行政、应急管理等主管部门编制市区公共安全视频图像信息系统建设规划，报市人民政府批准后组织实施。 -/
def norm_47f443314003_6 : Norm := ⟨"市公安机关", "会同市自然资源和规划、发展和改革、数据管理、城市管理、交通运输、市场监管、住房和城乡建设、水行政、应急管理等主管部门编制市区公共安全视频图像信息系统建设规划，报市人民政府批准后组织实施", .require⟩
theorem cases_47f443314003_6 : Cases norm_47f443314003_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　信息共享平台的管理部门应当会同公安机关按照法律、法规和安全保密管理规定，对共享视频图像信息进行脱敏、脱密处理，保障信息共享安全可控。 -/
def norm_47f443314003_13 : Norm := ⟨"信息共享平台的管理部门", "会同公安机关按照法律、法规和安全保密管理规定，对共享视频图像信息进行脱敏、脱密处理，保障信息共享安全可控", .require⟩
theorem cases_47f443314003_13 : Cases norm_47f443314003_13 .aligned .opposed := obligation _ _

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
-/
/- 原文节选　第十一条　乡（镇）人民政府应当公开村庄建设审批权限和办事流程，实行审批手续集中办理。 -/
def norm_ae0edef0af31_11 : Norm := ⟨"乡（镇）人民政府", "公开村庄建设审批权限和办事流程，实行审批手续集中办理", .require⟩
theorem cases_ae0edef0af31_11 : Cases norm_ae0edef0af31_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　乡（镇）人民政府应当建立健全日常巡查制度，收集村庄建设信息，资源与环境、公共设施等保护信息，做好处置工作，从源头上预防和减少村庄规划建设违法行为。 -/
def norm_ae0edef0af31_16 : Norm := ⟨"乡（镇）人民政府", "建立健全日常巡查制度，收集村庄建设信息，资源与环境、公共设施等保护信息，做好处置工作，从源头上预防和减少村庄规划建设违法行为", .require⟩
theorem cases_ae0edef0af31_16 : Cases norm_ae0edef0af31_16 .aligned .opposed := obligation _ _

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
-/
/- 原文节选　第五条　市人民政府应当制定城市综合管理目标，建立城市综合管理统筹协调机制，研究解决城市综合管理中的重大问题。 -/
def norm_28ac0bec9152_5 : Norm := ⟨"市人民政府", "制定城市综合管理目标，建立城市综合管理统筹协调机制，研究解决城市综合管理中的重大问题", .require⟩
theorem cases_28ac0bec9152_5 : Cases norm_28ac0bec9152_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　居（村）民委员会应当通过完善社区（村）公共服务设施、制定和实施居（村）民公约等，增强社区（村）在城市综合管理中的自治功能，引导社区居（村）民参与城市综合管理活动。 -/
def norm_28ac0bec9152_8 : Norm := ⟨"居（村）民委员会", "通过完善社区（村）公共服务设施、制定和实施居（村）民公约等，增强社区（村）在城市综合管理中的自治功能，引导社区居（村）民参与城市综合管理活动", .require⟩
theorem cases_28ac0bec9152_8 : Cases norm_28ac0bec9152_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被。 -/
def norm_28ac0bec9152_21 : Norm := ⟨"任何单位和个人", "擅自改变城市绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被", .forbid⟩
theorem cases_28ac0bec9152_21 : Cases norm_28ac0bec9152_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_28ac0bec9152_29 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_28ac0bec9152_29 : Cases norm_28ac0bec9152_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　城市管理部门应当文明、公正执法，坚持管理与服务、执法与疏导、处罚与教育相结合。 -/
def norm_28ac0bec9152_45 : Norm := ⟨"城市管理部门", "文明、公正执法，坚持管理与服务、执法与疏导、处罚与教育相结合", .require⟩
theorem cases_28ac0bec9152_45 : Cases norm_28ac0bec9152_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　城市管理部门应当与司法机关、政府相关部门进行信息共享、案情通报、案件移送和执法联动协作。 -/
def norm_28ac0bec9152_47 : Norm := ⟨"城市管理部门", "与司法机关、政府相关部门进行信息共享、案情通报、案件移送和执法联动协作", .require⟩
theorem cases_28ac0bec9152_47 : Cases norm_28ac0bec9152_47 .aligned .opposed := obligation _ _

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
-/
/- 原文节选　第四条　市人民政府应当会同萍乡市人民政府建立区域大气污染协同防治联席会议机制，根据大气污染形势召开联席会议，协调解决区域大气污染协同防治重点问题，研究区域大气污染协同防治重大事项。 -/
def norm_df2181ab4a52_4 : Norm := ⟨"市人民政府", "会同萍乡市人民政府建立区域大气污染协同防治联席会议机制，根据大气污染形势召开联席会议，协调解决区域大气污染协同防治重点问题，研究区域大气污染协同防治重大事项", .require⟩
theorem cases_df2181ab4a52_4 : Cases norm_df2181ab4a52_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当会同萍乡市人民政府推动工业、能源、建筑、交通等重点领域绿色低碳转型。 -/
def norm_df2181ab4a52_7 : Norm := ⟨"市人民政府", "会同萍乡市人民政府推动工业、能源、建筑、交通等重点领域绿色低碳转型", .require⟩
theorem cases_df2181ab4a52_7 : Cases norm_df2181ab4a52_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当会同萍乡市人民政府开展秸秆综合利用合作，鼓励和支持采用先进适用技术，完善秸秆综合利用方式，提高秸秆综合利用水平。 -/
def norm_df2181ab4a52_10 : Norm := ⟨"市人民政府", "会同萍乡市人民政府开展秸秆综合利用合作，鼓励和支持采用先进适用技术，完善秸秆综合利用方式，提高秸秆综合利用水平", .require⟩
theorem cases_df2181ab4a52_10 : Cases norm_df2181ab4a52_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当制定餐饮油烟污染防治办法，加强部门协同配合，统筹推进餐饮油烟污染防治工作。 -/
def norm_df2181ab4a52_11 : Norm := ⟨"市人民政府", "制定餐饮油烟污染防治办法，加强部门协同配合，统筹推进餐饮油烟污染防治工作", .require⟩
theorem cases_df2181ab4a52_11 : Cases norm_df2181ab4a52_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当会同萍乡市人民政府建立重污染天气预警联动应急响应机制，开展重污染天气形势联合研判，及时通报区域重污染预警信息，根据预警等级启动应急预案，并采取相应的应急响应措施。 -/
def norm_df2181ab4a52_12 : Norm := ⟨"市人民政府", "会同萍乡市人民政府建立重污染天气预警联动应急响应机制，开展重污染天气形势联合研判，及时通报区域重污染预警信息，根据预警等级启动应急预案，并采取相应的应急响应措施", .require⟩
theorem cases_df2181ab4a52_12 : Cases norm_df2181ab4a52_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当会同萍乡市人民政府加强大气污染防治科研合作，开展区域大气污染成因、溯源、防治技术以及管控策略等环境问题的联合科研，提升大气污染防治科技支撑能力。 -/
def norm_df2181ab4a52_14 : Norm := ⟨"市人民政府", "会同萍乡市人民政府加强大气污染防治科研合作，开展区域大气污染成因、溯源、防治技术以及管控策略等环境问题的联合科研，提升大气污染防治科技支撑能力", .require⟩
theorem cases_df2181ab4a52_14 : Cases norm_df2181ab4a52_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民代表大会常务委员会应当会同萍乡市人民代表大会常务委员会建立协同监督机制，采取执法检查、视察、专题调研等方式，加强对贯彻实施大气污染防治法律法规情况的监督。 -/
def norm_df2181ab4a52_16 : Norm := ⟨"市人民代表大会常务委员会", "会同萍乡市人民代表大会常务委员会建立协同监督机制，采取执法检查、视察、专题调研等方式，加强对贯彻实施大气污染防治法律法规情况的监督", .require⟩
theorem cases_df2181ab4a52_16 : Cases norm_df2181ab4a52_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当会同萍乡市人民政府推动与其他相邻市建立大气污染联合防治协调机制，开展区域合作，共同推进大气污染联防联控。 -/
def norm_df2181ab4a52_17 : Norm := ⟨"市人民政府", "会同萍乡市人民政府推动与其他相邻市建立大气污染联合防治协调机制，开展区域合作，共同推进大气污染联防联控", .require⟩
theorem cases_df2181ab4a52_17 : Cases norm_df2181ab4a52_17 .aligned .opposed := obligation _ _

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
-/
/- 原文节选　第九条　国家机关应当在文明行为促进工作中发挥表率和示范作用，制定文明服务规范，每年定期开展文明教育培训，提升文明服务水平。 -/
def norm_f4e8343e0238_9 : Norm := ⟨"国家机关", "在文明行为促进工作中发挥表率和示范作用，制定文明服务规范，每年定期开展文明教育培训，提升文明服务水平", .require⟩
theorem cases_f4e8343e0238_9 : Cases norm_f4e8343e0238_9 .aligned .opposed := obligation _ _

/- 《株洲市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b
-/
/- 原文节选　第三条　烟花爆竹生产企业应当履行安全生产主体责任。 -/
def norm_41bd9f400a26_3 : Norm := ⟨"烟花爆竹生产企业", "履行安全生产主体责任", .require⟩
theorem cases_41bd9f400a26_3 : Cases norm_41bd9f400a26_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　烟花爆竹产区的村（居）民委员会应当协助开展烟花爆竹安全生产宣传、隐患排查、整治和事故善后工作，发现其所在区域内的生产企业存在安全生产事故隐患或者违法行为时，及时向乡镇人民政府、街道办事处报告。 -/
def norm_41bd9f400a26_5 : Norm := ⟨"烟花爆竹产区的村（居）民委员会", "协助开展烟花爆竹安全生产宣传、隐患排查、整治和事故善后工作，发现其所在区域内的生产企业存在安全生产事故隐患或者违法行为时，及时向乡镇人民政府、街道办事处报告", .require⟩
theorem cases_41bd9f400a26_5 : Cases norm_41bd9f400a26_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　烟花爆竹生产企业应当安排企业负责人带班和安全生产管理人员值班。 -/
def norm_41bd9f400a26_6 : Norm := ⟨"烟花爆竹生产企业", "安排企业负责人带班和安全生产管理人员值班", .require⟩
theorem cases_41bd9f400a26_6 : Cases norm_41bd9f400a26_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　烟花爆竹生产企业应当要求供货单位提供并查验购进的黑火药、烟火药、引火线以及化工原料的质检报告或者产品合格证，确保其安全性能符合国家标准或者行业标准的规定。 -/
def norm_41bd9f400a26_8 : Norm := ⟨"烟花爆竹生产企业", "要求供货单位提供并查验购进的黑火药、烟火药、引火线以及化工原料的质检报告或者产品合格证，确保其安全性能符合国家标准或者行业标准的规定", .require⟩
theorem cases_41bd9f400a26_8 : Cases norm_41bd9f400a26_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　烟花爆竹生产企业应当建立烟花爆竹流向管理制度，如实记录其生产、储存的烟花爆竹、黑火药、引火线以及易制爆原料的数量、流向，并将烟花爆竹、黑火药、引火线的流向信息及时录入应急管理部门烟花爆竹流向管理信息系统，将易制爆原料流向的信息及时录入公安机关易制爆危险化学品流向信息管理系统。 -/
def norm_41bd9f400a26_9 : Norm := ⟨"烟花爆竹生产企业", "建立烟花爆竹流向管理制度，如实记录其生产、储存的烟花爆竹、黑火药、引火线以及易制爆原料的数量、流向，并将烟花爆竹、黑火药、引火线的流向信息及时录入应急管理部门烟花爆竹流向管理信息系统，将易制爆原料流向的信息及时录入公安机关易制爆危险化学品流向信息管理系统", .require⟩
theorem cases_41bd9f400a26_9 : Cases norm_41bd9f400a26_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　烟花爆竹产区的县级人民政府应当规划建设烟花爆竹处置场和燃放试验场并制定管理办法，规范销毁非法生产、废弃烟花爆竹，余废药物处置和试验性燃放等行为。 -/
def norm_41bd9f400a26_13 : Norm := ⟨"烟花爆竹产区的县级人民政府", "规划建设烟花爆竹处置场和燃放试验场并制定管理办法，规范销毁非法生产、废弃烟花爆竹，余废药物处置和试验性燃放等行为", .require⟩
theorem cases_41bd9f400a26_13 : Cases norm_41bd9f400a26_13 .aligned .opposed := obligation _ _

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
-/
/- 原文节选　第六条　发展和改革部门应当会同有关部门编制电力发展规划，统筹供电电源、用电负荷、电网架构、供电设施等要素，经本级人民政府批准后纳入国民经济和社会发展计划。 -/
def norm_c4140f9d5dbf_6 : Norm := ⟨"发展和改革部门", "会同有关部门编制电力发展规划，统筹供电电源、用电负荷、电网架构、供电设施等要素，经本级人民政府批准后纳入国民经济和社会发展计划", .require⟩
theorem cases_c4140f9d5dbf_6 : Cases norm_c4140f9d5dbf_6 .aligned .opposed := obligation _ _

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
-/
/- 原文节选　第五条　村（居）民委员会应当协助乡镇人民政府、街道办事处和有关部门做好本区域内的畜禽养殖污染防治相关工作。 -/
def norm_824367abfa9d_5 : Norm := ⟨"村（居）民委员会", "协助乡镇人民政府、街道办事处和有关部门做好本区域内的畜禽养殖污染防治相关工作", .require⟩
theorem cases_824367abfa9d_5 : Cases norm_824367abfa9d_5 .aligned .opposed := obligation _ _

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
-/
/- 原文节选　第十一条　市人民政府应当会同萍乡市人民政府制定萍水河—渌水流域突发水生态环境事件联合应急预案，适时开展联合应急演练。 -/
def norm_2f6d0f1aee5e_11 : Norm := ⟨"市人民政府", "会同萍乡市人民政府制定萍水河—渌水流域突发水生态环境事件联合应急预案，适时开展联合应急演练", .require⟩
theorem cases_2f6d0f1aee5e_11 : Cases norm_2f6d0f1aee5e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当会同萍乡市人民政府探索建立县级人民政府之间的生态保护补偿制度。 -/
def norm_2f6d0f1aee5e_12 : Norm := ⟨"市人民政府", "会同萍乡市人民政府探索建立县级人民政府之间的生态保护补偿制度", .require⟩
theorem cases_2f6d0f1aee5e_12 : Cases norm_2f6d0f1aee5e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当会同萍乡市人民政府建立问责机制。 -/
def norm_2f6d0f1aee5e_14 : Norm := ⟨"市人民政府", "会同萍乡市人民政府建立问责机制", .require⟩
theorem cases_2f6d0f1aee5e_14 : Cases norm_2f6d0f1aee5e_14 .aligned .opposed := obligation _ _

end LocalLaw.Duty
