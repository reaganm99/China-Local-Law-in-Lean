import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第四十条（节选）　县（市、区）人民政府、乡镇人民政府、街道办事处、有关部门以及功能区管理委员会，未按照本条例规定履行职责或者履行职责不到位的，由市人民政府责成有关部门进行约谈。
明列经办方与办理记录
-/
def check_cf5176a3d232_40 : Rule :=
  ⟨"县（市、区）人民政府、乡镇人民政府、街道办事处、有关部门以及功能区管理委员会，未按照本条例规定履行职责或者履行职责不到位的，", "市人民政府责成有关部门", .listed, "进行约谈"⟩
theorem rule_cf5176a3d232_40 (e : Evidence) :
    recorded check_cf5176a3d232_40 e = true ↔ e.inScope check_cf5176a3d232_40.context = true ∧
      e.sameMatter = true ∧ required check_cf5176a3d232_40 e :=
  recorded_iff check_cf5176a3d232_40 e
example : tests check_cf5176a3d232_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
