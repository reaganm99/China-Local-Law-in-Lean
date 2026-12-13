import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文节选
第十六条（节选）　由环境卫生主管部门组织生活垃圾收集运送处置单位按照国家和省有关规定处理
原句承办机关与指定办理环节
-/
def check_fe19e983ddc7_16 : Rule :=
  ⟨"", false, .department, "环境卫生主管部门", .operation, "组织生活垃圾收集运送处置单位按照国家和省有关规定处理"⟩
theorem rule_fe19e983ddc7_16 (e : Evidence) :
    review check_fe19e983ddc7_16 e = .matched ↔ confirmed check_fe19e983ddc7_16 e :=
  matched_iff check_fe19e983ddc7_16 e
example : tests check_fe19e983ddc7_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第二十九条（节选）　由省林业主管部门制定
原句承办机关与指定办理环节
-/
def check_a57b32c2d1d4_29 : Rule :=
  ⟨"", false, .department, "省林业主管部门", .drafting, "制定"⟩
theorem rule_a57b32c2d1d4_29 (e : Evidence) :
    review check_a57b32c2d1d4_29 e = .matched ↔ confirmed check_a57b32c2d1d4_29 e :=
  matched_iff check_a57b32c2d1d4_29 e
example : tests check_a57b32c2d1d4_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第二十二条（节选）　由省财政部门和物价部门制定
原句承办机关与指定办理环节
-/
def check_a171c15d6162_22 : Rule :=
  ⟨"", false, .department, "省财政部门和物价部门", .drafting, "制定"⟩
theorem rule_a171c15d6162_22 (e : Evidence) :
    review check_a171c15d6162_22 e = .matched ↔ confirmed check_a171c15d6162_22 e :=
  matched_iff check_a171c15d6162_22 e
example : tests check_a171c15d6162_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
