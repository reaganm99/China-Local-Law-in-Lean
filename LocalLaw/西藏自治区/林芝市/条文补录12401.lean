import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第六十四条（节选）　市人民代表大会选举产生的市人民代表大会常务委员会主任、副主任、秘书长和委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，本市出席自治区人民代表大会的代表，通过的市人民代表大会专门委员会组成人员，通过的决议、决定，由主席团发布市人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_bbf407120c28_64 : Rule :=
  ⟨"市人民代表大会选举产生的市人民代表大会常务委员会主任、副主任、秘书长和委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，本市出席自治区人民代表大会的代表，通过的市人民代表大会专门委员会组成人员，通过的决议、决定，", "主席团", .listed, "发布市人民代表大会公告予以公布"⟩
theorem rule_bbf407120c28_64 (e : Evidence) :
    recorded check_bbf407120c28_64 e = true ↔ e.inScope check_bbf407120c28_64.context = true ∧
      e.sameMatter = true ∧ required check_bbf407120c28_64 e :=
  recorded_iff check_bbf407120c28_64 e
example : tests check_bbf407120c28_64 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
