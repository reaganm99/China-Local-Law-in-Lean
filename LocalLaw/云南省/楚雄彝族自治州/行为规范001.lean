import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
-/
/- 原文节选　第七条　自治州人民代表大会及其常务委员会应当发挥在立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_8758a9f61eb9_7 : Norm := ⟨"自治州人民代表大会及其常务委员会", "发挥在立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_8758a9f61eb9_7 : Cases norm_8758a9f61eb9_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　常务委员会应当于每届任期的第一年上半年制定本届立法规划，每年3月以前制定本年度立法计划。 -/
def norm_8758a9f61eb9_10 : Norm := ⟨"常务委员会", "于每届任期的第一年上半年制定本届立法规划，每年3月以前制定本年度立法计划", .require⟩
theorem cases_8758a9f61eb9_10 : Cases norm_8758a9f61eb9_10 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　常务委员会应当建立健全立法专家顾问制度，完善立法专家结构和管理办法。 -/
def norm_8758a9f61eb9_49 : Norm := ⟨"常务委员会", "建立健全立法专家顾问制度，完善立法专家结构和管理办法", .require⟩
theorem cases_8758a9f61eb9_49 : Cases norm_8758a9f61eb9_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　常务委员会应当加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_8758a9f61eb9_59 : Norm := ⟨"常务委员会", "加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_8758a9f61eb9_59 : Cases norm_8758a9f61eb9_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，提高立法能力。 -/
def norm_8758a9f61eb9_60 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，提高立法能力", .require⟩
theorem cases_8758a9f61eb9_60 : Cases norm_8758a9f61eb9_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　有关委员会应当建立法规档案，立法工作结束后交档案管理部门保存。 -/
def norm_8758a9f61eb9_61 : Norm := ⟨"有关委员会", "建立法规档案，立法工作结束后交档案管理部门保存", .require⟩
theorem cases_8758a9f61eb9_61 : Cases norm_8758a9f61eb9_61 .aligned .opposed := obligation _ _

end LocalLaw.Duty
