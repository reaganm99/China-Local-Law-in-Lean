import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第七十四条（节选）　代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名，由大会执行主席安排发言顺序。
明列经办方与办理记录
-/
def check_6c7a4130b23d_74 : Rule :=
  ⟨"代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名，", "大会", .listed, "执行主席安排发言顺序"⟩
theorem rule_6c7a4130b23d_74 (e : Evidence) :
    recorded check_6c7a4130b23d_74 e = true ↔ e.inScope check_6c7a4130b23d_74.context = true ∧
      e.sameMatter = true ∧ required check_6c7a4130b23d_74 e :=
  recorded_iff check_6c7a4130b23d_74 e
example : tests check_6c7a4130b23d_74 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第七十九条（节选）　自治州人民代表大会选举的自治州人民代表大会常务委员会主任、副主任、秘书长、委员，自治州人民政府州长、副州长，自治州监察委员会主任，自治州中级人民法院院长，自治州人民检察院检察长，通过的自治州人民代表大会专门委员会成员，选举的本州出席自治区人民代表大会代表名单，由自治州人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_6c7a4130b23d_79 : Rule :=
  ⟨"自治州人民代表大会选举的自治州人民代表大会常务委员会主任、副主任、秘书长、委员，自治州人民政府州长、副州长，自治州监察委员会主任，自治州中级人民法院院长，自治州人民检察院检察长，通过的自治州人民代表大会专门委员会成员，选举的本州出席自治区人民代表大会代表名单，", "自治州人民代表大会", .listed, "公告予以公布"⟩
theorem rule_6c7a4130b23d_79 (e : Evidence) :
    recorded check_6c7a4130b23d_79 e = true ↔ e.inScope check_6c7a4130b23d_79.context = true ∧
      e.sameMatter = true ∧ required check_6c7a4130b23d_79 e :=
  recorded_iff check_6c7a4130b23d_79 e
example : tests check_6c7a4130b23d_79 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
