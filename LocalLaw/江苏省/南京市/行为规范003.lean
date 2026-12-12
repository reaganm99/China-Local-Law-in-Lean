import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
-/
/- 原文节选　第十七条　国家机关工作人员应当遵守国家公务员纪律。 -/
def norm_05ec6cf29c2d_17 : Norm := ⟨"国家机关工作人员", "遵守国家公务员纪律", .require⟩
theorem cases_05ec6cf29c2d_17 : Cases norm_05ec6cf29c2d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　新闻单位应当宣传预防和惩治职务犯罪的情况，对国家工作人员履行职务的行为进行舆论监督。 -/
def norm_05ec6cf29c2d_23 : Norm := ⟨"新闻单位", "宣传预防和惩治职务犯罪的情况，对国家工作人员履行职务的行为进行舆论监督", .require⟩
theorem cases_05ec6cf29c2d_23 : Cases norm_05ec6cf29c2d_23 .aligned .opposed := obligation _ _

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
-/
/- 原文节选　第四条　各级人民政府及其有关部门应当依法办理台湾同胞投资事宜，做好服务工作，促进台湾同胞投资企业的健康发展。 -/
def norm_d2c817345546_4 : Norm := ⟨"各级人民政府及其有关部门", "依法办理台湾同胞投资事宜，做好服务工作，促进台湾同胞投资企业的健康发展", .require⟩
theorem cases_d2c817345546_4 : Cases norm_d2c817345546_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何部门和单位不得侵犯台湾同胞投资企业依法享有的经营管理自主权。 -/
def norm_d2c817345546_30 : Norm := ⟨"任何部门和单位", "侵犯台湾同胞投资企业依法享有的经营管理自主权", .forbid⟩
theorem cases_d2c817345546_30 : Cases norm_d2c817345546_30 .opposed .aligned := prohibition _ _

end LocalLaw.Duty
