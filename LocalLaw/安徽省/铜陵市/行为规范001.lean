import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
-/
/- 原文节选　第五条　住宅电梯使用单位应当遵守本条例和其他有关法律、法规，建立、健全住宅电梯安全责任制度，确保使用安全。 -/
def norm_4863eca0bb04_5 : Norm := ⟨"住宅电梯使用单位", "遵守本条例和其他有关法律、法规，建立、健全住宅电梯安全责任制度，确保使用安全", .require⟩
theorem cases_4863eca0bb04_5 : Cases norm_4863eca0bb04_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　建设单位应当依据建设工程设计单位的设计要求采购住宅电梯。 -/
def norm_4863eca0bb04_9 : Norm := ⟨"建设单位", "依据建设工程设计单位的设计要求采购住宅电梯", .require⟩
theorem cases_4863eca0bb04_9 : Cases norm_4863eca0bb04_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　建设单位应当实现住宅电梯轿厢内的公共移动通信网络信号覆盖，安装电梯故障监测系统。 -/
def norm_4863eca0bb04_10 : Norm := ⟨"建设单位", "实现住宅电梯轿厢内的公共移动通信网络信号覆盖，安装电梯故障监测系统", .require⟩
theorem cases_4863eca0bb04_10 : Cases norm_4863eca0bb04_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　使用单位应当履行住宅电梯安全管理义务，对住宅电梯使用安全负责。 -/
def norm_4863eca0bb04_15 : Norm := ⟨"使用单位", "履行住宅电梯安全管理义务，对住宅电梯使用安全负责", .require⟩
theorem cases_4863eca0bb04_15 : Cases norm_4863eca0bb04_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　特种设备安全监督管理部门应当依照《中华人民共和国特种设备安全法》等有关法律法规的规定，加强对住宅电梯安全的监督管理。 -/
def norm_4863eca0bb04_23 : Norm := ⟨"特种设备安全监督管理部门", "依照《中华人民共和国特种设备安全法》等有关法律法规的规定，加强对住宅电梯安全的监督管理", .require⟩
theorem cases_4863eca0bb04_23 : Cases norm_4863eca0bb04_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　特种设备安全监督管理部门应当定期组织对住宅电梯制造、维护保养、使用单位进行质量安全信用评价并建立信用档案，方便社会查询。 -/
def norm_4863eca0bb04_24 : Norm := ⟨"特种设备安全监督管理部门", "定期组织对住宅电梯制造、维护保养、使用单位进行质量安全信用评价并建立信用档案，方便社会查询", .require⟩
theorem cases_4863eca0bb04_24 : Cases norm_4863eca0bb04_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　住房和城乡建设部门应当把住宅电梯使用单位质量安全信用评价结果纳入物业服务企业服务质量考核范围。 -/
def norm_4863eca0bb04_25 : Norm := ⟨"住房和城乡建设部门", "把住宅电梯使用单位质量安全信用评价结果纳入物业服务企业服务质量考核范围", .require⟩
theorem cases_4863eca0bb04_25 : Cases norm_4863eca0bb04_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　特种设备安全监督管理部门与公安部门应当以“110”平台为基础，联合建立健全电梯应急处置快速反应机制。 -/
def norm_4863eca0bb04_26 : Norm := ⟨"特种设备安全监督管理部门与公安部门", "以“110”平台为基础，联合建立健全电梯应急处置快速反应机制", .require⟩
theorem cases_4863eca0bb04_26 : Cases norm_4863eca0bb04_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　特种设备安全监督管理部门及其他有关部门应当建立电梯安全投诉和举报制度，公布投诉、举报电话。 -/
def norm_4863eca0bb04_27 : Norm := ⟨"特种设备安全监督管理部门及其他有关部门", "建立电梯安全投诉和举报制度，公布投诉、举报电话", .require⟩
theorem cases_4863eca0bb04_27 : Cases norm_4863eca0bb04_27 .aligned .opposed := obligation _ _

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
-/
/- 原文节选　第十七条　公安机关应当建立养犬管理电子档案，与农业农村、城市管理行政执法、市场监督管理、卫生健康等部门信息共享。 -/
def norm_50f446337642_17 : Norm := ⟨"公安机关", "建立养犬管理电子档案，与农业农村、城市管理行政执法、市场监督管理、卫生健康等部门信息共享", .require⟩
theorem cases_50f446337642_17 : Cases norm_50f446337642_17 .aligned .opposed := obligation _ _

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
-/
/- 原文节选　第四条　市和县级人民政府应当保障城市公共汽车客运服务设施用地。 -/
def norm_aac4e6e41bc1_4 : Norm := ⟨"市和县级人民政府", "保障城市公共汽车客运服务设施用地", .require⟩
theorem cases_aac4e6e41bc1_4 : Cases norm_aac4e6e41bc1_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　交通运输主管部门应当将需要独立建设的城市公共汽车客运服务设施的建设、改造项目申报纳入年度政府投资计划。 -/
def norm_aac4e6e41bc1_6 : Norm := ⟨"交通运输主管部门", "将需要独立建设的城市公共汽车客运服务设施的建设、改造项目申报纳入年度政府投资计划", .require⟩
theorem cases_aac4e6e41bc1_6 : Cases norm_aac4e6e41bc1_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和县级人民政府应当推进城市公共汽车客运智能化建设，优化公众出行信息服务、智能支付、车辆运营调度管理、安全监控和应急处置等信息化系统，加快智慧公共汽车客运发展。 -/
def norm_aac4e6e41bc1_8 : Norm := ⟨"市和县级人民政府", "推进城市公共汽车客运智能化建设，优化公众出行信息服务、智能支付、车辆运营调度管理、安全监控和应急处置等信息化系统，加快智慧公共汽车客运发展", .require⟩
theorem cases_aac4e6e41bc1_8 : Cases norm_aac4e6e41bc1_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城市公共汽车客运服务设施的管理单位应当对场站等服务设施进行日常维护，定期进行维修、保养、保洁，保持其技术状况、安全性能符合国家标准。 -/
def norm_aac4e6e41bc1_9 : Norm := ⟨"城市公共汽车客运服务设施的管理单位", "对场站等服务设施进行日常维护，定期进行维修、保养、保洁，保持其技术状况、安全性能符合国家标准", .require⟩
theorem cases_aac4e6e41bc1_9 : Cases norm_aac4e6e41bc1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　交通运输主管部门应当定期组织城市公共汽车客运客流调查和线路普查，对线网布局状况进行评估，充分征求各方意见，提出优化方案，并向社会公布。 -/
def norm_aac4e6e41bc1_10 : Norm := ⟨"交通运输主管部门", "定期组织城市公共汽车客运客流调查和线路普查，对线网布局状况进行评估，充分征求各方意见，提出优化方案，并向社会公布", .require⟩
theorem cases_aac4e6e41bc1_10 : Cases norm_aac4e6e41bc1_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　财政部门应当会同交通运输等部门建立健全城市公共汽车客运成本规制办法，合理界定补贴范围和补贴成本。 -/
def norm_aac4e6e41bc1_21 : Norm := ⟨"财政部门", "会同交通运输等部门建立健全城市公共汽车客运成本规制办法，合理界定补贴范围和补贴成本", .require⟩
theorem cases_aac4e6e41bc1_21 : Cases norm_aac4e6e41bc1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市公共汽车客运经营企业应当建立健全职工工资、福利待遇与本地经济社会发展水平、劳动力市场价格相适应的调整机制，保障从业人员合法权益。 -/
def norm_aac4e6e41bc1_22 : Norm := ⟨"城市公共汽车客运经营企业", "建立健全职工工资、福利待遇与本地经济社会发展水平、劳动力市场价格相适应的调整机制，保障从业人员合法权益", .require⟩
theorem cases_aac4e6e41bc1_22 : Cases norm_aac4e6e41bc1_22 .aligned .opposed := obligation _ _

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
-/
/- 原文节选　第十条　城市生活污水排放主管部门应当按照排水行为影响城镇排水与污水处理设施安全运行的程度，建立分级分类管理制度，对排水户进行分级分类管理。 -/
def norm_0ab94f3eed60_10 : Norm := ⟨"城市生活污水排放主管部门", "按照排水行为影响城镇排水与污水处理设施安全运行的程度，建立分级分类管理制度，对排水户进行分级分类管理", .require⟩
theorem cases_0ab94f3eed60_10 : Cases norm_0ab94f3eed60_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市生活污水排放主管部门应当结合排水户分级分类情况，通过“双随机、一公开”方式，对排水户排放生活污水以及排放设施运行情况实施监督检查。 -/
def norm_0ab94f3eed60_14 : Norm := ⟨"城市生活污水排放主管部门", "结合排水户分级分类情况，通过“双随机、一公开”方式，对排水户排放生活污水以及排放设施运行情况实施监督检查", .require⟩
theorem cases_0ab94f3eed60_14 : Cases norm_0ab94f3eed60_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市生活污水排放设施维护运营单位应当向社会公示本单位运营管理责任范围、责任人员名单和联系方式，接受社会的监督。 -/
def norm_0ab94f3eed60_17 : Norm := ⟨"城市生活污水排放设施维护运营单位", "向社会公示本单位运营管理责任范围、责任人员名单和联系方式，接受社会的监督", .require⟩
theorem cases_0ab94f3eed60_17 : Cases norm_0ab94f3eed60_17 .aligned .opposed := obligation _ _

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
-/
/- 原文节选　第十条　市城乡规划行政主管部门应当会同城市绿化行政主管部门根据城市绿地系统规划、控制性详细规划，确定各类城市绿地的控制线（以下简称城市绿线），经市人民政府批准后，向社会公布，接受公众监督。 -/
def norm_118ab32d3244_10 : Norm := ⟨"市城乡规划行政主管部门", "会同城市绿化行政主管部门根据城市绿地系统规划、控制性详细规划，确定各类城市绿地的控制线（以下简称城市绿线），经市人民政府批准后，向社会公布，接受公众监督", .require⟩
theorem cases_118ab32d3244_10 : Cases norm_118ab32d3244_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城市绿化行政主管部门应当加强城市绿化资源调查、监测，完善城市绿化管理信息系统，建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预警防控体系。 -/
def norm_118ab32d3244_29 : Norm := ⟨"城市绿化行政主管部门", "加强城市绿化资源调查、监测，完善城市绿化管理信息系统，建立植物疫情监测预报网络，编制绿化防灾应急预案，健全有害生物预警防控体系", .require⟩
theorem cases_118ab32d3244_29 : Cases norm_118ab32d3244_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市绿化行政主管部门应当加强对城市绿化建设、保护和管理的监督检查，建立日常巡查和投诉举报制度，会同相关部门建立健全信息共享的协作机制，落实保护和管理职责。 -/
def norm_118ab32d3244_30 : Norm := ⟨"城市绿化行政主管部门", "加强对城市绿化建设、保护和管理的监督检查，建立日常巡查和投诉举报制度，会同相关部门建立健全信息共享的协作机制，落实保护和管理职责", .require⟩
theorem cases_118ab32d3244_30 : Cases norm_118ab32d3244_30 .aligned .opposed := obligation _ _

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
-/
/- 原文节选　第十条　市人民政府文物行政主管部门应当定期组织县、区人民政府文物行政主管部门开展工业遗产普查工作。 -/
def norm_6215f8bd69db_10 : Norm := ⟨"市人民政府文物行政主管部门", "定期组织县、区人民政府文物行政主管部门开展工业遗产普查工作", .require⟩
theorem cases_6215f8bd69db_10 : Cases norm_6215f8bd69db_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府文物行政主管部门应当根据普查结果和社会推荐情况，提出工业遗产初步名录，组织相关部门、相关领域专家进行评审，并征求社会公众意见后，报市人民政府批准公布。 -/
def norm_6215f8bd69db_13 : Norm := ⟨"市人民政府文物行政主管部门", "根据普查结果和社会推荐情况，提出工业遗产初步名录，组织相关部门、相关领域专家进行评审，并征求社会公众意见后，报市人民政府批准公布", .require⟩
theorem cases_6215f8bd69db_13 : Cases norm_6215f8bd69db_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府文物行政主管部门应当会同市人民政府城乡规划行政主管部门编制工业遗产保护与利用规划，划定保护范围和建设控制地带，经市人民政府城乡规划委员会审查后，报市人民政府批准公布实施。 -/
def norm_6215f8bd69db_16 : Norm := ⟨"市人民政府文物行政主管部门", "会同市人民政府城乡规划行政主管部门编制工业遗产保护与利用规划，划定保护范围和建设控制地带，经市人民政府城乡规划委员会审查后，报市人民政府批准公布实施", .require⟩
theorem cases_6215f8bd69db_16 : Cases norm_6215f8bd69db_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府文物行政主管部门应当与保护责任人签订工业遗产保护协议，明确相关责任与义务。 -/
def norm_6215f8bd69db_18 : Norm := ⟨"市人民政府文物行政主管部门", "与保护责任人签订工业遗产保护协议，明确相关责任与义务", .require⟩
theorem cases_6215f8bd69db_18 : Cases norm_6215f8bd69db_18 .aligned .opposed := obligation _ _

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
-/
/- 原文节选　第七条　企业事业单位和其他生产经营者应当自觉履行扬尘污染防治义务，采取有效措施防止、减少扬尘污染，对污染所造成的损害依法承担责任。 -/
def norm_94eb813a40e6_7 : Norm := ⟨"企业事业单位和其他生产经营者", "自觉履行扬尘污染防治义务，采取有效措施防止、减少扬尘污染，对污染所造成的损害依法承担责任", .require⟩
theorem cases_94eb813a40e6_7 : Cases norm_94eb813a40e6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位应当在施工承包合同中明确施工单位扬尘污染防治责任，将防治费用列入工程安全文明施工措施费，作为不可竞争费用列入工程成本，并在开工前足额支付给施工单位。 -/
def norm_94eb813a40e6_13 : Norm := ⟨"建设单位", "在施工承包合同中明确施工单位扬尘污染防治责任，将防治费用列入工程安全文明施工措施费，作为不可竞争费用列入工程成本，并在开工前足额支付给施工单位", .require⟩
theorem cases_94eb813a40e6_13 : Cases norm_94eb813a40e6_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　生态环境行政主管部门和其他负有扬尘污染防治监督管理职责的部门应当根据社会经济发展状况和扬尘污染防治工作需要，建设与完善扬尘污染监控、监测网络，实行扬尘污染防治监管信息互联互通。 -/
def norm_94eb813a40e6_28 : Norm := ⟨"生态环境行政主管部门和其他负有扬尘污染防治监督管理职责的部门", "根据社会经济发展状况和扬尘污染防治工作需要，建设与完善扬尘污染监控、监测网络，实行扬尘污染防治监管信息互联互通", .require⟩
theorem cases_94eb813a40e6_28 : Cases norm_94eb813a40e6_28 .aligned .opposed := obligation _ _

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
-/
/- 原文节选　第七条　公民应当遵纪守法、明礼尚德，遵循社会公德、职业道德、家庭美德，提升个人品德，做到爱国、敬业、诚信、友善。 -/
def norm_96e99a09e514_7 : Norm := ⟨"公民", "遵纪守法、明礼尚德，遵循社会公德、职业道德、家庭美德，提升个人品德，做到爱国、敬业、诚信、友善", .require⟩
theorem cases_96e99a09e514_7 : Cases norm_96e99a09e514_7 .aligned .opposed := obligation _ _

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
-/
/- 原文节选　第十六条　申请人应当委托具有法定资质的设计单位，编制加装电梯设计方案和施工图设计文件。 -/
def norm_39a349172ede_16 : Norm := ⟨"申请人", "委托具有法定资质的设计单位，编制加装电梯设计方案和施工图设计文件", .require⟩
theorem cases_39a349172ede_16 : Cases norm_39a349172ede_16 .aligned .opposed := obligation _ _

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
-/
/- 原文节选　第五条　市人民政府应当加强对生活垃圾源头减量和分类管理工作的领导，建立生活垃圾分类管理工作综合协调机制，统筹协调生活垃圾管理工作。 -/
def norm_31ab88d00845_5 : Norm := ⟨"市人民政府", "加强对生活垃圾源头减量和分类管理工作的领导，建立生活垃圾分类管理工作综合协调机制，统筹协调生活垃圾管理工作", .require⟩
theorem cases_31ab88d00845_5 : Cases norm_31ab88d00845_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　本市各级人民政府及其相关部门应当采取有效措施，加强生活垃圾源头减量、全程分类管理、资源化利用的宣传教育，提高市民生活垃圾分类意识，普及生活垃圾分类知识。 -/
def norm_31ab88d00845_9 : Norm := ⟨"本市各级人民政府及其相关部门", "采取有效措施，加强生活垃圾源头减量、全程分类管理、资源化利用的宣传教育，提高市民生活垃圾分类意识，普及生活垃圾分类知识", .require⟩
theorem cases_31ab88d00845_9 : Cases norm_31ab88d00845_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　单位和个人应当遵守生活垃圾管理规定，减少生活垃圾的产生，履行生活垃圾分类投放义务。 -/
def norm_31ab88d00845_10 : Norm := ⟨"单位和个人", "遵守生活垃圾管理规定，减少生活垃圾的产生，履行生活垃圾分类投放义务", .require⟩
theorem cases_31ab88d00845_10 : Cases norm_31ab88d00845_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府市容环境卫生主管部门应当按照国家、省市有关规定，制定收集容器配备、更新办法和投放站点、收集容器使用指南，明确收集容器放置、标示、标识要求，并向社会公布。 -/
def norm_31ab88d00845_19 : Norm := ⟨"市人民政府市容环境卫生主管部门", "按照国家、省市有关规定，制定收集容器配备、更新办法和投放站点、收集容器使用指南，明确收集容器放置、标示、标识要求，并向社会公布", .require⟩
theorem cases_31ab88d00845_19 : Cases norm_31ab88d00845_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府商务部门应当建立与再生资源利用相协调的回收管理机制，采集、公布回收利用相关数据。 -/
def norm_31ab88d00845_30 : Norm := ⟨"市人民政府商务部门", "建立与再生资源利用相协调的回收管理机制，采集、公布回收利用相关数据", .require⟩
theorem cases_31ab88d00845_30 : Cases norm_31ab88d00845_30 .aligned .opposed := obligation _ _

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
-/
/- 原文节选　第十条　文化和旅游主管部门应当根据代表性项目的属性、特点以及存续状况，实行记忆性保护、抢救性保护、传承性保护、生产性保护、区域性整体保护等分类保护。 -/
def norm_474061609a1e_10 : Norm := ⟨"文化和旅游主管部门", "根据代表性项目的属性、特点以及存续状况，实行记忆性保护、抢救性保护、传承性保护、生产性保护、区域性整体保护等分类保护", .require⟩
theorem cases_474061609a1e_10 : Cases norm_474061609a1e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　人力资源和社会保障部门应当指导具有职称评审权限的行业主管部门、用人单位等，帮助代表性传承人按照有关规定申报相应的专业技术职称、技能人才认定。 -/
def norm_474061609a1e_11 : Norm := ⟨"人力资源和社会保障部门", "指导具有职称评审权限的行业主管部门、用人单位等，帮助代表性传承人按照有关规定申报相应的专业技术职称、技能人才认定", .require⟩
theorem cases_474061609a1e_11 : Cases norm_474061609a1e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　教育和体育部门应当组织中小学校开展非物质文化遗产教育活动，将具有本地特色的非物质文化遗产知识纳入素质教育内容。 -/
def norm_474061609a1e_16 : Norm := ⟨"教育和体育部门", "组织中小学校开展非物质文化遗产教育活动，将具有本地特色的非物质文化遗产知识纳入素质教育内容", .require⟩
theorem cases_474061609a1e_16 : Cases norm_474061609a1e_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　文化和旅游主管部门应当建立保护单位和代表性传承人履职评估制度，定期对保护单位和代表性传承人履行保护职责情况和项目传承情况开展评估。 -/
def norm_474061609a1e_20 : Norm := ⟨"文化和旅游主管部门", "建立保护单位和代表性传承人履职评估制度，定期对保护单位和代表性传承人履行保护职责情况和项目传承情况开展评估", .require⟩
theorem cases_474061609a1e_20 : Cases norm_474061609a1e_20 .aligned .opposed := obligation _ _

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
-/
/- 原文节选　第七条　城市管理部门应当督促依法确定的餐厨垃圾收集、运输、处置企业履行义务，指导其与餐厨垃圾产生者签订收运处置服务协议，约定双方的权利和义务。 -/
def norm_0a50ec50996c_7 : Norm := ⟨"城市管理部门", "督促依法确定的餐厨垃圾收集、运输、处置企业履行义务，指导其与餐厨垃圾产生者签订收运处置服务协议，约定双方的权利和义务", .require⟩
theorem cases_0a50ec50996c_7 : Cases norm_0a50ec50996c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市城市管理部门应当建立餐厨垃圾收集、运输、处置联单制度。 -/
def norm_0a50ec50996c_11 : Norm := ⟨"市城市管理部门", "建立餐厨垃圾收集、运输、处置联单制度", .require⟩
theorem cases_0a50ec50996c_11 : Cases norm_0a50ec50996c_11 .aligned .opposed := obligation _ _

end LocalLaw.Duty
