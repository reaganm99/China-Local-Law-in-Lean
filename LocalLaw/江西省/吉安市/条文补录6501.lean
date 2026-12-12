import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第五十四条（节选）　违反本条例第三十七条规定，单位或者个人不缴纳生活垃圾处理费的，由市容和环境卫生主管部门责令限期缴纳，
明示承办与办理环节
-/
def check_8c7b31f3f7b5_54 : Rule :=
  ⟨"违反本条例第三十七条规定，单位或者个人不缴纳生活垃圾处理费的，", false, .department, "市容和环境卫生主管部门", .order, "责令限期缴纳"⟩
theorem rule_8c7b31f3f7b5_54 (e : Evidence) :
    review check_8c7b31f3f7b5_54 e = .matched ↔ confirmed check_8c7b31f3f7b5_54 e :=
  matched_iff check_8c7b31f3f7b5_54 e
example : tests check_8c7b31f3f7b5_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第十四条（节选）　综合性、全局性、基础性的重要地方性法规草案，由市人民政府法制工作机构组织起草，
明示承办与办理环节
-/
def check_66c67b599b06_14 : Rule :=
  ⟨"综合性、全局性、基础性的重要地方性法规草案，", false, .agency, "市人民政府法制工作机构", .operation, "组织起草"⟩
theorem rule_66c67b599b06_14 (e : Evidence) :
    review check_66c67b599b06_14 e = .matched ↔ confirmed check_66c67b599b06_14 e :=
  matched_iff check_66c67b599b06_14 e
example : tests check_66c67b599b06_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
