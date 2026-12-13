import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第四十三条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付诸表决经过两年没有再次列入常务委员会会议议程审议的，由法制委员会提出终止审议或者延期审议的建议，常务委员会主任会议决定，并向常务委员会报告。
明列经办方与办理记录
-/
def check_eda75d09a9c1_43 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付诸表决经过两年没有再次列入常务委员会会议议程审议的，", "法制委员会", .listed, "提出终止审议或者延期审议的建议，常务委员会主任会议决定，并向常务委员会报告"⟩
theorem rule_eda75d09a9c1_43 (e : Evidence) :
    recorded check_eda75d09a9c1_43 e = true ↔ e.inScope check_eda75d09a9c1_43.context = true ∧
      e.sameMatter = true ∧ required check_eda75d09a9c1_43 e :=
  recorded_iff check_eda75d09a9c1_43 e
example : tests check_eda75d09a9c1_43 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第三十三条（节选）　供热设施需要更新改造的，费用由设施产权人承担。
明列经办方与办理记录
-/
def check_670cafe70ca9_33 : Rule :=
  ⟨"供热设施需要更新改造的，费用", "设施产权人", .listed, "承担"⟩
theorem rule_670cafe70ca9_33 (e : Evidence) :
    recorded check_670cafe70ca9_33 e = true ↔ e.inScope check_670cafe70ca9_33.context = true ∧
      e.sameMatter = true ∧ required check_670cafe70ca9_33 e :=
  recorded_iff check_670cafe70ca9_33 e
example : tests check_670cafe70ca9_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
