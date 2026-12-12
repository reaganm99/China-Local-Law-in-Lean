import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第二十三条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_fd452a2f425b_23 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_fd452a2f425b_23 (e : Evidence) :
    review check_fd452a2f425b_23 e = .matched ↔ confirmed check_fd452a2f425b_23 e :=
  matched_iff check_fd452a2f425b_23 e
example : tests check_fd452a2f425b_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第十六条（节选）　未建立物业专项维修资金或者专项维修资金不足的，所需费用的具体筹集和使用办法由市人民政府制定。
明示承办与办理环节
-/
def check_daae9d32e122_16 : Rule :=
  ⟨"未建立物业专项维修资金或者专项维修资金不足的，所需费用的具体筹集和使用办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_daae9d32e122_16 (e : Evidence) :
    review check_daae9d32e122_16 e = .matched ↔ confirmed check_daae9d32e122_16 e :=
  matched_iff check_daae9d32e122_16 e
example : tests check_daae9d32e122_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
