import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第三十二条（节选）　车位、车库不足，确需利用业主共用的道路或者其他公共场地作为车位的，其车位设置、管理、收费等事项由业主大会会议决定，
明示承办与办理环节
-/
def check_1eda1e2d04f7_32 : Rule :=
  ⟨"车位、车库不足，确需利用业主共用的道路或者其他公共场地作为车位的，其车位设置、管理、收费等事项", false, .meeting, "业主大会会议", .decision, "决定"⟩
theorem rule_1eda1e2d04f7_32 (e : Evidence) :
    review check_1eda1e2d04f7_32 e = .matched ↔ confirmed check_1eda1e2d04f7_32 e :=
  matched_iff check_1eda1e2d04f7_32 e
example : tests check_1eda1e2d04f7_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
