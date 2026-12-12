import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
-/
/- 原文节选　第五条　代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_820c4fada633_5 : Norm := ⟨"代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_820c4fada633_5 : Cases norm_820c4fada633_5 .aligned .opposed := obligation _ _

end LocalLaw.Duty
