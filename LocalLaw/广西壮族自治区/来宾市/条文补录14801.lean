import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第九条（节选）　改造的具体办法由二次供水主管部门会同有关部门制定，报本级人民政府批准后实施。
牵头方与会同方的同案记录
-/
def check_e378c312b932_9 : Rule :=
  ⟨"改造的具体办法", "二次供水主管部门", .joined "有关部门", "制定，报本级人民政府批准后实施"⟩
theorem rule_e378c312b932_9 (e : Evidence) :
    recorded check_e378c312b932_9 e = true ↔ e.inScope check_e378c312b932_9.context = true ∧
      e.sameMatter = true ∧ required check_e378c312b932_9 e :=
  recorded_iff check_e378c312b932_9 e
example : tests check_e378c312b932_9 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
