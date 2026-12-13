import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第五十二条（节选）　主要道路、重点地区和景观区域范围由市、县级市（区）人民政府划定，并及时向社会公布。
明列经办方与办理记录
-/
def check_de15729894bf_52 : Rule :=
  ⟨"主要道路、重点地区和景观区域范围", "市、县级市（区）人民政府", .listed, "划定，并及时向社会公布"⟩
theorem rule_de15729894bf_52 (e : Evidence) :
    recorded check_de15729894bf_52 e = true ↔ e.inScope check_de15729894bf_52.context = true ∧
      e.sameMatter = true ∧ required check_de15729894bf_52 e :=
  recorded_iff check_de15729894bf_52 e
example : tests check_de15729894bf_52 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
