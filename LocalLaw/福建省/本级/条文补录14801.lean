import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第十二条（节选）　依法应当登记的非机动车种类，由省人民政府规定。
明列经办方与办理记录
-/
def check_cfc84faa2a5f_12 : Rule :=
  ⟨"依法应当登记的非机动车种类，", "省人民政府", .listed, "规定"⟩
theorem rule_cfc84faa2a5f_12 (e : Evidence) :
    recorded check_cfc84faa2a5f_12 e = true ↔ e.inScope check_cfc84faa2a5f_12.context = true ∧
      e.sameMatter = true ∧ required check_cfc84faa2a5f_12 e :=
  recorded_iff check_cfc84faa2a5f_12 e
example : tests check_cfc84faa2a5f_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第十二条（节选）　林地保护利用规划，由县级以上人民政府林业主管部门会同有关部门编制，报同级人民政府批准后实施。
牵头方与会同方的同案记录
-/
def check_16e65e9f344c_12 : Rule :=
  ⟨"林地保护利用规划，", "县级以上人民政府林业主管部门", .joined "有关部门", "编制，报同级人民政府批准后实施"⟩
theorem rule_16e65e9f344c_12 (e : Evidence) :
    recorded check_16e65e9f344c_12 e = true ↔ e.inScope check_16e65e9f344c_12.context = true ∧
      e.sameMatter = true ∧ required check_16e65e9f344c_12 e :=
  recorded_iff check_16e65e9f344c_12 e
example : tests check_16e65e9f344c_12 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第十四条（节选）　地方重点保护的珍贵树木名录由省人民政府林业主管部门拟定，报省人民政府批准公布。
明列经办方与办理记录
-/
def check_16e65e9f344c_14 : Rule :=
  ⟨"地方重点保护的珍贵树木名录", "省人民政府林业主管部门", .listed, "拟定，报省人民政府批准公布"⟩
theorem rule_16e65e9f344c_14 (e : Evidence) :
    recorded check_16e65e9f344c_14 e = true ↔ e.inScope check_16e65e9f344c_14.context = true ∧
      e.sameMatter = true ∧ required check_16e65e9f344c_14 e :=
  recorded_iff check_16e65e9f344c_14 e
example : tests check_16e65e9f344c_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
