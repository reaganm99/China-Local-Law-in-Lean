import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第二十七条（节选）　由省人民政府责令改正
原句承办机关与指定办理环节
-/
def check_1a48c0d79d73_27 : Rule :=
  ⟨"", false, .government, "省人民政府", .order, "责令改正"⟩
theorem rule_1a48c0d79d73_27 (e : Evidence) :
    review check_1a48c0d79d73_27 e = .matched ↔ confirmed check_1a48c0d79d73_27 e :=
  matched_iff check_1a48c0d79d73_27 e
example : tests check_1a48c0d79d73_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第四十八条（节选）　由本级人民代表大会常务委员会予以公告
原句承办机关与指定办理环节
-/
def check_79188b42c64e_48 : Rule :=
  ⟨"", false, .standing, "本级人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_79188b42c64e_48 (e : Evidence) :
    review check_79188b42c64e_48 e = .matched ↔ confirmed check_79188b42c64e_48 e :=
  matched_iff check_79188b42c64e_48 e
example : tests check_79188b42c64e_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第三十一条（节选）　由劳动行政主管部门责令改正
原句承办机关与指定办理环节
-/
def check_536d3066d874_31 : Rule :=
  ⟨"", false, .department, "劳动行政主管部门", .order, "责令改正"⟩
theorem rule_536d3066d874_31 (e : Evidence) :
    review check_536d3066d874_31 e = .matched ↔ confirmed check_536d3066d874_31 e :=
  matched_iff check_536d3066d874_31 e
example : tests check_536d3066d874_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第十七条（节选）　由县级以上地方人民政府划定
原句承办机关与指定办理环节
-/
def check_cdf282c000bd_17 : Rule :=
  ⟨"", false, .government, "县级以上地方人民政府", .decision, "划定"⟩
theorem rule_cdf282c000bd_17 (e : Evidence) :
    review check_cdf282c000bd_17 e = .matched ↔ confirmed check_cdf282c000bd_17 e :=
  matched_iff check_cdf282c000bd_17 e
example : tests check_cdf282c000bd_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第三十三条（节选）　由当地人民政府负责组织除治
原句承办机关与指定办理环节
-/
def check_cdf282c000bd_33 : Rule :=
  ⟨"", false, .government, "当地人民政府", .operation, "负责组织除治"⟩
theorem rule_cdf282c000bd_33 (e : Evidence) :
    review check_cdf282c000bd_33 e = .matched ↔ confirmed check_cdf282c000bd_33 e :=
  matched_iff check_cdf282c000bd_33 e
example : tests check_cdf282c000bd_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第二十五条（节选）　由当地人民政府负责组织除治
原句承办机关与指定办理环节
-/
def check_3111ea86d4ef_25 : Rule :=
  ⟨"", false, .government, "当地人民政府", .operation, "负责组织除治"⟩
theorem rule_3111ea86d4ef_25 (e : Evidence) :
    review check_3111ea86d4ef_25 e = .matched ↔ confirmed check_3111ea86d4ef_25 e :=
  matched_iff check_3111ea86d4ef_25 e
example : tests check_3111ea86d4ef_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
