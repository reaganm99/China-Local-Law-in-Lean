import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
-/
/- 原文节选　第十一条　自然保护区管理机构应当与所在地乡（镇）人民政府、村（居）民委员会及其他相关单位建立共管机制，引导当地社区、居民参与自然保护区的建设和管理工作。 -/
def norm_345e838f8ecd_11 : Norm := ⟨"自然保护区管理机构", "与所在地乡（镇）人民政府、村（居）民委员会及其他相关单位建立共管机制，引导当地社区、居民参与自然保护区的建设和管理工作", .require⟩
theorem cases_345e838f8ecd_11 : Cases norm_345e838f8ecd_11 .aligned .opposed := obligation _ _

/- 《西双版纳傣族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370
-/
/- 原文节选　第七条　自治州人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_652c6102c8f6_7 : Norm := ⟨"自治州人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_652c6102c8f6_7 : Cases norm_652c6102c8f6_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　常务委员会应当建立健全立法专家顾问制度，完善立法专家结构和管理办法。 -/
def norm_652c6102c8f6_49 : Norm := ⟨"常务委员会", "建立健全立法专家顾问制度，完善立法专家结构和管理办法", .require⟩
theorem cases_652c6102c8f6_49 : Cases norm_652c6102c8f6_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　常务委员会应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_652c6102c8f6_54 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_652c6102c8f6_54 : Cases norm_652c6102c8f6_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力。 -/
def norm_652c6102c8f6_55 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力", .require⟩
theorem cases_652c6102c8f6_55 : Cases norm_652c6102c8f6_55 .aligned .opposed := obligation _ _

end LocalLaw.Duty
