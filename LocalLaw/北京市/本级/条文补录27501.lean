import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第二十四条（节选）　由区人民代表大会常务委员会决定
原句承办机关与指定办理环节
-/
def check_ca5e1d356da0_24 : Rule :=
  ⟨"", false, .standing, "区人民代表大会常务委员会", .decision, "决定"⟩
theorem rule_ca5e1d356da0_24 (e : Evidence) :
    review check_ca5e1d356da0_24 e = .matched ↔ confirmed check_ca5e1d356da0_24 e :=
  matched_iff check_ca5e1d356da0_24 e
example : tests check_ca5e1d356da0_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第三十六条（节选）　由市科学技术部门责令停止违法行为
原句承办机关与指定办理环节
-/
def check_114fb6490470_36 : Rule :=
  ⟨"", false, .department, "市科学技术部门", .order, "责令停止违法行为"⟩
theorem rule_114fb6490470_36 (e : Evidence) :
    review check_114fb6490470_36 e = .matched ↔ confirmed check_114fb6490470_36 e :=
  matched_iff check_114fb6490470_36 e
example : tests check_114fb6490470_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第三十七条（节选）　由市科学技术部门责令限期改正
原句承办机关与指定办理环节
-/
def check_114fb6490470_37 : Rule :=
  ⟨"", false, .department, "市科学技术部门", .order, "责令限期改正"⟩
theorem rule_114fb6490470_37 (e : Evidence) :
    review check_114fb6490470_37 e = .matched ↔ confirmed check_114fb6490470_37 e :=
  matched_iff check_114fb6490470_37 e
example : tests check_114fb6490470_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第四十条（节选）　由区、县人民政府责令改正
原句承办机关与指定办理环节
-/
def check_c8e0383d6045_40 : Rule :=
  ⟨"", false, .government, "区、县人民政府", .order, "责令改正"⟩
theorem rule_c8e0383d6045_40 (e : Evidence) :
    review check_c8e0383d6045_40 e = .matched ↔ confirmed check_c8e0383d6045_40 e :=
  matched_iff check_c8e0383d6045_40 e
example : tests check_c8e0383d6045_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
