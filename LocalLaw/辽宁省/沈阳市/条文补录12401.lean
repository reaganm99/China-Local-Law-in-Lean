import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第三十四条（节选）　建设项目参与者属于国家机关、国有企业和事业单位的，由监察机关按照管理权限对直接负责的主管人员和其他责任人员依法予以政务处分。
明列经办方与办理记录
-/
def check_0126f2501054_34 : Rule :=
  ⟨"建设项目参与者属于国家机关、国有企业和事业单位的，", "监察机关", .listed, "按照管理权限对直接负责的主管人员和其他责任人员依法予以政务处分"⟩
theorem rule_0126f2501054_34 (e : Evidence) :
    recorded check_0126f2501054_34 e = true ↔ e.inScope check_0126f2501054_34.context = true ∧
      e.sameMatter = true ∧ required check_0126f2501054_34 e :=
  recorded_iff check_0126f2501054_34 e
example : tests check_0126f2501054_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
