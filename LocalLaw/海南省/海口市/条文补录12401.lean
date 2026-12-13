import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第六十三条（节选）　市人民代表大会选举产生的常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，本市出席海南省人民代表大会的代表，通过的专门委员会组成人员，由主席团发布市人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_7088bbed4a44_63 : Rule :=
  ⟨"市人民代表大会选举产生的常务委员会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，本市出席海南省人民代表大会的代表，通过的专门委员会组成人员，", "主席团", .listed, "发布市人民代表大会公告予以公布"⟩
theorem rule_7088bbed4a44_63 (e : Evidence) :
    recorded check_7088bbed4a44_63 e = true ↔ e.inScope check_7088bbed4a44_63.context = true ∧
      e.sameMatter = true ∧ required check_7088bbed4a44_63 e :=
  recorded_iff check_7088bbed4a44_63 e
example : tests check_7088bbed4a44_63 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
