import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第十四条（节选）　违反本条例规定，擅自改变中小学校土地权属和用途的，由市、县（市）国土资源行政管理部门予以纠正。
明列经办方与办理记录
-/
def check_926f2a0c6d85_14 : Rule :=
  ⟨"违反本条例规定，擅自改变中小学校土地权属和用途的，", "市、县（市）国土资源行政管理部门", .listed, "予以纠正"⟩
theorem rule_926f2a0c6d85_14 (e : Evidence) :
    recorded check_926f2a0c6d85_14 e = true ↔ e.inScope check_926f2a0c6d85_14.context = true ∧
      e.sameMatter = true ∧ required check_926f2a0c6d85_14 e :=
  recorded_iff check_926f2a0c6d85_14 e
example : tests check_926f2a0c6d85_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第三十四条（节选）　违反本条例其他规定的，由水行政主管部门会同有关部门依法予以处理。
牵头方与会同方的同案记录
-/
def check_a63113e4cea6_34 : Rule :=
  ⟨"违反本条例其他规定的，", "水行政主管部门", .joined "有关部门", "依法予以处理"⟩
theorem rule_a63113e4cea6_34 (e : Evidence) :
    recorded check_a63113e4cea6_34 e = true ↔ e.inScope check_a63113e4cea6_34.context = true ∧
      e.sameMatter = true ∧ required check_a63113e4cea6_34 e :=
  recorded_iff check_a63113e4cea6_34 e
example : tests check_a63113e4cea6_34 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
