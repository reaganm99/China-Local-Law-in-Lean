import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第三十条（节选）　由街道办事处或者不设区的市、市辖区的人民政府负责调查并依法处理
原句承办机关与指定办理环节
-/
def check_4b702b7d787b_30 : Rule :=
  ⟨"", false, .government, "街道办事处或者不设区的市、市辖区的人民政府", .supervision, "负责调查并依法处理"⟩
theorem rule_4b702b7d787b_30 (e : Evidence) :
    review check_4b702b7d787b_30 e = .matched ↔ confirmed check_4b702b7d787b_30 e :=
  matched_iff check_4b702b7d787b_30 e
example : tests check_4b702b7d787b_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第二十九条（节选）　由乡级或者县级人民政府负责调查并依法处理
原句承办机关与指定办理环节
-/
def check_62ffca8ef43f_29 : Rule :=
  ⟨"", false, .government, "乡级或者县级人民政府", .supervision, "负责调查并依法处理"⟩
theorem rule_62ffca8ef43f_29 (e : Evidence) :
    review check_62ffca8ef43f_29 e = .matched ↔ confirmed check_62ffca8ef43f_29 e :=
  matched_iff check_62ffca8ef43f_29 e
example : tests check_62ffca8ef43f_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
