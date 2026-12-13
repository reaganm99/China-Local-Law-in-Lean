import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第二十九条（节选）　由县（市）、区农业农村主管部门责令改正
原句承办机关与指定办理环节
-/
def check_430f518651dd_29 : Rule :=
  ⟨"", false, .department, "县（市）、区农业农村主管部门", .order, "责令改正"⟩
theorem rule_430f518651dd_29 (e : Evidence) :
    review check_430f518651dd_29 e = .matched ↔ confirmed check_430f518651dd_29 e :=
  matched_iff check_430f518651dd_29 e
example : tests check_430f518651dd_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第六十条（节选）　由其主管单位监督管理
原句承办机关与指定办理环节
-/
def check_87418de26d2b_60 : Rule :=
  ⟨"", false, .unit, "其主管单位", .supervision, "监督管理"⟩
theorem rule_87418de26d2b_60 (e : Evidence) :
    review check_87418de26d2b_60 e = .matched ↔ confirmed check_87418de26d2b_60 e :=
  matched_iff check_87418de26d2b_60 e
example : tests check_87418de26d2b_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
