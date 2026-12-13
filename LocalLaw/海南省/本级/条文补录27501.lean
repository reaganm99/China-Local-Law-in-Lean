import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第三十六条（节选）　由乡镇人民代表大会予以公告
原句承办机关与指定办理环节
-/
def check_3763467d367c_36 : Rule :=
  ⟨"", false, .assembly, "乡镇人民代表大会", .publication, "予以公告"⟩
theorem rule_3763467d367c_36 (e : Evidence) :
    review check_3763467d367c_36 e = .matched ↔ confirmed check_3763467d367c_36 e :=
  matched_iff check_3763467d367c_36 e
example : tests check_3763467d367c_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第十六条（节选）　由村民会议讨论同意
原句承办机关与指定办理环节
-/
def check_c0a2890281fb_16 : Rule :=
  ⟨"", false, .meeting, "村民会议", .approval, "讨论同意"⟩
theorem rule_c0a2890281fb_16 (e : Evidence) :
    review check_c0a2890281fb_16 e = .matched ↔ confirmed check_c0a2890281fb_16 e :=
  matched_iff check_c0a2890281fb_16 e
example : tests check_c0a2890281fb_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第十八条（节选）　由省人民政府农业农村主管部门拟定
原句承办机关与指定办理环节
-/
def check_3a76c6a7c110_18 : Rule :=
  ⟨"", false, .department, "省人民政府农业农村主管部门", .drafting, "拟定"⟩
theorem rule_3a76c6a7c110_18 (e : Evidence) :
    review check_3a76c6a7c110_18 e = .matched ↔ confirmed check_3a76c6a7c110_18 e :=
  matched_iff check_3a76c6a7c110_18 e
example : tests check_3a76c6a7c110_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第十三条（节选）　必须由市、县、自治县人民政府提出有关占用永久基本农田的面积、具体地块、用途及国土空间规划修改方案等资料
原句承办机关与指定办理环节
-/
def check_64607af8c7d6_13 : Rule :=
  ⟨"必须", false, .government, "市、县、自治县人民政府", .drafting, "提出有关占用永久基本农田的面积、具体地块、用途及国土空间规划修改方案等资料"⟩
theorem rule_64607af8c7d6_13 (e : Evidence) :
    review check_64607af8c7d6_13 e = .matched ↔ confirmed check_64607af8c7d6_13 e :=
  matched_iff check_64607af8c7d6_13 e
example : tests check_64607af8c7d6_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
