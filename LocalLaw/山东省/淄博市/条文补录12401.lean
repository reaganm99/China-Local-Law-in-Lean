import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第三十四条（节选）　公共厕所、垃圾转运站、垃圾分类收集容器等环境卫生设施，由产权人或者管理单位负责管理、定期消杀，防止蚊蝇孳生。
备选经办方的同案记录
-/
def check_a8d377d02356_34 : Rule :=
  ⟨"公共厕所、垃圾转运站、垃圾分类收集容器等环境卫生设施，", "产权人", .either "管理单位", "负责管理、定期消杀，防止蚊蝇孳生"⟩
theorem rule_a8d377d02356_34 (e : Evidence) :
    recorded check_a8d377d02356_34 e = true ↔ e.inScope check_a8d377d02356_34.context = true ∧
      e.sameMatter = true ∧ required check_a8d377d02356_34 e :=
  recorded_iff check_a8d377d02356_34 e
example : tests check_a8d377d02356_34 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第十条（节选）　根据保护文物的实际需要，经省人民政府批准，可以在文物保护单位的周围划出一定的建设控制地带，由核定公布该文物保护单位的人民政府文物行政部门会同自然资源部门划定并予以公布。
牵头方与会同方的同案记录
-/
def check_da961abc1585_10 : Rule :=
  ⟨"根据保护文物的实际需要，经省人民政府批准，可以在文物保护单位的周围划出一定的建设控制地带，", "核定公布该文物保护单位的人民政府文物行政部门", .joined "自然资源部门", "划定并予以公布"⟩
theorem rule_da961abc1585_10 (e : Evidence) :
    recorded check_da961abc1585_10 e = true ↔ e.inScope check_da961abc1585_10.context = true ∧
      e.sameMatter = true ∧ required check_da961abc1585_10 e :=
  recorded_iff check_da961abc1585_10 e
example : tests check_da961abc1585_10 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第十二条（节选）　非灌溉用水日取地表水四万立方米以下、地下水二万立方米以下及灌溉用水的，由市水行政主管部门批准。
明列经办方与办理记录
-/
def check_dc53312064fc_12 : Rule :=
  ⟨"非灌溉用水日取地表水四万立方米以下、地下水二万立方米以下及灌溉用水的，", "市水行政主管部门", .listed, "批准"⟩
theorem rule_dc53312064fc_12 (e : Evidence) :
    recorded check_dc53312064fc_12 e = true ↔ e.inScope check_dc53312064fc_12.context = true ∧
      e.sameMatter = true ∧ required check_dc53312064fc_12 e :=
  recorded_iff check_dc53312064fc_12 e
example : tests check_dc53312064fc_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
