import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
-/
/- 原文节选　第七条　市人民政府应当建立和完善全市机动车和非道路移动机械排气污染防治数据信息综合管理系统，实现机动车和非道路移动机械基本信息、排放污染物信息、排放检验信息、维修治理信息、监管执法信息等信息互通及资源共享。 -/
def norm_52e7d72d2274_7 : Norm := ⟨"市人民政府", "建立和完善全市机动车和非道路移动机械排气污染防治数据信息综合管理系统，实现机动车和非道路移动机械基本信息、排放污染物信息、排放检验信息、维修治理信息、监管执法信息等信息互通及资源共享", .require⟩
theorem cases_52e7d72d2274_7 : Cases norm_52e7d72d2274_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　生态环境主管部门应当会同市场监督管理部门建立联合检查机制，通过监督抽查、计量检定、网络监控等方式，对机动车排放检验机构排放检验行为的公正性、准确性进行监督管理。 -/
def norm_52e7d72d2274_8 : Norm := ⟨"生态环境主管部门", "会同市场监督管理部门建立联合检查机制，通过监督抽查、计量检定、网络监控等方式，对机动车排放检验机构排放检验行为的公正性、准确性进行监督管理", .require⟩
theorem cases_52e7d72d2274_8 : Cases norm_52e7d72d2274_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　交通运输部门应当将机动车排气污染防治纳入车辆营运、机动车维修的监督管理，加强对机动车维修单位排气污染维修活动的监督管理，并定期向社会公布辖区内备案的维修单位的相关信息。 -/
def norm_52e7d72d2274_9 : Norm := ⟨"交通运输部门", "将机动车排气污染防治纳入车辆营运、机动车维修的监督管理，加强对机动车维修单位排气污染维修活动的监督管理，并定期向社会公布辖区内备案的维修单位的相关信息", .require⟩
theorem cases_52e7d72d2274_9 : Cases norm_52e7d72d2274_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市生态环境主管部门应当会同有关部门，对在本市使用的非道路移动机械进行编码登记和环保标牌管理。 -/
def norm_52e7d72d2274_16 : Norm := ⟨"市生态环境主管部门", "会同有关部门，对在本市使用的非道路移动机械进行编码登记和环保标牌管理", .require⟩
theorem cases_52e7d72d2274_16 : Cases norm_52e7d72d2274_16 .aligned .opposed := obligation _ _

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
-/
/- 原文节选　第十一条　市人民政府应当组织发展改革、自然资源和规划、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化广电和旅游、体育、城市管理等行政主管部门和水系管理机构，统一编制水系保护规划，批准后公布实施。 -/
def norm_27ec65d568d8_11 : Norm := ⟨"市人民政府", "组织发展改革、自然资源和规划、生态环境、住房城乡建设、交通运输、水行政、农业农村、文化广电和旅游、体育、城市管理等行政主管部门和水系管理机构，统一编制水系保护规划，批准后公布实施", .require⟩
theorem cases_27ec65d568d8_11 : Cases norm_27ec65d568d8_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市水行政主管部门应当会同生态环境主管部门研究确定水系生态流量，制定水系闸坝管理调度相关办法，保证河道生态流量，维持水体自净能力。 -/
def norm_27ec65d568d8_23 : Norm := ⟨"市水行政主管部门", "会同生态环境主管部门研究确定水系生态流量，制定水系闸坝管理调度相关办法，保证河道生态流量，维持水体自净能力", .require⟩
theorem cases_27ec65d568d8_23 : Cases norm_27ec65d568d8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　企业事业单位应当遵守分解落实到本单位的重点污染物排放总量控制指标。 -/
def norm_27ec65d568d8_27 : Norm := ⟨"企业事业单位", "遵守分解落实到本单位的重点污染物排放总量控制指标", .require⟩
theorem cases_27ec65d568d8_27 : Cases norm_27ec65d568d8_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市生态环境主管部门应当会同有关部门根据水系保护区域的生态环境承载能力、重点污染物排放总量控制指标要求，定期公布实行排污许可重点管理的企业事业单位和其他生产经营者名录。 -/
def norm_27ec65d568d8_31 : Norm := ⟨"市生态环境主管部门", "会同有关部门根据水系保护区域的生态环境承载能力、重点污染物排放总量控制指标要求，定期公布实行排污许可重点管理的企业事业单位和其他生产经营者名录", .require⟩
theorem cases_27ec65d568d8_31 : Cases norm_27ec65d568d8_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　水系管理机构应当按照相关技术规范和责任区划分相关规定，做好辖区内水系水域、工程及设施的管理和养护工作，清理水体杂物，及时修复缺损设施，修剪树木、花卉、草坪，保持水面清洁和环境卫生。 -/
def norm_27ec65d568d8_33 : Norm := ⟨"水系管理机构", "按照相关技术规范和责任区划分相关规定，做好辖区内水系水域、工程及设施的管理和养护工作，清理水体杂物，及时修复缺损设施，修剪树木、花卉、草坪，保持水面清洁和环境卫生", .require⟩
theorem cases_27ec65d568d8_33 : Cases norm_27ec65d568d8_33 .aligned .opposed := obligation _ _

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
-/
/- 原文节选　第三十七条　城乡规划主管部门应当与城乡规划行政执法部门建立建设工程规划管理信息共享和执法联动机制，加强对建设项目的审批后管理，从放验线至竣工规划核实前，进行全过程监督和核查。 -/
def norm_751fefcb07a5_37 : Norm := ⟨"城乡规划主管部门", "与城乡规划行政执法部门建立建设工程规划管理信息共享和执法联动机制，加强对建设项目的审批后管理，从放验线至竣工规划核实前，进行全过程监督和核查", .require⟩
theorem cases_751fefcb07a5_37 : Cases norm_751fefcb07a5_37 .aligned .opposed := obligation _ _

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
-/
/- 原文节选　第十七条　任何单位和个人不得在城市道路或者公共场所堆放物料，搭建建（构）筑物或者其他设施。 -/
def norm_9835f3a0e0aa_17 : Norm := ⟨"任何单位和个人", "在城市道路或者公共场所堆放物料，搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_9835f3a0e0aa_17 : Cases norm_9835f3a0e0aa_17 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　任何单位和个人不得占用城市道路、地下通道、人行天桥、广场以及其他公共场所从事设摊经营、揽工、修理、加工、散发广告等活动。 -/
def norm_9835f3a0e0aa_18 : Norm := ⟨"任何单位和个人", "占用城市道路、地下通道、人行天桥、广场以及其他公共场所从事设摊经营、揽工、修理、加工、散发广告等活动", .forbid⟩
theorem cases_9835f3a0e0aa_18 : Cases norm_9835f3a0e0aa_18 .opposed .aligned := prohibition _ _

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
-/
/- 原文节选　第二十二条　市人民政府应当组织市环境卫生等有关部门和县（市、区）人民政府，依法确定建筑垃圾消纳场、装饰装修垃圾无害化处理厂的布局、选址和规模，并纳入城市基础设施建设体系。 -/
def norm_8a509f1694d2_22 : Norm := ⟨"市人民政府", "组织市环境卫生等有关部门和县（市、区）人民政府，依法确定建筑垃圾消纳场、装饰装修垃圾无害化处理厂的布局、选址和规模，并纳入城市基础设施建设体系", .require⟩
theorem cases_8a509f1694d2_22 : Cases norm_8a509f1694d2_22 .aligned .opposed := obligation _ _

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
-/
/- 原文节选　第十九条　城市绿化行政主管部门应当会同有关部门加强绿化植物病虫害的测报和防治，推广生物防治技术，建立虫情、病情和疫情的测报、防治制度。 -/
def norm_a4212af67cb9_19 : Norm := ⟨"城市绿化行政主管部门", "会同有关部门加强绿化植物病虫害的测报和防治，推广生物防治技术，建立虫情、病情和疫情的测报、防治制度", .require⟩
theorem cases_a4212af67cb9_19 : Cases norm_a4212af67cb9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自改变城市绿地的使用性质。 -/
def norm_a4212af67cb9_21 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地的使用性质", .forbid⟩
theorem cases_a4212af67cb9_21 : Cases norm_a4212af67cb9_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_a4212af67cb9_22 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_a4212af67cb9_22 : Cases norm_a4212af67cb9_22 .opposed .aligned := prohibition _ _

/- 《许昌市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232
-/
/- 原文节选　第六条　各级人民政府应当加强对居民住宅区消防安全工作的领导，建立健全消防安全组织，落实消防安全网格化管理措施，完善公共消防设施。 -/
def norm_61699d00a318_6 : Norm := ⟨"各级人民政府", "加强对居民住宅区消防安全工作的领导，建立健全消防安全组织，落实消防安全网格化管理措施，完善公共消防设施", .require⟩
theorem cases_61699d00a318_6 : Cases norm_61699d00a318_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　应急管理部门应当加强消防法律、法规的宣传，将消防救援机构确定的消防安全重点单位报本级人民政府备案，并将消防救援机构在消防监督检查中发现的重大火灾隐患书面报告本级人民政府。 -/
def norm_61699d00a318_7 : Norm := ⟨"应急管理部门", "加强消防法律、法规的宣传，将消防救援机构确定的消防安全重点单位报本级人民政府备案，并将消防救援机构在消防监督检查中发现的重大火灾隐患书面报告本级人民政府", .require⟩
theorem cases_61699d00a318_7 : Cases norm_61699d00a318_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市供水单位应当保证居民住宅区消防用水，定期维护市政公共消火栓、消防水鹤等消防供水设施。 -/
def norm_61699d00a318_24 : Norm := ⟨"城市供水单位", "保证居民住宅区消防用水，定期维护市政公共消火栓、消防水鹤等消防供水设施", .require⟩
theorem cases_61699d00a318_24 : Cases norm_61699d00a318_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供气单位应当每年开展一次燃气设施安全检查，并向业主或者物业使用人进行安全用气提醒，推送安全用气常识。 -/
def norm_61699d00a318_26 : Norm := ⟨"供气单位", "每年开展一次燃气设施安全检查，并向业主或者物业使用人进行安全用气提醒，推送安全用气常识", .require⟩
theorem cases_61699d00a318_26 : Cases norm_61699d00a318_26 .aligned .opposed := obligation _ _

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
-/
/- 原文节选　第八条　政务服务部门应当选派精通业务、经验丰富、胜任信息化办公需要的人员进驻政务服务中心，负责相关政务服务事项的受理、办理。 -/
def norm_c8ebe208d210_8 : Norm := ⟨"政务服务部门", "选派精通业务、经验丰富、胜任信息化办公需要的人员进驻政务服务中心，负责相关政务服务事项的受理、办理", .require⟩
theorem cases_c8ebe208d210_8 : Cases norm_c8ebe208d210_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　政务服务管理部门应当会同政务服务部门，建立健全政务数据共享工作机制，推动政务数据跨层级、跨地域、跨系统、跨部门、跨业务安全有序高效共享利用。 -/
def norm_c8ebe208d210_10 : Norm := ⟨"政务服务管理部门", "会同政务服务部门，建立健全政务数据共享工作机制，推动政务数据跨层级、跨地域、跨系统、跨部门、跨业务安全有序高效共享利用", .require⟩
theorem cases_c8ebe208d210_10 : Cases norm_c8ebe208d210_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　政务服务部门应当按照减环节、减材料、减时限、减费用的要求，编制、更新并公布政务服务事项办事指南，明确政务服务事项的名称、设定依据、申请条件、申请材料及样本、审查标准、办理方式及流程、办结时限、查询渠道、救济途径等信息。 -/
def norm_c8ebe208d210_14 : Norm := ⟨"政务服务部门", "按照减环节、减材料、减时限、减费用的要求，编制、更新并公布政务服务事项办事指南，明确政务服务事项的名称、设定依据、申请条件、申请材料及样本、审查标准、办理方式及流程、办结时限、查询渠道、救济途径等信息", .require⟩
theorem cases_c8ebe208d210_14 : Cases norm_c8ebe208d210_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　政务服务部门应当将政务服务事项集中到一个内设机构，代表本部门进驻政务服务中心，统一受理、办理政务服务事项。 -/
def norm_c8ebe208d210_16 : Norm := ⟨"政务服务部门", "将政务服务事项集中到一个内设机构，代表本部门进驻政务服务中心，统一受理、办理政务服务事项", .require⟩
theorem cases_c8ebe208d210_16 : Cases norm_c8ebe208d210_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　政务服务管理部门应当按照前台综合受理、后台分类审批、统一窗口出件的服务模式，整合各政务服务部门在政务服务中心单独设立的办事窗口，合理设置综合服务窗口，实现一窗通办。 -/
def norm_c8ebe208d210_18 : Norm := ⟨"政务服务管理部门", "按照前台综合受理、后台分类审批、统一窗口出件的服务模式，整合各政务服务部门在政务服务中心单独设立的办事窗口，合理设置综合服务窗口，实现一窗通办", .require⟩
theorem cases_c8ebe208d210_18 : Cases norm_c8ebe208d210_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　政务服务部门应当依法编制、更新并公布可容缺受理的政务服务事项清单，明确事项名称、主要申请材料和可容缺受理的材料、办理条件等。 -/
def norm_c8ebe208d210_25 : Norm := ⟨"政务服务部门", "依法编制、更新并公布可容缺受理的政务服务事项清单，明确事项名称、主要申请材料和可容缺受理的材料、办理条件等", .require⟩
theorem cases_c8ebe208d210_25 : Cases norm_c8ebe208d210_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　政务服务部门应当按照主动服务、精准服务、提前服务的原则，通过短信、电话等方式，为申请人提供办事节点、证照临期、风险预警等方面的提示服务。 -/
def norm_c8ebe208d210_28 : Norm := ⟨"政务服务部门", "按照主动服务、精准服务、提前服务的原则，通过短信、电话等方式，为申请人提供办事节点、证照临期、风险预警等方面的提示服务", .require⟩
theorem cases_c8ebe208d210_28 : Cases norm_c8ebe208d210_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　政务服务部门应当梳理本部门的惠企利民政策，编制惠企利民政策事项清单和办理指南，明确政策兑现的条件、程序和时限等，并公开发布。 -/
def norm_c8ebe208d210_30 : Norm := ⟨"政务服务部门", "梳理本部门的惠企利民政策，编制惠企利民政策事项清单和办理指南，明确政策兑现的条件、程序和时限等，并公开发布", .require⟩
theorem cases_c8ebe208d210_30 : Cases norm_c8ebe208d210_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　政务服务管理部门应当建立完善覆盖全部政务服务事项、评价对象和服务渠道的政务服务“好差评”制度。 -/
def norm_c8ebe208d210_36 : Norm := ⟨"政务服务管理部门", "建立完善覆盖全部政务服务事项、评价对象和服务渠道的政务服务“好差评”制度", .require⟩
theorem cases_c8ebe208d210_36 : Cases norm_c8ebe208d210_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　政务服务管理部门应当依托市一体化在线政务服务平台电子监督系统，对政务服务事项办理全流程进行实时监督和预警提醒。 -/
def norm_c8ebe208d210_37 : Norm := ⟨"政务服务管理部门", "依托市一体化在线政务服务平台电子监督系统，对政务服务事项办理全流程进行实时监督和预警提醒", .require⟩
theorem cases_c8ebe208d210_37 : Cases norm_c8ebe208d210_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　政务服务管理部门应当畅通线上线下诉求反映渠道，对企业和群众的合理诉求作出及时回应和处理。 -/
def norm_c8ebe208d210_38 : Norm := ⟨"政务服务管理部门", "畅通线上线下诉求反映渠道，对企业和群众的合理诉求作出及时回应和处理", .require⟩
theorem cases_c8ebe208d210_38 : Cases norm_c8ebe208d210_38 .aligned .opposed := obligation _ _

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
-/
/- 原文节选　第二十四条　教育行政主管部门和教育机构应当将文明行为教育纳入教育教学内容，引导和激励文明行为，培养学生良好行为习惯。 -/
def norm_f5baf8e9b95c_24 : Norm := ⟨"教育行政主管部门和教育机构", "将文明行为教育纳入教育教学内容，引导和激励文明行为，培养学生良好行为习惯", .require⟩
theorem cases_f5baf8e9b95c_24 : Cases norm_f5baf8e9b95c_24 .aligned .opposed := obligation _ _

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
-/
/- 原文节选　第十条　电动车充电设施经营者应当考虑充电设施的公共服务及民生属性，合理确定充电服务费，提高充电设施利用率。 -/
def norm_683f9d47e9aa_10 : Norm := ⟨"电动车充电设施经营者", "考虑充电设施的公共服务及民生属性，合理确定充电服务费，提高充电设施利用率", .require⟩
theorem cases_683f9d47e9aa_10 : Cases norm_683f9d47e9aa_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　消防救援机构应当会同自然资源和规划、住房城乡建设、市场监管、公安、交通运输、应急管理、城市管理等部门，建立健全电动车停放、充电消防安全信息共享和执法协作机制，加强联合执法。 -/
def norm_683f9d47e9aa_14 : Norm := ⟨"消防救援机构", "会同自然资源和规划、住房城乡建设、市场监管、公安、交通运输、应急管理、城市管理等部门，建立健全电动车停放、充电消防安全信息共享和执法协作机制，加强联合执法", .require⟩
theorem cases_683f9d47e9aa_14 : Cases norm_683f9d47e9aa_14 .aligned .opposed := obligation _ _

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
-/
/- 原文节选　第六条　市人民政府应当建立健全科技资源共享机制。 -/
def norm_feeca2d03bf8_6 : Norm := ⟨"市人民政府", "建立健全科技资源共享机制", .require⟩
theorem cases_feeca2d03bf8_6 : Cases norm_feeca2d03bf8_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当制定科技创新规划，确定科技创新发展目标、任务、投入、重点领域与重点项目。 -/
def norm_feeca2d03bf8_8 : Norm := ⟨"市人民政府", "制定科技创新规划，确定科技创新发展目标、任务、投入、重点领域与重点项目", .require⟩
theorem cases_feeca2d03bf8_8 : Cases norm_feeca2d03bf8_8 .aligned .opposed := obligation _ _

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
-/
/- 原文节选　第十条　市人民政府应当与郑州市、开封市、周口市人民政府建立健全贾鲁河流域生态环境、水资源、水文、气象、自然灾害等监测网络体系，实现信息共享。 -/
def norm_603d82e533de_10 : Norm := ⟨"市人民政府", "与郑州市、开封市、周口市人民政府建立健全贾鲁河流域生态环境、水资源、水文、气象、自然灾害等监测网络体系，实现信息共享", .require⟩
theorem cases_603d82e533de_10 : Cases norm_603d82e533de_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市防汛指挥机构应当与郑州市、开封市、周口市防汛指挥机构在省防汛指挥机构领导下，实现汛期水库、河道枢纽工程等防洪工程的联合调度。 -/
def norm_603d82e533de_11 : Norm := ⟨"市防汛指挥机构", "与郑州市、开封市、周口市防汛指挥机构在省防汛指挥机构领导下，实现汛期水库、河道枢纽工程等防洪工程的联合调度", .require⟩
theorem cases_603d82e533de_11 : Cases norm_603d82e533de_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　贾鲁河流域县级人民政府应当加强对水体、湿地、林木、植被、野生生物资源及相关设施设备的保护和管理，保持河道生态流量，维护河道生态安全。 -/
def norm_603d82e533de_15 : Norm := ⟨"贾鲁河流域县级人民政府", "加强对水体、湿地、林木、植被、野生生物资源及相关设施设备的保护和管理，保持河道生态流量，维护河道生态安全", .require⟩
theorem cases_603d82e533de_15 : Cases norm_603d82e533de_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　贾鲁河流域县级人民政府应当按照城镇发展实际，统筹规划建设城镇污水收集和处理设施。 -/
def norm_603d82e533de_17 : Norm := ⟨"贾鲁河流域县级人民政府", "按照城镇发展实际，统筹规划建设城镇污水收集和处理设施", .require⟩
theorem cases_603d82e533de_17 : Cases norm_603d82e533de_17 .aligned .opposed := obligation _ _

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
-/
/- 原文节选　第七条　禹州市人民政府应当组织有关部门编制钧瓷文化保护发展规划。 -/
def norm_947351cf4aa2_7 : Norm := ⟨"禹州市人民政府", "组织有关部门编制钧瓷文化保护发展规划", .require⟩
theorem cases_947351cf4aa2_7 : Cases norm_947351cf4aa2_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当建立钧瓷文化专家智库，为钧瓷文化保护利用和传承发展工作提供咨询、论证、评审等专业意见。 -/
def norm_947351cf4aa2_8 : Norm := ⟨"市人民政府", "建立钧瓷文化专家智库，为钧瓷文化保护利用和传承发展工作提供咨询、论证、评审等专业意见", .require⟩
theorem cases_947351cf4aa2_8 : Cases norm_947351cf4aa2_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立钧瓷文化资源保护名录制度，并定期更新。 -/
def norm_947351cf4aa2_9 : Norm := ⟨"市人民政府", "建立钧瓷文化资源保护名录制度，并定期更新", .require⟩
theorem cases_947351cf4aa2_9 : Cases norm_947351cf4aa2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当对列入保护名录的钧瓷文化资源设置保护标志。 -/
def norm_947351cf4aa2_13 : Norm := ⟨"市人民政府", "对列入保护名录的钧瓷文化资源设置保护标志", .require⟩
theorem cases_947351cf4aa2_13 : Cases norm_947351cf4aa2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　禹州市人民政府应当对钧瓷文化资源相对集中、价值重大、保存完整的神垕古镇、禹县钧窑址、鸠山闵庄村等特定区域，实行区域性整体保护，制定保护和利用措施。 -/
def norm_947351cf4aa2_15 : Norm := ⟨"禹州市人民政府", "对钧瓷文化资源相对集中、价值重大、保存完整的神垕古镇、禹县钧窑址、鸠山闵庄村等特定区域，实行区域性整体保护，制定保护和利用措施", .require⟩
theorem cases_947351cf4aa2_15 : Cases norm_947351cf4aa2_15 .aligned .opposed := obligation _ _

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
-/
/- 原文节选　第七条　集中供热行政主管部门应当推动供热领域智能化建设，实现智慧供热和信息化监管。 -/
def norm_c1de39ad20a4_7 : Norm := ⟨"集中供热行政主管部门", "推动供热领域智能化建设，实现智慧供热和信息化监管", .require⟩
theorem cases_c1de39ad20a4_7 : Cases norm_c1de39ad20a4_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　集中供热行政主管部门应当会同发展改革、自然资源和规划、生态环境、交通运输等有关部门，组织编制本行政区域集中供热专项规划。 -/
def norm_c1de39ad20a4_9 : Norm := ⟨"集中供热行政主管部门", "会同发展改革、自然资源和规划、生态环境、交通运输等有关部门，组织编制本行政区域集中供热专项规划", .require⟩
theorem cases_c1de39ad20a4_9 : Cases norm_c1de39ad20a4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　发展改革部门应当依据集中供热专项规划，调整优化热源结构和布局，统筹安排热源建设和改造，协调保障集中供热的能源供应。 -/
def norm_c1de39ad20a4_10 : Norm := ⟨"发展改革部门", "依据集中供热专项规划，调整优化热源结构和布局，统筹安排热源建设和改造，协调保障集中供热的能源供应", .require⟩
theorem cases_c1de39ad20a4_10 : Cases norm_c1de39ad20a4_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　热生产企业应当在每年集中供热开始前三十日完成其供热范围内的机组、供热首站、供热管网等供热设施检查、维修、保养和更新改造，并做好燃料、机组和其他供热设施备品备件等储备工作，确保热源充足、稳定供应。 -/
def norm_c1de39ad20a4_20 : Norm := ⟨"热生产企业", "在每年集中供热开始前三十日完成其供热范围内的机组、供热首站、供热管网等供热设施检查、维修、保养和更新改造，并做好燃料、机组和其他供热设施备品备件等储备工作，确保热源充足、稳定供应", .require⟩
theorem cases_c1de39ad20a4_20 : Cases norm_c1de39ad20a4_20 .aligned .opposed := obligation _ _

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
-/
/- 原文节选　第九条　餐饮行业协会应当将餐厨垃圾依法投放、收集、运输、处理的要求纳入行业自律规范内容，推广减少餐厨垃圾的技术和方法，将餐饮企业落实法律、法规的情况纳入餐饮企业等级评定条件。 -/
def norm_00fb21695229_9 : Norm := ⟨"餐饮行业协会", "将餐厨垃圾依法投放、收集、运输、处理的要求纳入行业自律规范内容，推广减少餐厨垃圾的技术和方法，将餐饮企业落实法律、法规的情况纳入餐饮企业等级评定条件", .require⟩
theorem cases_00fb21695229_9 : Cases norm_00fb21695229_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　城市管理部门应当会同属地街道办事处、乡镇人民政府，按照方便就近投放和收集运输的原则，合理确定餐厨垃圾专用收集容器投放地点、数量等。 -/
def norm_00fb21695229_11 : Norm := ⟨"城市管理部门", "会同属地街道办事处、乡镇人民政府，按照方便就近投放和收集运输的原则，合理确定餐厨垃圾专用收集容器投放地点、数量等", .require⟩
theorem cases_00fb21695229_11 : Cases norm_00fb21695229_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城市管理部门应当会同有关部门制定餐厨垃圾收集、运输、处理应急预案，建立健全应急处理机制，确保在紧急或者特殊情况下餐厨垃圾的正常收集、运输、处理。 -/
def norm_00fb21695229_13 : Norm := ⟨"城市管理部门", "会同有关部门制定餐厨垃圾收集、运输、处理应急预案，建立健全应急处理机制，确保在紧急或者特殊情况下餐厨垃圾的正常收集、运输、处理", .require⟩
theorem cases_00fb21695229_13 : Cases norm_00fb21695229_13 .aligned .opposed := obligation _ _

end LocalLaw.Duty
