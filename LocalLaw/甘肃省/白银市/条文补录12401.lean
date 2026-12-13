import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第十九条（节选）　入廊费和日常维护费的价格形式、收费标准由市、县（区）人民政府价格主管部门予以确定。
明列经办方与办理记录
-/
def check_f63c41f8068a_19 : Rule :=
  ⟨"入廊费和日常维护费的价格形式、收费标准", "市、县（区）人民政府价格主管部门", .listed, "予以确定"⟩
theorem rule_f63c41f8068a_19 (e : Evidence) :
    recorded check_f63c41f8068a_19 e = true ↔ e.inScope check_f63c41f8068a_19.context = true ∧
      e.sameMatter = true ∧ required check_f63c41f8068a_19 e :=
  recorded_iff check_f63c41f8068a_19 e
example : tests check_f63c41f8068a_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
