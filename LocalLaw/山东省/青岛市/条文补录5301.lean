import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第三十三条（节选）　社会投资建设的停车场，其所有权人可以自行经营、维护和管理，也可以委托运营、维护和管理。
两条可选路径核对
-/
def check_709e18a77cb9_33 : Rule := ⟨"社会投资建设的停车场，其所有权人", "自行经营、维护和管理", "委托运营、维护和管理"⟩
theorem rule_709e18a77cb9_33 (e : Evidence) (choice : Selection) :
    review check_709e18a77cb9_33 e choice = .available ↔ fitsOption check_709e18a77cb9_33 e choice :=
  review_iff check_709e18a77cb9_33 e choice
example : tests check_709e18a77cb9_33 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第三十三条（节选）　公告送达，可以在人力资源和社会保障行政部门公告栏、受送达人原住所地张贴公告，也可以在本市主要报纸上刊登公告。
两条可选路径核对
-/
def check_fd76a97fb452_33 : Rule := ⟨"公告送达，", "在人力资源和社会保障行政部门公告栏、受送达人原住所地张贴公告", "在本市主要报纸上刊登公告"⟩
theorem rule_fd76a97fb452_33 (e : Evidence) (choice : Selection) :
    review check_fd76a97fb452_33 e choice = .available ↔ fitsOption check_fd76a97fb452_33 e choice :=
  review_iff check_fd76a97fb452_33 e choice
example : tests check_fd76a97fb452_33 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第五十二条（节选）　业主可以自行管理物业，也可以委托物业服务人管理；
两条可选路径核对
-/
def check_8eaa158c8689_52 : Rule := ⟨"业主", "自行管理物业", "委托物业服务人管理"⟩
theorem rule_8eaa158c8689_52 (e : Evidence) (choice : Selection) :
    review check_8eaa158c8689_52 e choice = .available ↔ fitsOption check_8eaa158c8689_52 e choice :=
  review_iff check_8eaa158c8689_52 e choice
example : tests check_8eaa158c8689_52 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
