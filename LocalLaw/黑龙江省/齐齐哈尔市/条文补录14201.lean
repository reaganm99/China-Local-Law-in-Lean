import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第二十四条（节选）　本规定所称小型观赏犬的品种与体高标准，由市限制养犬工作办公室同有关部门确定后公布执行。
明列经办方与办理记录
-/
def check_4db21f02bdcc_24 : Rule :=
  ⟨"本规定所称小型观赏犬的品种与体高标准，", "市限制养犬工作办公室同有关部门", .listed, "确定后公布执行"⟩
theorem rule_4db21f02bdcc_24 (e : Evidence) :
    recorded check_4db21f02bdcc_24 e = true ↔ e.inScope check_4db21f02bdcc_24.context = true ∧
      e.sameMatter = true ∧ required check_4db21f02bdcc_24 e :=
  recorded_iff check_4db21f02bdcc_24 e
example : tests check_4db21f02bdcc_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
