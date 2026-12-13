import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第五十四条（节选）　违反本条例第二十二条第三项的规定，农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建住宅的，由县级以上人民政府农业农村主管部门按照规定责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋。
明列经办方与办理记录
-/
def check_598401ebae92_54 : Rule :=
  ⟨"违反本条例第二十二条第三项的规定，农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建住宅的，", "县级以上人民政府农业农村主管部门", .listed, "按照规定责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋"⟩
theorem rule_598401ebae92_54 (e : Evidence) :
    recorded check_598401ebae92_54 e = true ↔ e.inScope check_598401ebae92_54.context = true ∧
      e.sameMatter = true ∧ required check_598401ebae92_54 e :=
  recorded_iff check_598401ebae92_54 e
example : tests check_598401ebae92_54 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第三十三条（节选）　违反本条例第二十八条第一项规定，擅自使用或者伪造郁南无核黄皮地理标志产品名称及专用标志的，由市场监督管理部门依法进行查处。
明列经办方与办理记录
-/
def check_1f38f23d24cc_33 : Rule :=
  ⟨"违反本条例第二十八条第一项规定，擅自使用或者伪造郁南无核黄皮地理标志产品名称及专用标志的，", "市场监督管理部门", .listed, "依法进行查处"⟩
theorem rule_1f38f23d24cc_33 (e : Evidence) :
    recorded check_1f38f23d24cc_33 e = true ↔ e.inScope check_1f38f23d24cc_33.context = true ∧
      e.sameMatter = true ∧ required check_1f38f23d24cc_33 e :=
  recorded_iff check_1f38f23d24cc_33 e
example : tests check_1f38f23d24cc_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
