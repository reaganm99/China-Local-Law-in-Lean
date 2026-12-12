import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
-/
/- 原文节选　第五十六条　调查委员会应当向自治州人民代表大会提出调查报告。 -/
def norm_e565cc57b887_56 : Norm := ⟨"调查委员会", "向自治州人民代表大会提出调查报告", .require⟩
theorem cases_e565cc57b887_56 : Cases norm_e565cc57b887_56 .aligned .opposed := obligation _ _

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
-/
/- 原文节选　第四十三条　自治州人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_de809fdb6188_43 : Norm := ⟨"自治州人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_de809fdb6188_43 : Cases norm_de809fdb6188_43 .aligned .opposed := obligation _ _

end LocalLaw.Duty
