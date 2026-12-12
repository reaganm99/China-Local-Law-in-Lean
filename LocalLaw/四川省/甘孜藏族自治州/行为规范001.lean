import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
-/
/- 原文节选　第五条　自治州人民代表大会及其常务委员会应当发挥在立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_a74a7de74706_5 : Norm := ⟨"自治州人民代表大会及其常务委员会", "发挥在立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_a74a7de74706_5 : Cases norm_a74a7de74706_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　自治州人民代表大会常务委员会应当在每届第一年度编制本届的立法规划。 -/
def norm_a74a7de74706_7 : Norm := ⟨"自治州人民代表大会常务委员会", "在每届第一年度编制本届的立法规划", .require⟩
theorem cases_a74a7de74706_7 : Cases norm_a74a7de74706_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自治州人民代表大会有关的专门委员会和常务委员会法制工作机构应当会同自治州人民政府法制机构以及相关部门、人民团体和专家等，对各方面提出的立法项目的合法性、必要性、可行性、立法时机等进行论证评估。 -/
def norm_a74a7de74706_10 : Norm := ⟨"自治州人民代表大会有关的专门委员会和常务委员会法制工作机构", "会同自治州人民政府法制机构以及相关部门、人民团体和专家等，对各方面提出的立法项目的合法性、必要性、可行性、立法时机等进行论证评估", .require⟩
theorem cases_a74a7de74706_10 : Cases norm_a74a7de74706_10 .aligned .opposed := obligation _ _

end LocalLaw.Duty
