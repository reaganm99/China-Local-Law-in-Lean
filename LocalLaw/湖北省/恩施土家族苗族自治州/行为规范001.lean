import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
-/
/- 原文节选　第十条　州人民代表大会及其常务委员会应当加强立法工作组织协调，发挥在立法工作中的主导作用。 -/
def norm_e974b325f56d_10 : Norm := ⟨"州人民代表大会及其常务委员会", "加强立法工作组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_e974b325f56d_10 : Cases norm_e974b325f56d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　常务委员会应当组织开展立法项目课题研究、论证评估，根据经济社会发展和民主法治建设的需要，科学确定立法项目，合理安排审议项目、调研项目、项目库项目。 -/
def norm_e974b325f56d_14 : Norm := ⟨"常务委员会", "组织开展立法项目课题研究、论证评估，根据经济社会发展和民主法治建设的需要，科学确定立法项目，合理安排审议项目、调研项目、项目库项目", .require⟩
theorem cases_e974b325f56d_14 : Cases norm_e974b325f56d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　常务委员会应当向州人民代表大会报告实施立法规划和立法计划的情况。 -/
def norm_e974b325f56d_18 : Norm := ⟨"常务委员会", "向州人民代表大会报告实施立法规划和立法计划的情况", .require⟩
theorem cases_e974b325f56d_18 : Cases norm_e974b325f56d_18 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　常务委员会应当加强立法宣传工作，通过召开新闻发布会、通气会等形式发布立法信息、介绍情况、回应关切。 -/
def norm_e974b325f56d_67 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过召开新闻发布会、通气会等形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_e974b325f56d_67 : Cases norm_e974b325f56d_67 .aligned .opposed := obligation _ _

end LocalLaw.Duty
