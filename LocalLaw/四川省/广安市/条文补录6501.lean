import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第二十条（节选）　立法项目组由主任会议确定组长、副组长及成员，
明示承办与办理环节
-/
def check_a86f31bf00d7_20 : Rule :=
  ⟨"立法项目组", false, .meeting, "主任会议", .decision, "确定组长、副组长及成员"⟩
theorem rule_a86f31bf00d7_20 (e : Evidence) :
    review check_a86f31bf00d7_20 e = .matched ↔ confirmed check_a86f31bf00d7_20 e :=
  matched_iff check_a86f31bf00d7_20 e
example : tests check_a86f31bf00d7_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第六十条（节选）　市人民代表大会及其常务委员会制定的地方性法规经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布，
明示承办与办理环节
-/
def check_a86f31bf00d7_60 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规经省人民代表大会常务委员会批准后，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_a86f31bf00d7_60 (e : Evidence) :
    review check_a86f31bf00d7_60 e = .matched ↔ confirmed check_a86f31bf00d7_60 e :=
  matched_iff check_a86f31bf00d7_60 e
example : tests check_a86f31bf00d7_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第四十五条（节选）　违反本条例规定，擅自占用城市绿化规划用地、城市绿地或者改变绿化用地使用性质的，由城市管理行政执法部门责令改正、限期退还、恢复原状、赔偿损失，
明示承办与办理环节
-/
def check_95a3f9332520_45 : Rule :=
  ⟨"违反本条例规定，擅自占用城市绿化规划用地、城市绿地或者改变绿化用地使用性质的，", false, .department, "城市管理行政执法部门", .order, "责令改正、限期退还、恢复原状、赔偿损失"⟩
theorem rule_95a3f9332520_45 (e : Evidence) :
    review check_95a3f9332520_45 e = .matched ↔ confirmed check_95a3f9332520_45 e :=
  matched_iff check_95a3f9332520_45 e
example : tests check_95a3f9332520_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第四十六条（节选）　违反本条例规定，损坏城市绿化及其设施的，由城市管理行政执法部门责令停止侵害、恢复原状；
明示承办与办理环节
-/
def check_95a3f9332520_46 : Rule :=
  ⟨"违反本条例规定，损坏城市绿化及其设施的，", false, .department, "城市管理行政执法部门", .order, "责令停止侵害、恢复原状"⟩
theorem rule_95a3f9332520_46 (e : Evidence) :
    review check_95a3f9332520_46 e = .matched ↔ confirmed check_95a3f9332520_46 e :=
  matched_iff check_95a3f9332520_46 e
example : tests check_95a3f9332520_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第四十八条（节选）　违反本条例第三十三条规定，擅自砍伐、移植树木的，由城市管理行政执法部门责令停止侵害、赔偿损失，
明示承办与办理环节
-/
def check_95a3f9332520_48 : Rule :=
  ⟨"违反本条例第三十三条规定，擅自砍伐、移植树木的，", false, .department, "城市管理行政执法部门", .order, "责令停止侵害、赔偿损失"⟩
theorem rule_95a3f9332520_48 (e : Evidence) :
    review check_95a3f9332520_48 e = .matched ↔ confirmed check_95a3f9332520_48 e :=
  matched_iff check_95a3f9332520_48 e
example : tests check_95a3f9332520_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
