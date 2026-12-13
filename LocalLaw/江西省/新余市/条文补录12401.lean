import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第三十三条（节选）　农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建设住房的，由县级以上人民政府农业农村主管部门责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋。
明列经办方与办理记录
-/
def check_62e80ebdc2cd_33 : Rule :=
  ⟨"农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建设住房的，", "县级以上人民政府农业农村主管部门", .listed, "责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋"⟩
theorem rule_62e80ebdc2cd_33 (e : Evidence) :
    recorded check_62e80ebdc2cd_33 e = true ↔ e.inScope check_62e80ebdc2cd_33.context = true ∧
      e.sameMatter = true ∧ required check_62e80ebdc2cd_33 e :=
  recorded_iff check_62e80ebdc2cd_33 e
example : tests check_62e80ebdc2cd_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
