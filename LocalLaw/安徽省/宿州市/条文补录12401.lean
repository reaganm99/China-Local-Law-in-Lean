import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第十二条（节选）　鼓励夹沟香稻米生产经营者申请绿色食品、有机农产品等优质农产品认证、依法使用“夹沟香稻米”地理标志证明商标，对新获得绿色食品、有机农产品认证的夹沟香稻米生产经营者，由市人民政府有关部门、埇桥区人民政府予以适当奖励。
明列经办方与办理记录
-/
def check_5457261f9b26_12 : Rule :=
  ⟨"鼓励夹沟香稻米生产经营者申请绿色食品、有机农产品等优质农产品认证、依法使用“夹沟香稻米”地理标志证明商标，对新获得绿色食品、有机农产品认证的夹沟香稻米生产经营者，", "市人民政府有关部门、埇桥区人民政府", .listed, "予以适当奖励"⟩
theorem rule_5457261f9b26_12 (e : Evidence) :
    recorded check_5457261f9b26_12 e = true ↔ e.inScope check_5457261f9b26_12.context = true ∧
      e.sameMatter = true ∧ required check_5457261f9b26_12 e :=
  recorded_iff check_5457261f9b26_12 e
example : tests check_5457261f9b26_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
