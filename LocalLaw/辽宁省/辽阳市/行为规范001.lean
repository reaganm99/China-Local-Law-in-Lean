import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
-/
/- 原文节选　第九条　文物行政主管部门应当加强文物保护的宣传教育，增强公众文物保护意识。 -/
def norm_43395950b01d_9 : Norm := ⟨"文物行政主管部门", "加强文物保护的宣传教育，增强公众文物保护意识", .require⟩
theorem cases_43395950b01d_9 : Cases norm_43395950b01d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县（市）区文物行政主管部门应当对本行政区域内的一般不可移动文物进行登记并公布。 -/
def norm_43395950b01d_15 : Norm := ⟨"县（市）区文物行政主管部门", "对本行政区域内的一般不可移动文物进行登记并公布", .require⟩
theorem cases_43395950b01d_15 : Cases norm_43395950b01d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　文物行政主管部门应当依据政府审定的不可移动文物名录，及时向规划、房屋征收等主管部门和土地储备机构通报本行政区域内不可移动文物的名称、位置、保护级别、保护措施和期限等情况。 -/
def norm_43395950b01d_17 : Norm := ⟨"文物行政主管部门", "依据政府审定的不可移动文物名录，及时向规划、房屋征收等主管部门和土地储备机构通报本行政区域内不可移动文物的名称、位置、保护级别、保护措施和期限等情况", .require⟩
theorem cases_43395950b01d_17 : Cases norm_43395950b01d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　文物行政主管部门应当履行职责，建立不可移动文物保护的监督管理制度。 -/
def norm_43395950b01d_26 : Norm := ⟨"文物行政主管部门", "履行职责，建立不可移动文物保护的监督管理制度", .require⟩
theorem cases_43395950b01d_26 : Cases norm_43395950b01d_26 .aligned .opposed := obligation _ _

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
-/
/- 原文节选　第五条　各级机关和有关部门应当依照法定权限和程序及时对涉及市场准入、投资经营等营商环境建设方面的法规、规章、规范性文件以及各类行政审批项目进行清理，并将清理结果在各自权限内及时向社会公布。 -/
def norm_f0533ce8fba7_5 : Norm := ⟨"各级机关和有关部门", "依照法定权限和程序及时对涉及市场准入、投资经营等营商环境建设方面的法规、规章、规范性文件以及各类行政审批项目进行清理，并将清理结果在各自权限内及时向社会公布", .require⟩
theorem cases_f0533ce8fba7_5 : Cases norm_f0533ce8fba7_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　有关行业主管部门应当规范中介服务收费，加强中介服务收费监督管理。 -/
def norm_f0533ce8fba7_13 : Norm := ⟨"有关行业主管部门", "规范中介服务收费，加强中介服务收费监督管理", .require⟩
theorem cases_f0533ce8fba7_13 : Cases norm_f0533ce8fba7_13 .aligned .opposed := obligation _ _

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
-/
/- 原文节选　第十条　市人民政府应当建立历史文化名城保护名录。 -/
def norm_645ab9e87136_10 : Norm := ⟨"市人民政府", "建立历史文化名城保护名录", .require⟩
theorem cases_645ab9e87136_10 : Cases norm_645ab9e87136_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当制定历史建筑年度修缮计划，并向社会公布。 -/
def norm_645ab9e87136_24 : Norm := ⟨"市人民政府", "制定历史建筑年度修缮计划，并向社会公布", .require⟩
theorem cases_645ab9e87136_24 : Cases norm_645ab9e87136_24 .aligned .opposed := obligation _ _

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
-/
/- 原文节选　第十五条　城乡规划主管部门应当适时组织编制城市、镇总体规划层次的城市设计。 -/
def norm_bfe44ea86808_15 : Norm := ⟨"城乡规划主管部门", "适时组织编制城市、镇总体规划层次的城市设计", .require⟩
theorem cases_bfe44ea86808_15 : Cases norm_bfe44ea86808_15 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　城乡规划主管部门应当会同城市管理综合执法部门建立信息共享制度和执法联动机制，加强对城乡规划工作的监督检查和对违法建设的查处。 -/
def norm_bfe44ea86808_52 : Norm := ⟨"城乡规划主管部门", "会同城市管理综合执法部门建立信息共享制度和执法联动机制，加强对城乡规划工作的监督检查和对违法建设的查处", .require⟩
theorem cases_bfe44ea86808_52 : Cases norm_bfe44ea86808_52 .aligned .opposed := obligation _ _

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
-/
/- 原文节选　第二十九条　环境卫生作业单位应当按照作业规范定时清扫，保证道路及其他公共场所的整洁，并提高湿式作业率和机械化清扫率。 -/
def norm_3e34c64940f9_29 : Norm := ⟨"环境卫生作业单位", "按照作业规范定时清扫，保证道路及其他公共场所的整洁，并提高湿式作业率和机械化清扫率", .require⟩
theorem cases_3e34c64940f9_29 : Cases norm_3e34c64940f9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　建设单位应当按照城市环境卫生标准配套建设环境卫生设施。 -/
def norm_3e34c64940f9_36 : Norm := ⟨"建设单位", "按照城市环境卫生标准配套建设环境卫生设施", .require⟩
theorem cases_3e34c64940f9_36 : Cases norm_3e34c64940f9_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市市容和环境卫生行政主管部门应当统一规划生活垃圾、餐厨垃圾、建筑垃圾等处理场所，并组织实施。 -/
def norm_3e34c64940f9_37 : Norm := ⟨"城市市容和环境卫生行政主管部门", "统一规划生活垃圾、餐厨垃圾、建筑垃圾等处理场所，并组织实施", .require⟩
theorem cases_3e34c64940f9_37 : Cases norm_3e34c64940f9_37 .aligned .opposed := obligation _ _

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
-/
/- 原文节选　第七条　公民应当做到爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献。 -/
def norm_94b247d91894_7 : Norm := ⟨"公民", "做到爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献", .require⟩
theorem cases_94b247d91894_7 : Cases norm_94b247d91894_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公安机关交通管理部门应当加强交通出行文明行为宣传，建设实时、全覆盖的道路监控系统，实现城市道路交通管理执法的常态化，及时依法查处交通违法行为。 -/
def norm_94b247d91894_24 : Norm := ⟨"公安机关交通管理部门", "加强交通出行文明行为宣传，建设实时、全覆盖的道路监控系统，实现城市道路交通管理执法的常态化，及时依法查处交通违法行为", .require⟩
theorem cases_94b247d91894_24 : Cases norm_94b247d91894_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市管理部门应当对城市管理中带有普遍性、经常性的不文明行为加强监督管理，及时依法查处破坏市容环境、损坏公共设施、毁损绿地等违法行为。 -/
def norm_94b247d91894_25 : Norm := ⟨"城市管理部门", "对城市管理中带有普遍性、经常性的不文明行为加强监督管理，及时依法查处破坏市容环境、损坏公共设施、毁损绿地等违法行为", .require⟩
theorem cases_94b247d91894_25 : Cases norm_94b247d91894_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　教育行政部门和教育机构应当开展文明行为、文明礼仪教育，将文明行为纳入师德建设和学生德育工作中，培养文明习惯。 -/
def norm_94b247d91894_26 : Norm := ⟨"教育行政部门和教育机构", "开展文明行为、文明礼仪教育，将文明行为纳入师德建设和学生德育工作中，培养文明习惯", .require⟩
theorem cases_94b247d91894_26 : Cases norm_94b247d91894_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　有关行政执法部门应当建立和完善举报制度，依法及时处理不文明违法行为，并按照有关规定向举报人反馈处理结果，为举报人保密。 -/
def norm_94b247d91894_29 : Norm := ⟨"有关行政执法部门", "建立和完善举报制度，依法及时处理不文明违法行为，并按照有关规定向举报人反馈处理结果，为举报人保密", .require⟩
theorem cases_94b247d91894_29 : Cases norm_94b247d91894_29 .aligned .opposed := obligation _ _

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
-/
/- 原文节选　第十二条　市人民政府应当制定有利于旅游业持续健康发展的产业政策，开展跨区域旅游合作，促进周边城市之间的旅游资源共享、线路互联、客源互送、联合推广。 -/
def norm_a1555adecda5_12 : Norm := ⟨"市人民政府", "制定有利于旅游业持续健康发展的产业政策，开展跨区域旅游合作，促进周边城市之间的旅游资源共享、线路互联、客源互送、联合推广", .require⟩
theorem cases_a1555adecda5_12 : Cases norm_a1555adecda5_12 .aligned .opposed := obligation _ _

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
-/
/- 原文节选　第七条　民营经济组织应当践行社会主义核心价值观，合法经营，诚实守信，依法履行环境保护、安全生产、职工权益保障等责任，维护社会公共利益。 -/
def norm_ff4d8589746a_7 : Norm := ⟨"民营经济组织", "践行社会主义核心价值观，合法经营，诚实守信，依法履行环境保护、安全生产、职工权益保障等责任，维护社会公共利益", .require⟩
theorem cases_ff4d8589746a_7 : Cases norm_ff4d8589746a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当制定支持激励政策，按照有关政策鼓励民营经济组织中的个体工商户转型为企业，推动企业规范升级为规模以上企业，支持企业改制设立股份公司，引导有条件的企业建立现代企业制度。 -/
def norm_ff4d8589746a_16 : Norm := ⟨"市人民政府", "制定支持激励政策，按照有关政策鼓励民营经济组织中的个体工商户转型为企业，推动企业规范升级为规模以上企业，支持企业改制设立股份公司，引导有条件的企业建立现代企业制度", .require⟩
theorem cases_ff4d8589746a_16 : Cases norm_ff4d8589746a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当促进民营经济组织集聚集约，加快产业集群壮大提升，增强民营经济组织配套能力，相互助力、协同发展。 -/
def norm_ff4d8589746a_17 : Norm := ⟨"各级人民政府", "促进民营经济组织集聚集约，加快产业集群壮大提升，增强民营经济组织配套能力，相互助力、协同发展", .require⟩
theorem cases_ff4d8589746a_17 : Cases norm_ff4d8589746a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公安机关应当对恶意损毁民营经济组织声誉或者干扰民营经济组织正常生产经营活动，以及侵害生产经营者人身安全、财产安全等违法行为，及时依法处置，保障民营经济组织的正常生产经营秩序。 -/
def norm_ff4d8589746a_28 : Norm := ⟨"公安机关", "对恶意损毁民营经济组织声誉或者干扰民营经济组织正常生产经营活动，以及侵害生产经营者人身安全、财产安全等违法行为，及时依法处置，保障民营经济组织的正常生产经营秩序", .require⟩
theorem cases_ff4d8589746a_28 : Cases norm_ff4d8589746a_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　行政机关不得为民营经济组织指定或者变相指定中介服务机构。 -/
def norm_ff4d8589746a_31 : Norm := ⟨"行政机关", "为民营经济组织指定或者变相指定中介服务机构", .forbid⟩
theorem cases_ff4d8589746a_31 : Cases norm_ff4d8589746a_31 .opposed .aligned := prohibition _ _

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
-/
/- 原文节选　第六条　市人民政府应当及时组织制定汤河水库饮用水水源保护区水环境保护、水资源保护等专项规划，组织实施水污染防治、水资源保护和水生态修复工程，持续改善水环境质量。 -/
def norm_474d8c5b5e06_6 : Norm := ⟨"市人民政府", "及时组织制定汤河水库饮用水水源保护区水环境保护、水资源保护等专项规划，组织实施水污染防治、水资源保护和水生态修复工程，持续改善水环境质量", .require⟩
theorem cases_474d8c5b5e06_6 : Cases norm_474d8c5b5e06_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　水源所在地的县级人民政府应当在一级保护区、二级保护区及准保护区边界设立明确的地理界标，并在显著位置设立警示标志。 -/
def norm_474d8c5b5e06_8 : Norm := ⟨"水源所在地的县级人民政府", "在一级保护区、二级保护区及准保护区边界设立明确的地理界标，并在显著位置设立警示标志", .require⟩
theorem cases_474d8c5b5e06_8 : Cases norm_474d8c5b5e06_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　二级保护区及准保护区所在地的县级人民政府应当建立经济社会与生态文明相协调的发展模式，鼓励和引导群众转变生产生活方式，建立生态型产业体系，提倡发展绿色、有机农业，推广生物防治病虫害等先进的农业生产技术，实施农药、化肥减施工程，减少种植业水污染物排放。 -/
def norm_474d8c5b5e06_13 : Norm := ⟨"二级保护区及准保护区所在地的县级人民政府", "建立经济社会与生态文明相协调的发展模式，鼓励和引导群众转变生产生活方式，建立生态型产业体系，提倡发展绿色、有机农业，推广生物防治病虫害等先进的农业生产技术，实施农药、化肥减施工程，减少种植业水污染物排放", .require⟩
theorem cases_474d8c5b5e06_13 : Cases norm_474d8c5b5e06_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　一级保护区所在地的县级人民政府应当设置隔离设施和标识，实行封闭式管理。 -/
def norm_474d8c5b5e06_14 : Norm := ⟨"一级保护区所在地的县级人民政府", "设置隔离设施和标识，实行封闭式管理", .require⟩
theorem cases_474d8c5b5e06_14 : Cases norm_474d8c5b5e06_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生态环境部门应当加强对水源保护区、准保护区内污染物排放情况的监督检查。 -/
def norm_474d8c5b5e06_21 : Norm := ⟨"生态环境部门", "加强对水源保护区、准保护区内污染物排放情况的监督检查", .require⟩
theorem cases_474d8c5b5e06_21 : Cases norm_474d8c5b5e06_21 .aligned .opposed := obligation _ _

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
-/
/- 原文节选　第十六条　生产经营者应当严格执行限制商品过度包装的国家标准，减少包装材料的过度使用和包装性废物的产生，优先使用可循环利用的包装材料。 -/
def norm_83e6d764a761_16 : Norm := ⟨"生产经营者", "严格执行限制商品过度包装的国家标准，减少包装材料的过度使用和包装性废物的产生，优先使用可循环利用的包装材料", .require⟩
theorem cases_83e6d764a761_16 : Cases norm_83e6d764a761_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市住房和城乡建设部门应当制定本市生活垃圾分类指导目录和分类投放指南，并向社会公布。 -/
def norm_83e6d764a761_18 : Norm := ⟨"市住房和城乡建设部门", "制定本市生活垃圾分类指导目录和分类投放指南，并向社会公布", .require⟩
theorem cases_83e6d764a761_18 : Cases norm_83e6d764a761_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　住房和城乡建设部门应当会同有关部门建立本市的生活垃圾分类收集、运输和处置体系。 -/
def norm_83e6d764a761_24 : Norm := ⟨"住房和城乡建设部门", "会同有关部门建立本市的生活垃圾分类收集、运输和处置体系", .require⟩
theorem cases_83e6d764a761_24 : Cases norm_83e6d764a761_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　住房和城乡建设部门应当制定生活垃圾收集、运输、处置应急预案，以应对因突发事件等原因导致收集、运输、处置单位停止对生活垃圾进行收集、运输、处置的紧急情况。 -/
def norm_83e6d764a761_26 : Norm := ⟨"住房和城乡建设部门", "制定生活垃圾收集、运输、处置应急预案，以应对因突发事件等原因导致收集、运输、处置单位停止对生活垃圾进行收集、运输、处置的紧急情况", .require⟩
theorem cases_83e6d764a761_26 : Cases norm_83e6d764a761_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　住房和城乡建设部门应当会同公安机关交通管理部门、交通运输部门合理确定生活垃圾分类收集、运输路线、作业时间，并向社会进行公示。 -/
def norm_83e6d764a761_28 : Norm := ⟨"住房和城乡建设部门", "会同公安机关交通管理部门、交通运输部门合理确定生活垃圾分类收集、运输路线、作业时间，并向社会进行公示", .require⟩
theorem cases_83e6d764a761_28 : Cases norm_83e6d764a761_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县（市）区人民政府应当支持农村地区采取堆肥、发展生物质能源等方式对本地区产生的生活垃圾就近就地进行无害化处置和资源化利用。 -/
def norm_83e6d764a761_33 : Norm := ⟨"县（市）区人民政府", "支持农村地区采取堆肥、发展生物质能源等方式对本地区产生的生活垃圾就近就地进行无害化处置和资源化利用", .require⟩
theorem cases_83e6d764a761_33 : Cases norm_83e6d764a761_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　住房和城乡建设部门应当会同商务、生态环境、市场监督等部门建立生活垃圾分类全过程管理信息系统，推动生活垃圾收集、运输、处置的全流程监控。 -/
def norm_83e6d764a761_35 : Norm := ⟨"住房和城乡建设部门", "会同商务、生态环境、市场监督等部门建立生活垃圾分类全过程管理信息系统，推动生活垃圾收集、运输、处置的全流程监控", .require⟩
theorem cases_83e6d764a761_35 : Cases norm_83e6d764a761_35 .aligned .opposed := obligation _ _

end LocalLaw.Duty
