import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第二十四条（节选）　在城市绿地内举办大型活动，活动主办方应当与城市绿地管理责任人签订协议，
与字限定与同案行为核对
-/
def check_381d4f5ef043_24 : Rule :=
  ⟨"在城市绿地内举办大型活动，活动主办方", false, .withParty, "城市绿地管理责任人", "签订", "协议"⟩
theorem rule_381d4f5ef043_24 (e : Evidence) :
    review check_381d4f5ef043_24 e = .matched ↔ confirmed check_381d4f5ef043_24 e :=
  matched_iff check_381d4f5ef043_24 e
example : tests check_381d4f5ef043_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第十六条（节选）　在燃气设施保护范围内，从事挖掘、打桩、敷设管道、钻探、顶进涵洞施工等工程建设活动可能影响燃气设施安全的，建设单位施工前应当与燃气经营者共同制定燃气设施保护方案，
与字限定与同案行为核对
-/
def check_696130ab9e2d_16 : Rule :=
  ⟨"在燃气设施保护范围内，从事挖掘、打桩、敷设管道、钻探、顶进涵洞施工等工程建设活动可能影响燃气设施安全的，建设单位施工前", false, .withParty, "燃气经营者", "共同", "制定燃气设施保护方案"⟩
theorem rule_696130ab9e2d_16 (e : Evidence) :
    review check_696130ab9e2d_16 e = .matched ↔ confirmed check_696130ab9e2d_16 e :=
  matched_iff check_696130ab9e2d_16 e
example : tests check_696130ab9e2d_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第十九条（节选）　依法取得管道燃气特许经营权的经营者应当与市、县（市、区）燃气主管部门签订特许经营协议，
与字限定与同案行为核对
-/
def check_696130ab9e2d_19 : Rule :=
  ⟨"依法取得管道燃气特许经营权的经营者", false, .withParty, "市、县（市、区）燃气主管部门", "签订", "特许经营协议"⟩
theorem rule_696130ab9e2d_19 (e : Evidence) :
    review check_696130ab9e2d_19 e = .matched ↔ confirmed check_696130ab9e2d_19 e :=
  matched_iff check_696130ab9e2d_19 e
example : tests check_696130ab9e2d_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
