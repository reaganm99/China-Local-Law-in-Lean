import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第三十三条（节选）　县（市）人民政府应当建立供热救助资金，对优抚对象、享受居民最低生活保障待遇的家庭和其他特殊困难群体，可以给予热费补助，具体办法由县（市）人民政府制定。
明列经办方与办理记录
-/
def check_787e04958ef7_33 : Rule :=
  ⟨"县（市）人民政府应当建立供热救助资金，对优抚对象、享受居民最低生活保障待遇的家庭和其他特殊困难群体，可以给予热费补助，具体办法", "县（市）人民政府", .listed, "制定"⟩
theorem rule_787e04958ef7_33 (e : Evidence) :
    recorded check_787e04958ef7_33 e = true ↔ e.inScope check_787e04958ef7_33.context = true ∧
      e.sameMatter = true ∧ required check_787e04958ef7_33 e :=
  recorded_iff check_787e04958ef7_33 e
example : tests check_787e04958ef7_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
