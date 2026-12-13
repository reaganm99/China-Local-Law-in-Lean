import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第二十条（节选）　由县级以上人事行政部门责令改正
原句承办机关与指定办理环节
-/
def check_580fd4d878e2_20 : Rule :=
  ⟨"", false, .department, "县级以上人事行政部门", .order, "责令改正"⟩
theorem rule_580fd4d878e2_20 (e : Evidence) :
    review check_580fd4d878e2_20 e = .matched ↔ confirmed check_580fd4d878e2_20 e :=
  matched_iff check_580fd4d878e2_20 e
example : tests check_580fd4d878e2_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第三十八条（节选）　由上级主管部门、监察部门责令改正
原句承办机关与指定办理环节
-/
def check_5f8ced0e476d_38 : Rule :=
  ⟨"", false, .department, "上级主管部门、监察部门", .order, "责令改正"⟩
theorem rule_5f8ced0e476d_38 (e : Evidence) :
    review check_5f8ced0e476d_38 e = .matched ↔ confirmed check_5f8ced0e476d_38 e :=
  matched_iff check_5f8ced0e476d_38 e
example : tests check_5f8ced0e476d_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三十五条（节选）　由市、县（市、区）市场监督管理部门责令限期改正
原句承办机关与指定办理环节
-/
def check_90ce0cc03161_35 : Rule :=
  ⟨"", false, .department, "市、县（市、区）市场监督管理部门", .order, "责令限期改正"⟩
theorem rule_90ce0cc03161_35 (e : Evidence) :
    review check_90ce0cc03161_35 e = .matched ↔ confirmed check_90ce0cc03161_35 e :=
  matched_iff check_90ce0cc03161_35 e
example : tests check_90ce0cc03161_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
