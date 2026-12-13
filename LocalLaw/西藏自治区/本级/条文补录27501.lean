import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第三十二条（节选）　由不动产登记机构统一登记造册
原句承办机关与指定办理环节
-/
def check_e48b5233847f_32 : Rule :=
  ⟨"", false, .agency, "不动产登记机构", .operation, "统一登记造册"⟩
theorem rule_e48b5233847f_32 (e : Evidence) :
    review check_e48b5233847f_32 e = .matched ↔ confirmed check_e48b5233847f_32 e :=
  matched_iff check_e48b5233847f_32 e
example : tests check_e48b5233847f_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第五十四条（节选）　由责任单位承担邮电部门为解决用户使用邮电采取的临时措施所需的费用
原句承办机关与指定办理环节
-/
def check_c351da1cef2c_54 : Rule :=
  ⟨"", false, .unit, "责任单位", .operation, "承担邮电部门为解决用户使用邮电采取的临时措施所需的费用"⟩
theorem rule_c351da1cef2c_54 (e : Evidence) :
    review check_c351da1cef2c_54 e = .matched ↔ confirmed check_c351da1cef2c_54 e :=
  matched_iff check_c351da1cef2c_54 e
example : tests check_c351da1cef2c_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
