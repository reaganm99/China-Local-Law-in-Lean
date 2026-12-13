import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第四条（节选）　生活垃圾分类的具体目录，由市环境卫生行政主管部门编制，并可以根据经济社会发展水平、生活垃圾特性和处理利用需要予以调整并向社会公布。
明列经办方与办理记录
-/
def check_9a13eacbc090_4 : Rule :=
  ⟨"生活垃圾分类的具体目录，", "市环境卫生行政主管部门", .listed, "编制，并可以根据经济社会发展水平、生活垃圾特性和处理利用需要予以调整并向社会公布"⟩
theorem rule_9a13eacbc090_4 (e : Evidence) :
    recorded check_9a13eacbc090_4 e = true ↔ e.inScope check_9a13eacbc090_4.context = true ∧
      e.sameMatter = true ∧ required check_9a13eacbc090_4 e :=
  recorded_iff check_9a13eacbc090_4 e
example : tests check_9a13eacbc090_4 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
