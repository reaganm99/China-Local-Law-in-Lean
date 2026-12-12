import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
-/
/- 原文节选　第六条　州人民代表大会及其常务委员会应当加强立法工作组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用,注重提高立法质量。 -/
def norm_01bc652ff294_6 : Norm := ⟨"州人民代表大会及其常务委员会", "加强立法工作组织协调，推进科学立法、民主立法、依法立法，发挥在立法工作中的主导作用,注重提高立法质量", .require⟩
theorem cases_01bc652ff294_6 : Cases norm_01bc652ff294_6 .aligned .opposed := obligation _ _

end LocalLaw.Duty
