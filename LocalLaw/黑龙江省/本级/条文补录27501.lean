import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第六十二条（节选）　由本级人民代表大会常务委员会予以公告
原句承办机关与指定办理环节
-/
def check_84ad85b43a94_62 : Rule :=
  ⟨"", false, .standing, "本级人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_84ad85b43a94_62 (e : Evidence) :
    review check_84ad85b43a94_62 e = .matched ↔ confirmed check_84ad85b43a94_62 e :=
  matched_iff check_84ad85b43a94_62 e
example : tests check_84ad85b43a94_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第十七条（节选）　由产权单位收回
原句承办机关与指定办理环节
-/
def check_3cb78e362f64_17 : Rule :=
  ⟨"", false, .unit, "产权单位", .response, "收回"⟩
theorem rule_3cb78e362f64_17 (e : Evidence) :
    review check_3cb78e362f64_17 e = .matched ↔ confirmed check_3cb78e362f64_17 e :=
  matched_iff check_3cb78e362f64_17 e
example : tests check_3cb78e362f64_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第十四条（节选）　由主任会议讨论决定
原句承办机关与指定办理环节
-/
def check_4c1bc09cc0a7_14 : Rule :=
  ⟨"", false, .meeting, "主任会议", .approval, "讨论决定"⟩
theorem rule_4c1bc09cc0a7_14 (e : Evidence) :
    review check_4c1bc09cc0a7_14 e = .matched ↔ confirmed check_4c1bc09cc0a7_14 e :=
  matched_iff check_4c1bc09cc0a7_14 e
example : tests check_4c1bc09cc0a7_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第三十五条（节选）　由省教育行政部门取消其考试资格或者录取资格
原句承办机关与指定办理环节
-/
def check_a82d1d841bfd_35 : Rule :=
  ⟨"", false, .department, "省教育行政部门", .response, "取消其考试资格或者录取资格"⟩
theorem rule_a82d1d841bfd_35 (e : Evidence) :
    review check_a82d1d841bfd_35 e = .matched ↔ confirmed check_a82d1d841bfd_35 e :=
  matched_iff check_a82d1d841bfd_35 e
example : tests check_a82d1d841bfd_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第五十八条（节选）　由省人民政府消防救援机构规定并公告
原句承办机关与指定办理环节
-/
def check_b3b514684164_58 : Rule :=
  ⟨"", false, .agency, "省人民政府消防救援机构", .decision, "规定并公告"⟩
theorem rule_b3b514684164_58 (e : Evidence) :
    review check_b3b514684164_58 e = .matched ↔ confirmed check_b3b514684164_58 e :=
  matched_iff check_b3b514684164_58 e
example : tests check_b3b514684164_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第二十一条（节选）　由上一级或者本级人民政府予以通报批评
原句承办机关与指定办理环节
-/
def check_99e94f673fd2_21 : Rule :=
  ⟨"", false, .government, "上一级或者本级人民政府", .publication, "予以通报批评"⟩
theorem rule_99e94f673fd2_21 (e : Evidence) :
    review check_99e94f673fd2_21 e = .matched ↔ confirmed check_99e94f673fd2_21 e :=
  matched_iff check_99e94f673fd2_21 e
example : tests check_99e94f673fd2_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
