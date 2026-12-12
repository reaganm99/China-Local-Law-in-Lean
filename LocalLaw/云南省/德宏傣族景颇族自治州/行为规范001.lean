import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
-/
/- 原文节选　第七条　自治州人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_888f755b0196_7 : Norm := ⟨"自治州人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_888f755b0196_7 : Cases norm_888f755b0196_7 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　有关委员会应当建立立法档案，立法工作结束后交档案管理部门保存。 -/
def norm_888f755b0196_58 : Norm := ⟨"有关委员会", "建立立法档案，立法工作结束后交档案管理部门保存", .require⟩
theorem cases_888f755b0196_58 : Cases norm_888f755b0196_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　常务委员会应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_888f755b0196_59 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_888f755b0196_59 : Cases norm_888f755b0196_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力。 -/
def norm_888f755b0196_60 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力", .require⟩
theorem cases_888f755b0196_60 : Cases norm_888f755b0196_60 .aligned .opposed := obligation _ _

end LocalLaw.Duty
