import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
-/
/- 原文节选　第七条　自治州人民代表大会及其常务委员会应当在立法工作中发挥主导作用，加强对立法工作的组织协调，建立健全立法工作机制。 -/
def norm_9610556b394a_7 : Norm := ⟨"自治州人民代表大会及其常务委员会", "在立法工作中发挥主导作用，加强对立法工作的组织协调，建立健全立法工作机制", .require⟩
theorem cases_9610556b394a_7 : Cases norm_9610556b394a_7 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　常务委员会应当建立健全立法专家咨询制度，完善立法专家结构和管理办法。 -/
def norm_9610556b394a_51 : Norm := ⟨"常务委员会", "建立健全立法专家咨询制度，完善立法专家结构和管理办法", .require⟩
theorem cases_9610556b394a_51 : Cases norm_9610556b394a_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　常务委员会应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_9610556b394a_56 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_9610556b394a_56 : Cases norm_9610556b394a_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力。 -/
def norm_9610556b394a_57 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力", .require⟩
theorem cases_9610556b394a_57 : Cases norm_9610556b394a_57 .aligned .opposed := obligation _ _

end LocalLaw.Duty
