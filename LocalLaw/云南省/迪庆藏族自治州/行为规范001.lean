import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《迪庆藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9
-/
/- 原文节选　第七条　自治州人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用，建立健全立法工作机制。 -/
def norm_301026d082de_7 : Norm := ⟨"自治州人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用，建立健全立法工作机制", .require⟩
theorem cases_301026d082de_7 : Cases norm_301026d082de_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　常务委员会应当建立健全立法专家顾问制度，根据实际需要设立基层立法联系点，完善相关管理办法。 -/
def norm_301026d082de_47 : Norm := ⟨"常务委员会", "建立健全立法专家顾问制度，根据实际需要设立基层立法联系点，完善相关管理办法", .require⟩
theorem cases_301026d082de_47 : Cases norm_301026d082de_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力。 -/
def norm_301026d082de_55 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力", .require⟩
theorem cases_301026d082de_55 : Cases norm_301026d082de_55 .aligned .opposed := obligation _ _

end LocalLaw.Duty
