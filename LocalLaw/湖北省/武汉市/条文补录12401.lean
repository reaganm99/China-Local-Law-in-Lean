import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第三十六条（节选）　新建、改建和扩建住宅区，未按照国家、省和本市有关规定配套建设体育场地设施的，由规划、城市综合管理、建设等部门依法处理。
明列经办方与办理记录
-/
def check_bb68b8c52b37_36 : Rule :=
  ⟨"新建、改建和扩建住宅区，未按照国家、省和本市有关规定配套建设体育场地设施的，", "规划、城市综合管理、建设等部门", .listed, "依法处理"⟩
theorem rule_bb68b8c52b37_36 (e : Evidence) :
    recorded check_bb68b8c52b37_36 e = true ↔ e.inScope check_bb68b8c52b37_36.context = true ∧
      e.sameMatter = true ∧ required check_bb68b8c52b37_36 e :=
  recorded_iff check_bb68b8c52b37_36 e
example : tests check_bb68b8c52b37_36 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第六十七条（节选）　违法占用、破坏城市绿地或者擅自砍伐、移栽城市树木的，由园林部门按照《武汉市城市绿化条例》的规定予以查处。
明列经办方与办理记录
-/
def check_3af3303b7a9b_67 : Rule :=
  ⟨"违法占用、破坏城市绿地或者擅自砍伐、移栽城市树木的，", "园林部门", .listed, "按照《武汉市城市绿化条例》的规定予以查处"⟩
theorem rule_3af3303b7a9b_67 (e : Evidence) :
    recorded check_3af3303b7a9b_67 e = true ↔ e.inScope check_3af3303b7a9b_67.context = true ∧
      e.sameMatter = true ∧ required check_3af3303b7a9b_67 e :=
  recorded_iff check_3af3303b7a9b_67 e
example : tests check_3af3303b7a9b_67 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第二十六条（节选）　从事文化经营活动的单位和个人，违反工商、物价、税收、卫生等管理规定的，分别由工商、物价、税务、卫生行政管理部门按照有关法律、法规的规定处理。
明列经办方与办理记录
-/
def check_1ec5836c191b_26 : Rule :=
  ⟨"从事文化经营活动的单位和个人，违反工商、物价、税收、卫生等管理规定的，分别", "工商、物价、税务、卫生行政管理部门", .listed, "按照有关法律、法规的规定处理"⟩
theorem rule_1ec5836c191b_26 (e : Evidence) :
    recorded check_1ec5836c191b_26 e = true ↔ e.inScope check_1ec5836c191b_26.context = true ∧
      e.sameMatter = true ∧ required check_1ec5836c191b_26 e :=
  recorded_iff check_1ec5836c191b_26 e
example : tests check_1ec5836c191b_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
