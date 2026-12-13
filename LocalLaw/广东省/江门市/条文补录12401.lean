import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第六十八条（节选）　常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_3fd52927ae36_68 : Rule :=
  ⟨"常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_3fd52927ae36_68 (e : Evidence) :
    recorded check_3fd52927ae36_68 e = true ↔ e.inScope check_3fd52927ae36_68.context = true ∧
      e.sameMatter = true ∧ required check_3fd52927ae36_68 e :=
  recorded_iff check_3fd52927ae36_68 e
example : tests check_3fd52927ae36_68 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第五十五条（节选）　社会服务的具体实施办法由市人民政府另行规定。
明列经办方与办理记录
-/
def check_a3288ac936e8_55 : Rule :=
  ⟨"社会服务的具体实施办法", "市人民政府", .listed, "另行规定"⟩
theorem rule_a3288ac936e8_55 (e : Evidence) :
    recorded check_a3288ac936e8_55 e = true ↔ e.inScope check_a3288ac936e8_55.context = true ∧
      e.sameMatter = true ∧ required check_a3288ac936e8_55 e :=
  recorded_iff check_a3288ac936e8_55 e
example : tests check_a3288ac936e8_55 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第三十六条（节选）　违反本条例第二十条第一项规定，擅自使用或者伪造新会柑、新会陈皮地理标志产品名称及专用标志的，由市场监督管理主管部门依法进行查处。
明列经办方与办理记录
-/
def check_ff05701a1763_36 : Rule :=
  ⟨"违反本条例第二十条第一项规定，擅自使用或者伪造新会柑、新会陈皮地理标志产品名称及专用标志的，", "市场监督管理主管部门", .listed, "依法进行查处"⟩
theorem rule_ff05701a1763_36 (e : Evidence) :
    recorded check_ff05701a1763_36 e = true ↔ e.inScope check_ff05701a1763_36.context = true ∧
      e.sameMatter = true ∧ required check_ff05701a1763_36 e :=
  recorded_iff check_ff05701a1763_36 e
example : tests check_ff05701a1763_36 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
