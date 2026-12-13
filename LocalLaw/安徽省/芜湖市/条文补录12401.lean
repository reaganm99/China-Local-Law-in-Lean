import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第五条（节选）　城市管理工作由市人民政府统一领导，实行属地管理，以县（市）区人民政府为主，镇人民政府和街道办事处为基础，构建权责明晰、服务为先、管理优化、执法规范、安全有序的城市管理体制。
明列经办方与办理记录
-/
def check_f4b7ae0af577_5 : Rule :=
  ⟨"城市管理工作", "市人民政府", .listed, "统一领导，实行属地管理，以县（市）区人民政府为主，镇人民政府和街道办事处为基础，构建权责明晰、服务为先、管理优化、执法规范、安全有序的城市管理体制"⟩
theorem rule_f4b7ae0af577_5 (e : Evidence) :
    recorded check_f4b7ae0af577_5 e = true ↔ e.inScope check_f4b7ae0af577_5.context = true ∧
      e.sameMatter = true ∧ required check_f4b7ae0af577_5 e :=
  recorded_iff check_f4b7ae0af577_5 e
example : tests check_f4b7ae0af577_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
