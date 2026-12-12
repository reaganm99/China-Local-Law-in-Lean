import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
-/
/- 原文节选　第五十四条　调查委员会应当向自治州人民代表大会提出调查报告。 -/
def norm_ff1f610a09ca_54 : Norm := ⟨"调查委员会", "向自治州人民代表大会提出调查报告", .require⟩
theorem cases_ff1f610a09ca_54 : Cases norm_ff1f610a09ca_54 .aligned .opposed := obligation _ _

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
-/
/- 原文节选　第四条　自治州人民政府应当加强对保护区管理工作的领导，将保护区发展规划纳入自治州国民经济和社会发展规划，并与塔里木河流域综合治理规划相协调。 -/
def norm_587681fe5ce2_4 : Norm := ⟨"自治州人民政府", "加强对保护区管理工作的领导，将保护区发展规划纳入自治州国民经济和社会发展规划，并与塔里木河流域综合治理规划相协调", .require⟩
theorem cases_587681fe5ce2_4 : Cases norm_587681fe5ce2_4 .aligned .opposed := obligation _ _

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
-/
/- 原文节选　第七条　自治州人民政府应当建立和完善水生态环境保护联动机制，组织铁门关市、流域管理机构、有关县人民政府、团（镇）及相关部门共同研究解决博斯腾湖水生态环境保护工作中的重大事项，确保博斯腾湖及入湖水体不受污染。 -/
def norm_a6f8fc744702_7 : Norm := ⟨"自治州人民政府", "建立和完善水生态环境保护联动机制，组织铁门关市、流域管理机构、有关县人民政府、团（镇）及相关部门共同研究解决博斯腾湖水生态环境保护工作中的重大事项，确保博斯腾湖及入湖水体不受污染", .require⟩
theorem cases_a6f8fc744702_7 : Cases norm_a6f8fc744702_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　自治州人民政府应当建立博斯腾湖生态保护补偿机制，落实生态保护补偿资金。 -/
def norm_a6f8fc744702_9 : Norm := ⟨"自治州人民政府", "建立博斯腾湖生态保护补偿机制，落实生态保护补偿资金", .require⟩
theorem cases_a6f8fc744702_9 : Cases norm_a6f8fc744702_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　自治州生态环境主管部门应当做好博斯腾湖及入湖水质监测工作，监测数据报告自治州人民政府。 -/
def norm_a6f8fc744702_13 : Norm := ⟨"自治州生态环境主管部门", "做好博斯腾湖及入湖水质监测工作，监测数据报告自治州人民政府", .require⟩
theorem cases_a6f8fc744702_13 : Cases norm_a6f8fc744702_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　自治州和铁门关市水行政主管部门应当合理配置水资源，建立覆盖全流域取用水总量控制指标体系，实施消耗总量与消耗强度双控制度。 -/
def norm_a6f8fc744702_14 : Norm := ⟨"自治州和铁门关市水行政主管部门", "合理配置水资源，建立覆盖全流域取用水总量控制指标体系，实施消耗总量与消耗强度双控制度", .require⟩
theorem cases_a6f8fc744702_14 : Cases norm_a6f8fc744702_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　流域管理机构应当加强黄水沟上游用水管理和科学调度，增加黄水沟入湖基流，促进博斯腾湖水体循环，改善水质。 -/
def norm_a6f8fc744702_15 : Norm := ⟨"流域管理机构", "加强黄水沟上游用水管理和科学调度，增加黄水沟入湖基流，促进博斯腾湖水体循环，改善水质", .require⟩
theorem cases_a6f8fc744702_15 : Cases norm_a6f8fc744702_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty
