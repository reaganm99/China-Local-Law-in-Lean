import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
-/
/- 原文节选　第七条　自治州人民代表大会及其常务委员会应当发挥在民族区域自治地方立法和地方性立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_73c48b1aaf1b_7 : Norm := ⟨"自治州人民代表大会及其常务委员会", "发挥在民族区域自治地方立法和地方性立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_73c48b1aaf1b_7 : Cases norm_73c48b1aaf1b_7 .aligned .opposed := obligation _ _

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
-/
/- 原文节选　第七条　自治州各级人民政府应当保障藏族公民学习藏语言文字，提倡其他民族公民学习使用藏语言文字。 -/
def norm_13bff76714e9_7 : Norm := ⟨"自治州各级人民政府", "保障藏族公民学习藏语言文字，提倡其他民族公民学习使用藏语言文字", .require⟩
theorem cases_13bff76714e9_7 : Cases norm_13bff76714e9_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　自治州各级档案部门应当加强藏文档案、文献的收集整理和归档工作。 -/
def norm_13bff76714e9_31 : Norm := ⟨"自治州各级档案部门", "加强藏文档案、文献的收集整理和归档工作", .require⟩
theorem cases_13bff76714e9_31 : Cases norm_13bff76714e9_31 .aligned .opposed := obligation _ _

end LocalLaw.Duty
