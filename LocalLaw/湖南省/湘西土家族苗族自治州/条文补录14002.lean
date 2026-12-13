import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二条（节选）　浦市历史文化名镇实行分区保护，依据《湖南省泸溪县浦市历史文化名镇保护规划》（以下简称保护规划）划分为历史文化核心保护区（以下简称核心区）、建设控制地带，由泸溪县人民政府设立标志，予以公告。
明列经办方与办理记录
-/
def check_e88c8f675ce4_2 : Rule :=
  ⟨"浦市历史文化名镇实行分区保护，依据《湖南省泸溪县浦市历史文化名镇保护规划》（以下简称保护规划）划分为历史文化核心保护区（以下简称核心区）、建设控制地带，", "泸溪县人民政府", .listed, "设立标志，予以公告"⟩
theorem rule_e88c8f675ce4_2 (e : Evidence) :
    recorded check_e88c8f675ce4_2 e = true ↔ e.inScope check_e88c8f675ce4_2.context = true ∧
      e.sameMatter = true ∧ required check_e88c8f675ce4_2 e :=
  recorded_iff check_e88c8f675ce4_2 e
example : tests check_e88c8f675ce4_2 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第二条（节选）　保护范围根据《花垣县边城历史文化名镇保护规划》(以下简称保护规划)划分为核心保护区、建设控制地带，由花垣县人民政府设立标识、标志。
明列经办方与办理记录
-/
def check_175780ba3bc3_2 : Rule :=
  ⟨"保护范围根据《花垣县边城历史文化名镇保护规划》(以下简称保护规划)划分为核心保护区、建设控制地带，", "花垣县人民政府", .listed, "设立标识、标志"⟩
theorem rule_175780ba3bc3_2 (e : Evidence) :
    recorded check_175780ba3bc3_2 e = true ↔ e.inScope check_175780ba3bc3_2.context = true ∧
      e.sameMatter = true ∧ required check_175780ba3bc3_2 e :=
  recorded_iff check_175780ba3bc3_2 e
example : tests check_175780ba3bc3_2 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
