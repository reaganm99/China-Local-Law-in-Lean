import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第四十二条（节选）　违反本条例第三十六条或者第三十七条规定的，由市、区（市）县生态环境主管部门按照相关法律、法规、规章的规定处理。
明列经办方与办理记录
-/
def check_d299359a93b4_42 : Rule :=
  ⟨"违反本条例第三十六条或者第三十七条规定的，", "市、区（市）县生态环境主管部门", .listed, "按照相关法律、法规、规章的规定处理"⟩
theorem rule_d299359a93b4_42 (e : Evidence) :
    recorded check_d299359a93b4_42 e = true ↔ e.inScope check_d299359a93b4_42.context = true ∧
      e.sameMatter = true ∧ required check_d299359a93b4_42 e :=
  recorded_iff check_d299359a93b4_42 e
example : tests check_d299359a93b4_42 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第四十九条（节选）　违反本条例规定的其他行为，由有关行政主管部门依照相关法律、法规、规章的规定处理。
明列经办方与办理记录
-/
def check_ab30fc61aa5b_49 : Rule :=
  ⟨"违反本条例规定的其他行为，", "有关行政主管部门", .listed, "依照相关法律、法规、规章的规定处理"⟩
theorem rule_ab30fc61aa5b_49 (e : Evidence) :
    recorded check_ab30fc61aa5b_49 e = true ↔ e.inScope check_ab30fc61aa5b_49.context = true ∧
      e.sameMatter = true ∧ required check_ab30fc61aa5b_49 e :=
  recorded_iff check_ab30fc61aa5b_49 e
example : tests check_ab30fc61aa5b_49 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第七十条（节选）　违反本条例第四十一条第二项、第三项或者第四十八条第四项、第五项规定之一的，由生态环境主管部门按照生态环境保护有关法律法规的规定处理。
明列经办方与办理记录
-/
def check_2a90d6335968_70 : Rule :=
  ⟨"违反本条例第四十一条第二项、第三项或者第四十八条第四项、第五项规定之一的，", "生态环境主管部门", .listed, "按照生态环境保护有关法律法规的规定处理"⟩
theorem rule_2a90d6335968_70 (e : Evidence) :
    recorded check_2a90d6335968_70 e = true ↔ e.inScope check_2a90d6335968_70.context = true ∧
      e.sameMatter = true ∧ required check_2a90d6335968_70 e :=
  recorded_iff check_2a90d6335968_70 e
example : tests check_2a90d6335968_70 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第二十三条（节选）　对责令限期自行拆除的违法建设，经查处机关依法催告、公告后，当事人仍不自行拆除的，查处机关应当作出强制拆除决定，由市、区（市）县人民政府责成有关部门依法实施强制拆除。
明列经办方与办理记录
-/
def check_f71d83d87f9e_23 : Rule :=
  ⟨"对责令限期自行拆除的违法建设，经查处机关依法催告、公告后，当事人仍不自行拆除的，查处机关应当作出强制拆除决定，", "市、区（市）县人民政府责成有关部门", .listed, "依法实施强制拆除"⟩
theorem rule_f71d83d87f9e_23 (e : Evidence) :
    recorded check_f71d83d87f9e_23 e = true ↔ e.inScope check_f71d83d87f9e_23.context = true ∧
      e.sameMatter = true ∧ required check_f71d83d87f9e_23 e :=
  recorded_iff check_f71d83d87f9e_23 e
example : tests check_f71d83d87f9e_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
