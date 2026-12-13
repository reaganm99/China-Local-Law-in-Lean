import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第十条（节选）　由省人民政府农业农村、林业主管部门发布引种备案公告
原句承办机关与指定办理环节
-/
def check_9e61bd5e16bb_10 : Rule :=
  ⟨"", false, .department, "省人民政府农业农村、林业主管部门", .publication, "发布引种备案公告"⟩
theorem rule_9e61bd5e16bb_10 (e : Evidence) :
    review check_9e61bd5e16bb_10 e = .matched ↔ confirmed check_9e61bd5e16bb_10 e :=
  matched_iff check_9e61bd5e16bb_10 e
example : tests check_9e61bd5e16bb_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第三十四条（节选）　由有关人民政府或者卫生行政部门责令改正
原句承办机关与指定办理环节
-/
def check_47a5c4ea0190_34 : Rule :=
  ⟨"", false, .department, "有关人民政府或者卫生行政部门", .order, "责令改正"⟩
theorem rule_47a5c4ea0190_34 (e : Evidence) :
    review check_47a5c4ea0190_34 e = .matched ↔ confirmed check_47a5c4ea0190_34 e :=
  matched_iff check_47a5c4ea0190_34 e
example : tests check_47a5c4ea0190_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第十三条（节选）　由县级以上人民政府划定
原句承办机关与指定办理环节
-/
def check_0dada6e1046a_13 : Rule :=
  ⟨"", false, .government, "县级以上人民政府", .decision, "划定"⟩
theorem rule_0dada6e1046a_13 (e : Evidence) :
    review check_0dada6e1046a_13 e = .matched ↔ confirmed check_0dada6e1046a_13 e :=
  matched_iff check_0dada6e1046a_13 e
example : tests check_0dada6e1046a_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第十六条（节选）　由省人民政府公布
原句承办机关与指定办理环节
-/
def check_01b09441d620_16 : Rule :=
  ⟨"", false, .government, "省人民政府", .publication, "公布"⟩
theorem rule_01b09441d620_16 (e : Evidence) :
    review check_01b09441d620_16 e = .matched ↔ confirmed check_01b09441d620_16 e :=
  matched_iff check_01b09441d620_16 e
example : tests check_01b09441d620_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
