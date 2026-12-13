import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第三十七条（节选）　由市人民代表大会常务委员会予以公告
原句承办机关与指定办理环节
-/
def check_271db2382d6f_37 : Rule :=
  ⟨"", false, .standing, "市人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_271db2382d6f_37 (e : Evidence) :
    review check_271db2382d6f_37 e = .matched ↔ confirmed check_271db2382d6f_37 e :=
  matched_iff check_271db2382d6f_37 e
example : tests check_271db2382d6f_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第三十七条（节选）　由乡（镇）人民政府责令停止侵害
原句承办机关与指定办理环节
-/
def check_5da3b8f500b4_37 : Rule :=
  ⟨"", false, .government, "乡（镇）人民政府", .order, "责令停止侵害"⟩
theorem rule_5da3b8f500b4_37 (e : Evidence) :
    review check_5da3b8f500b4_37 e = .matched ↔ confirmed check_5da3b8f500b4_37 e :=
  matched_iff check_5da3b8f500b4_37 e
example : tests check_5da3b8f500b4_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
