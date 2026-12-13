import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第二十七条（节选）　饮用水水源保护区内已有的排污口、排放污染物的建设项目，饮用水水源一级保护区内已建成的与供水设施和保护饮用水水源无关的建设项目，由市、县（市、区）人民政府责令限期拆除或者关闭。
明列经办方与办理记录
-/
def check_2abe3c5e78cf_27 : Rule :=
  ⟨"饮用水水源保护区内已有的排污口、排放污染物的建设项目，饮用水水源一级保护区内已建成的与供水设施和保护饮用水水源无关的建设项目，", "市、县（市、区）人民政府", .listed, "责令限期拆除或者关闭"⟩
theorem rule_2abe3c5e78cf_27 (e : Evidence) :
    recorded check_2abe3c5e78cf_27 e = true ↔ e.inScope check_2abe3c5e78cf_27.context = true ∧
      e.sameMatter = true ∧ required check_2abe3c5e78cf_27 e :=
  recorded_iff check_2abe3c5e78cf_27 e
example : tests check_2abe3c5e78cf_27 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第二十七条（节选）　建设项目的建设、设计、施工、监理以及施工图审查、运行维护等单位违反本条例规定的行为，由住房和城市更新部门依法记入本地建筑市场信用监管系统。
明列经办方与办理记录
-/
def check_bc82e1c760da_27 : Rule :=
  ⟨"建设项目的建设、设计、施工、监理以及施工图审查、运行维护等单位违反本条例规定的行为，", "住房和城市更新部门", .listed, "依法记入本地建筑市场信用监管系统"⟩
theorem rule_bc82e1c760da_27 (e : Evidence) :
    recorded check_bc82e1c760da_27 e = true ↔ e.inScope check_bc82e1c760da_27.context = true ∧
      e.sameMatter = true ∧ required check_bc82e1c760da_27 e :=
  recorded_iff check_bc82e1c760da_27 e
example : tests check_bc82e1c760da_27 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
