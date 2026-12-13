import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第二十四条（节选）　有本条例第二十三条(一)行为的，由市人民代表大会及其常务委员会责成市人民政府予以纠正。
明列经办方与办理记录
-/
def check_23b58d4111ba_24 : Rule :=
  ⟨"有本条例第二十三条(一)行为的，", "市人民代表大会及其常务委员会责成市人民政府", .listed, "予以纠正"⟩
theorem rule_23b58d4111ba_24 (e : Evidence) :
    recorded check_23b58d4111ba_24 e = true ↔ e.inScope check_23b58d4111ba_24.context = true ∧
      e.sameMatter = true ∧ required check_23b58d4111ba_24 e :=
  recorded_iff check_23b58d4111ba_24 e
example : tests check_23b58d4111ba_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第七十六条（节选）　未成立业主大会的，续筹的具体管理办法由市物业行政主管部门会同财政部门制定。
牵头方与会同方的同案记录
-/
def check_eb7a7c354e0f_76 : Rule :=
  ⟨"未成立业主大会的，续筹的具体管理办法", "市物业行政主管部门", .joined "财政部门", "制定"⟩
theorem rule_eb7a7c354e0f_76 (e : Evidence) :
    recorded check_eb7a7c354e0f_76 e = true ↔ e.inScope check_eb7a7c354e0f_76.context = true ∧
      e.sameMatter = true ∧ required check_eb7a7c354e0f_76 e :=
  recorded_iff check_eb7a7c354e0f_76 e
example : tests check_eb7a7c354e0f_76 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
