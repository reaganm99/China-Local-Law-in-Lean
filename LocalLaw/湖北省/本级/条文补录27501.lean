import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第三十八条（节选）　由街道办事处或者县（市、区）人民政府负责调查并依法处理
原句承办机关与指定办理环节
-/
def check_a588f2b4c5d3_38 : Rule :=
  ⟨"", false, .government, "街道办事处或者县（市、区）人民政府", .supervision, "负责调查并依法处理"⟩
theorem rule_a588f2b4c5d3_38 (e : Evidence) :
    review check_a588f2b4c5d3_38 e = .matched ↔ confirmed check_a588f2b4c5d3_38 e :=
  matched_iff check_a588f2b4c5d3_38 e
example : tests check_a588f2b4c5d3_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第三十四条（节选）　由乡镇或者县（市、区）人民政府负责调查并依法处理
原句承办机关与指定办理环节
-/
def check_1fce0984abe0_34 : Rule :=
  ⟨"", false, .government, "乡镇或者县（市、区）人民政府", .supervision, "负责调查并依法处理"⟩
theorem rule_1fce0984abe0_34 (e : Evidence) :
    review check_1fce0984abe0_34 e = .matched ↔ confirmed check_1fce0984abe0_34 e :=
  matched_iff check_1fce0984abe0_34 e
example : tests check_1fce0984abe0_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第十三条（节选）　由县级以上人民政府划定
原句承办机关与指定办理环节
-/
def check_1b3e925060c1_13 : Rule :=
  ⟨"", false, .government, "县级以上人民政府", .decision, "划定"⟩
theorem rule_1b3e925060c1_13 (e : Evidence) :
    review check_1b3e925060c1_13 e = .matched ↔ confirmed check_1b3e925060c1_13 e :=
  matched_iff check_1b3e925060c1_13 e
example : tests check_1b3e925060c1_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
