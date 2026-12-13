import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第三十八条（节选）　违反本条例第十一条、第十二条规定，未按程序或者时限进行公示、公布的，由县级人民政府依法对有关责任人员进行处理。
明列经办方与办理记录
-/
def check_772b33a82ed0_38 : Rule :=
  ⟨"违反本条例第十一条、第十二条规定，未按程序或者时限进行公示、公布的，", "县级人民政府", .listed, "依法对有关责任人员进行处理"⟩
theorem rule_772b33a82ed0_38 (e : Evidence) :
    recorded check_772b33a82ed0_38 e = true ↔ e.inScope check_772b33a82ed0_38.context = true ∧
      e.sameMatter = true ∧ required check_772b33a82ed0_38 e :=
  recorded_iff check_772b33a82ed0_38 e
example : tests check_772b33a82ed0_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第四十四条（节选）　风景名胜区内的村民建房由风景名胜区管理机构负责管理，参照本条例执行。
明列经办方与办理记录
-/
def check_772b33a82ed0_44 : Rule :=
  ⟨"风景名胜区内的村民建房", "风景名胜区管理机构", .listed, "负责管理，参照本条例执行"⟩
theorem rule_772b33a82ed0_44 (e : Evidence) :
    recorded check_772b33a82ed0_44 e = true ↔ e.inScope check_772b33a82ed0_44.context = true ∧
      e.sameMatter = true ∧ required check_772b33a82ed0_44 e :=
  recorded_iff check_772b33a82ed0_44 e
example : tests check_772b33a82ed0_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
