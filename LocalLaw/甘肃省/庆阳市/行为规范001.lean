import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_ccda66aa0b63_4 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_ccda66aa0b63_4 : Cases norm_ccda66aa0b63_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民代表大会常务委员会法制工作机构应当根据各方面提出的立法项目，在常务委员会每届任期的最后一年拟订下一届五年立法规划建议草案，由新一届的常务委员会审议决定。 -/
def norm_ccda66aa0b63_11 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "根据各方面提出的立法项目，在常务委员会每届任期的最后一年拟订下一届五年立法规划建议草案，由新一届的常务委员会审议决定", .require⟩
theorem cases_ccda66aa0b63_11 : Cases norm_ccda66aa0b63_11 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_ccda66aa0b63_63 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_ccda66aa0b63_63 : Cases norm_ccda66aa0b63_63 .aligned .opposed := obligation _ _

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
-/
/- 原文节选　第二十四条　乡（镇）人民政府和村民委员会应当引导农村村民参照农村住房建设施工合同示范文本与乡村建设工匠或者建筑施工单位签订书面合同，约定双方权利义务，明确施工安全和房屋质量责任。 -/
def norm_f78c0f63a0fc_24 : Norm := ⟨"乡（镇）人民政府和村民委员会", "引导农村村民参照农村住房建设施工合同示范文本与乡村建设工匠或者建筑施工单位签订书面合同，约定双方权利义务，明确施工安全和房屋质量责任", .require⟩
theorem cases_f78c0f63a0fc_24 : Cases norm_f78c0f63a0fc_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　乡（镇）人民政府应当建立农村村民住房建设管理档案，并将村民住房建设审批情况报县（区）人民政府农业农村、自然资源主管部门备案。 -/
def norm_f78c0f63a0fc_34 : Norm := ⟨"乡（镇）人民政府", "建立农村村民住房建设管理档案，并将村民住房建设审批情况报县（区）人民政府农业农村、自然资源主管部门备案", .require⟩
theorem cases_f78c0f63a0fc_34 : Cases norm_f78c0f63a0fc_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　乡（镇）人民政府应当依法组织相关方面开展农村用地建房动态巡查，建立动态巡查制度，及时发现和处置宅基地使用、建房规划、农村住房质量安全、危房管控等违法违规行为，指导村级组织完善宅基地民主管理程序。 -/
def norm_f78c0f63a0fc_35 : Norm := ⟨"乡（镇）人民政府", "依法组织相关方面开展农村用地建房动态巡查，建立动态巡查制度，及时发现和处置宅基地使用、建房规划、农村住房质量安全、危房管控等违法违规行为，指导村级组织完善宅基地民主管理程序", .require⟩
theorem cases_f78c0f63a0fc_35 : Cases norm_f78c0f63a0fc_35 .aligned .opposed := obligation _ _

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
-/
/- 原文节选　第九条　市自然资源部门应当会同市住房和城乡建设部门、公安机关交通管理部门，按照国家标准及规范在本条例施行之日起一年内制定新建、改建、扩建建筑物配建停车设施设置标准与准则，并征求社会公众的意见，报市人民政府批准后公布实施。 -/
def norm_75c11ec3df8f_9 : Norm := ⟨"市自然资源部门", "会同市住房和城乡建设部门、公安机关交通管理部门，按照国家标准及规范在本条例施行之日起一年内制定新建、改建、扩建建筑物配建停车设施设置标准与准则，并征求社会公众的意见，报市人民政府批准后公布实施", .require⟩
theorem cases_75c11ec3df8f_9 : Cases norm_75c11ec3df8f_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县（区）城市管理部门应当建立集智慧付费、智慧服务、智慧监管和大数据分析为一体的公共停车设施智慧监管服务平台，与停车设施经营者建立的经营服务系统实时对接并进行在线监管。 -/
def norm_75c11ec3df8f_21 : Norm := ⟨"县（区）城市管理部门", "建立集智慧付费、智慧服务、智慧监管和大数据分析为一体的公共停车设施智慧监管服务平台，与停车设施经营者建立的经营服务系统实时对接并进行在线监管", .require⟩
theorem cases_75c11ec3df8f_21 : Cases norm_75c11ec3df8f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市管理部门应当与公安机关交通管理部门建立执法联动和协调配合机制。 -/
def norm_75c11ec3df8f_24 : Norm := ⟨"城市管理部门", "与公安机关交通管理部门建立执法联动和协调配合机制", .require⟩
theorem cases_75c11ec3df8f_24 : Cases norm_75c11ec3df8f_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　建设单位应当将规划车位、车库的处置方式向物业买受人明示，并在商品房买卖合同中予以约定。 -/
def norm_75c11ec3df8f_30 : Norm := ⟨"建设单位", "将规划车位、车库的处置方式向物业买受人明示，并在商品房买卖合同中予以约定", .require⟩
theorem cases_75c11ec3df8f_30 : Cases norm_75c11ec3df8f_30 .aligned .opposed := obligation _ _

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
-/
/- 原文节选　第十二条　燃气经营者应当建立与综合智慧监管服务平台运行相适应的信息采集机制，汇集燃气管理服务数据并实时上传。 -/
def norm_a9765f70e928_12 : Norm := ⟨"燃气经营者", "建立与综合智慧监管服务平台运行相适应的信息采集机制，汇集燃气管理服务数据并实时上传", .require⟩
theorem cases_a9765f70e928_12 : Cases norm_a9765f70e928_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　燃气经营者应当具备国家规定的条件，并取得由县级以上人民政府住房和城乡建设部门核发的《燃气经营许可证》。 -/
def norm_a9765f70e928_14 : Norm := ⟨"燃气经营者", "具备国家规定的条件，并取得由县级以上人民政府住房和城乡建设部门核发的《燃气经营许可证》", .require⟩
theorem cases_a9765f70e928_14 : Cases norm_a9765f70e928_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　燃气经营者应当向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气，并对燃气设施定期进行安全检查。 -/
def norm_a9765f70e928_15 : Norm := ⟨"燃气经营者", "向燃气用户持续、稳定、安全供应符合国家质量标准的燃气，指导燃气用户安全用气、节约用气，并对燃气设施定期进行安全检查", .require⟩
theorem cases_a9765f70e928_15 : Cases norm_a9765f70e928_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　燃气汽车加气站经营者应当按规定查验加气车辆的气瓶使用登记证。 -/
def norm_a9765f70e928_20 : Norm := ⟨"燃气汽车加气站经营者", "按规定查验加气车辆的气瓶使用登记证", .require⟩
theorem cases_a9765f70e928_20 : Cases norm_a9765f70e928_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　管道燃气经营者应当根据供气区域内国民经济和社会发展规划、燃气发展规划，合理制定气源采购和储备计划，保证持续、稳定、安全供气。 -/
def norm_a9765f70e928_23 : Norm := ⟨"管道燃气经营者", "根据供气区域内国民经济和社会发展规划、燃气发展规划，合理制定气源采购和储备计划，保证持续、稳定、安全供气", .require⟩
theorem cases_a9765f70e928_23 : Cases norm_a9765f70e928_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　燃气经营者应当与燃气用户签订供用气合同，并按照国家相关法律、法规和本条例的规定以及供用气合同的约定，向燃气用户提供相应的供气服务。 -/
def norm_a9765f70e928_24 : Norm := ⟨"燃气经营者", "与燃气用户签订供用气合同，并按照国家相关法律、法规和本条例的规定以及供用气合同的约定，向燃气用户提供相应的供气服务", .require⟩
theorem cases_a9765f70e928_24 : Cases norm_a9765f70e928_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　管道燃气经营者应当向居民燃气用户所在的物业管理区域的物业服务人提供燃气设施图纸资料。 -/
def norm_a9765f70e928_31 : Norm := ⟨"管道燃气经营者", "向居民燃气用户所在的物业管理区域的物业服务人提供燃气设施图纸资料", .require⟩
theorem cases_a9765f70e928_31 : Cases norm_a9765f70e928_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　燃气经营者应当按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行。 -/
def norm_a9765f70e928_34 : Norm := ⟨"燃气经营者", "按照国家有关工程建设标准和安全生产管理的规定，设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志，定期进行巡查、检测、维修和维护，确保燃气设施的安全运行", .require⟩
theorem cases_a9765f70e928_34 : Cases norm_a9765f70e928_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　燃气经营者不得关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，或者篡改、隐瞒、销毁其相关数据、信息。 -/
def norm_a9765f70e928_39 : Norm := ⟨"燃气经营者", "关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，或者篡改、隐瞒、销毁其相关数据、信息", .forbid⟩
theorem cases_a9765f70e928_39 : Cases norm_a9765f70e928_39 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　管道燃气经营者应当每十二个月对燃气用户至少进行一次入户燃气设施安全检查，并更新完善用户燃气安全档案。 -/
def norm_a9765f70e928_40 : Norm := ⟨"管道燃气经营者", "每十二个月对燃气用户至少进行一次入户燃气设施安全检查，并更新完善用户燃气安全档案", .require⟩
theorem cases_a9765f70e928_40 : Cases norm_a9765f70e928_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　燃气经营者应当根据有关规定制定本单位燃气安全事故应急救援预案，配备特种作业人员并按照规定进行专门的生产安全应急培训后，方可上岗作业。 -/
def norm_a9765f70e928_46 : Norm := ⟨"燃气经营者", "根据有关规定制定本单位燃气安全事故应急救援预案，配备特种作业人员并按照规定进行专门的生产安全应急培训后，方可上岗作业", .require⟩
theorem cases_a9765f70e928_46 : Cases norm_a9765f70e928_46 .aligned .opposed := obligation _ _

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
-/
/- 原文节选　第七条　物业管理行业协会应当加强行业自律，制定物业服务规范和标准，规范物业服务行为，督促物业服务人依法经营、诚信服务，提升物业服务水平。 -/
def norm_e39cb1f0f207_7 : Norm := ⟨"物业管理行业协会", "加强行业自律，制定物业服务规范和标准，规范物业服务行为，督促物业服务人依法经营、诚信服务，提升物业服务水平", .require⟩
theorem cases_e39cb1f0f207_7 : Cases norm_e39cb1f0f207_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　建设单位应当按照规定在物业管理区域内配置必要的物业管理用房。 -/
def norm_e39cb1f0f207_40 : Norm := ⟨"建设单位", "按照规定在物业管理区域内配置必要的物业管理用房", .require⟩
theorem cases_e39cb1f0f207_40 : Cases norm_e39cb1f0f207_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　建设单位应当按照国家规定的保修期限和保修范围承担物业的保修责任。 -/
def norm_e39cb1f0f207_43 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围承担物业的保修责任", .require⟩
theorem cases_e39cb1f0f207_43 : Cases norm_e39cb1f0f207_43 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　业主应当按照约定向物业服务人支付物业费。 -/
def norm_e39cb1f0f207_57 : Norm := ⟨"业主", "按照约定向物业服务人支付物业费", .require⟩
theorem cases_e39cb1f0f207_57 : Cases norm_e39cb1f0f207_57 .aligned .opposed := obligation _ _

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
-/
/- 原文节选　第四条　市人民政府应当加强董志塬保护工作，将董志塬保护工作纳入国民经济和社会发展规划，对规划确定的任务，统筹资源落实支持政策并组织实施。 -/
def norm_56798317ad8d_4 : Norm := ⟨"市人民政府", "加强董志塬保护工作，将董志塬保护工作纳入国民经济和社会发展规划，对规划确定的任务，统筹资源落实支持政策并组织实施", .require⟩
theorem cases_56798317ad8d_4 : Cases norm_56798317ad8d_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府发展改革部门应当会同相关部门，依据国土空间规划，组织编制董志塬保护规划，报市人民政府批准后公布实施。 -/
def norm_56798317ad8d_7 : Norm := ⟨"市人民政府发展改革部门", "会同相关部门，依据国土空间规划，组织编制董志塬保护规划，报市人民政府批准后公布实施", .require⟩
theorem cases_56798317ad8d_7 : Cases norm_56798317ad8d_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当加强对取土、挖砂、采石等活动的管理，预防和减轻水土流失。 -/
def norm_56798317ad8d_18 : Norm := ⟨"各级人民政府", "加强对取土、挖砂、采石等活动的管理，预防和减轻水土流失", .require⟩
theorem cases_56798317ad8d_18 : Cases norm_56798317ad8d_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当统筹协调县（区）人民政府及相关部门健全董志塬生态环境、自然资源、水文、泥沙、固沟保塬、自然灾害、气象等监测网络体系和监测信息共享机制，完善预警机制。 -/
def norm_56798317ad8d_37 : Norm := ⟨"市人民政府", "统筹协调县（区）人民政府及相关部门健全董志塬生态环境、自然资源、水文、泥沙、固沟保塬、自然灾害、气象等监测网络体系和监测信息共享机制，完善预警机制", .require⟩
theorem cases_56798317ad8d_37 : Cases norm_56798317ad8d_37 .aligned .opposed := obligation _ _

end LocalLaw.Duty
