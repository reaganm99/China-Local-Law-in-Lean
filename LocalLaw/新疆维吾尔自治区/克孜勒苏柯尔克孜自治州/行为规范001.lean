import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
-/
/- 原文节选　第六十一条　常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_f8464127ec6a_61 : Norm := ⟨"常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_f8464127ec6a_61 : Cases norm_f8464127ec6a_61 .aligned .opposed := obligation _ _

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
-/
/- 原文节选　第五十三条　调查委员会应当向自治州人民代表大会提出调查报告。 -/
def norm_073362df1073_53 : Norm := ⟨"调查委员会", "向自治州人民代表大会提出调查报告", .require⟩
theorem cases_073362df1073_53 : Cases norm_073362df1073_53 .aligned .opposed := obligation _ _

end LocalLaw.Duty
