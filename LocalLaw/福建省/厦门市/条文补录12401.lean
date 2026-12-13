import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文节选
第三十条（节选）　保障对象在保障期限内有本办法第十一条第一项、第四项、第六项、第七项规定情形之一的，由区民政部门给予停发最低生活保障补助金。
明列经办方与办理记录
-/
def check_1ae0a8d58382_30 : Rule :=
  ⟨"保障对象在保障期限内有本办法第十一条第一项、第四项、第六项、第七项规定情形之一的，", "区民政部门", .listed, "给予停发最低生活保障补助金"⟩
theorem rule_1ae0a8d58382_30 (e : Evidence) :
    recorded check_1ae0a8d58382_30 e = true ↔ e.inScope check_1ae0a8d58382_30.context = true ∧
      e.sameMatter = true ∧ required check_1ae0a8d58382_30 e :=
  recorded_iff check_1ae0a8d58382_30 e
example : tests check_1ae0a8d58382_30 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
