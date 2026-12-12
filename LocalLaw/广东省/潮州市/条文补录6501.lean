import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第十三条（节选）　凤凰山区域生态环境保护规划经批准后，由组织编制机关向社会公布。
明示承办与办理环节
-/
def check_fcdadaa00a97_13 : Rule :=
  ⟨"凤凰山区域生态环境保护规划经批准后，", false, .organization, "组织", .drafting, "编制机关向社会公布"⟩
theorem rule_fcdadaa00a97_13 (e : Evidence) :
    review check_fcdadaa00a97_13 e = .matched ↔ confirmed check_fcdadaa00a97_13 e :=
  matched_iff check_fcdadaa00a97_13 e
example : tests check_fcdadaa00a97_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第三十八条（节选）　市人民代表大会通过的地方性法规报经批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_03071e0ac407_38 : Rule :=
  ⟨"市人民代表大会通过的地方性法规报经批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_03071e0ac407_38 (e : Evidence) :
    review check_03071e0ac407_38 e = .matched ↔ confirmed check_03071e0ac407_38 e :=
  matched_iff check_03071e0ac407_38 e
example : tests check_03071e0ac407_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第六十四条（节选）　市人民代表大会常务委员会通过的地方性法规报经批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_03071e0ac407_64 : Rule :=
  ⟨"市人民代表大会常务委员会通过的地方性法规报经批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_03071e0ac407_64 (e : Evidence) :
    review check_03071e0ac407_64 e = .matched ↔ confirmed check_03071e0ac407_64 e :=
  matched_iff check_03071e0ac407_64 e
example : tests check_03071e0ac407_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_03071e0ac407_65 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_03071e0ac407_65 (e : Evidence) :
    review check_03071e0ac407_65 e = .matched ↔ confirmed check_03071e0ac407_65 e :=
  matched_iff check_03071e0ac407_65 e
example : tests check_03071e0ac407_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第三十二条（节选）　违反本条例第十四条、第十六条、第二十七条规定，对于擅自增加被跨越房屋高度等可能危及电力设施安全的，或者在依法划定的电力设施保护区内违法修建建筑物、构筑物或者堆放物品，危及电力设施安全的，由当地人民政府依法责令限期拆除或清除。
明示承办与办理环节
-/
def check_741c424fed92_32 : Rule :=
  ⟨"违反本条例第十四条、第十六条、第二十七条规定，对于擅自增加被跨越房屋高度等可能危及电力设施安全的，或者在依法划定的电力设施保护区内违法修建建筑物、构筑物或者堆放物品，危及电力设施安全的，", false, .government, "当地人民政府", .order, "依法责令限期拆除或清除"⟩
theorem rule_741c424fed92_32 (e : Evidence) :
    review check_741c424fed92_32 e = .matched ↔ confirmed check_741c424fed92_32 e :=
  matched_iff check_741c424fed92_32 e
example : tests check_741c424fed92_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
