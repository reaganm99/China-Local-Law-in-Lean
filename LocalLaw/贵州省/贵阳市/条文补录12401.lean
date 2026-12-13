import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第二十三条（节选）　机关、团体、事业单位人防工程的维护管理费，平时使用有收入的，从收入中列支，没有收入的，由本单位负责解决。
明列经办方与办理记录
-/
def check_c198bf5948d9_23 : Rule :=
  ⟨"机关、团体、事业单位人防工程的维护管理费，平时使用有收入的，从收入中列支，没有收入的，", "本单位", .listed, "负责解决"⟩
theorem rule_c198bf5948d9_23 (e : Evidence) :
    recorded check_c198bf5948d9_23 e = true ↔ e.inScope check_c198bf5948d9_23.context = true ∧
      e.sameMatter = true ∧ required check_c198bf5948d9_23 e :=
  recorded_iff check_c198bf5948d9_23 e
example : tests check_c198bf5948d9_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第三十六条（节选）　劳动保障监察员违反本条例第十八条的规定，致使用人单位、劳动者的合法权益遭受损害的，由劳动保障主管部门或者监察机关依法给予处分。
备选经办方的同案记录
-/
def check_5978dd261ea6_36 : Rule :=
  ⟨"劳动保障监察员违反本条例第十八条的规定，致使用人单位、劳动者的合法权益遭受损害的，", "劳动保障主管部门", .either "监察机关", "依法给予处分"⟩
theorem rule_5978dd261ea6_36 (e : Evidence) :
    recorded check_5978dd261ea6_36 e = true ↔ e.inScope check_5978dd261ea6_36.context = true ∧
      e.sameMatter = true ∧ required check_5978dd261ea6_36 e :=
  recorded_iff check_5978dd261ea6_36 e
example : tests check_5978dd261ea6_36 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

end LocalLaw.Supplement
