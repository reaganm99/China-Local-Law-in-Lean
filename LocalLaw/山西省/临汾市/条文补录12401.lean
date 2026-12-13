import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第二十九条（节选）　违反本办法规定，在旅游景区（点）内建设妨碍或损害景观整体效果设施，由旅游主管部门或者相关部门责令停止违法行为，限期拆除，恢复原状。
备选经办方的同案记录
-/
def check_02a3183be6c9_29 : Rule :=
  ⟨"违反本办法规定，在旅游景区（点）内建设妨碍或损害景观整体效果设施，", "旅游主管部门", .either "相关部门", "责令停止违法行为，限期拆除，恢复原状"⟩
theorem rule_02a3183be6c9_29 (e : Evidence) :
    recorded check_02a3183be6c9_29 e = true ↔ e.inScope check_02a3183be6c9_29.context = true ∧
      e.sameMatter = true ∧ required check_02a3183be6c9_29 e :=
  recorded_iff check_02a3183be6c9_29 e
example : tests check_02a3183be6c9_29 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第二十二条（节选）　饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目，二级保护区内已建成的排放污染物的项目，一、二级保护区内原有排污口，由市、县（市、区）人民政府责令拆除或者关闭，并进行生态修复。
明列经办方与办理记录
-/
def check_95c4083e6d74_22 : Rule :=
  ⟨"饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目，二级保护区内已建成的排放污染物的项目，一、二级保护区内原有排污口，", "市、县（市、区）人民政府", .listed, "责令拆除或者关闭，并进行生态修复"⟩
theorem rule_95c4083e6d74_22 (e : Evidence) :
    recorded check_95c4083e6d74_22 e = true ↔ e.inScope check_95c4083e6d74_22.context = true ∧
      e.sameMatter = true ∧ required check_95c4083e6d74_22 e :=
  recorded_iff check_95c4083e6d74_22 e
example : tests check_95c4083e6d74_22 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
