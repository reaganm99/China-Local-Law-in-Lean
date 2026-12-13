import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《哈尔滨市寒冷季节室外劳动保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559
原文节选
第八条（节选）　违反本规定，用人单位无正当理由拒不进行集体协商的，由区、县（市）人民政府责令改正。
责令改正事项核对
-/
def check_9922a33d71d1_8 : Rule :=
  ⟨"违反本规定，用人单位无正当理由拒不进行集体协商的", "区、县（市）人民政府", "改正", .unspecified⟩
theorem rule_9922a33d71d1_8 (e : Evidence) :
    review check_9922a33d71d1_8 e = .matched ↔ confirmed check_9922a33d71d1_8 e :=
  matched_iff check_9922a33d71d1_8 e
example : tests check_9922a33d71d1_8 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第二十九条（节选）　违反本条例第二十五条第二款，第二十六条规定的，由市或者区、县（市）民政部门责令限期改正，
责令限期改正事项核对
-/
def check_1b7ca53c8619_29 : Rule :=
  ⟨"违反本条例第二十五条第二款，第二十六条规定的", "市或者区、县（市）民政部门", "改正", .deadline⟩
theorem rule_1b7ca53c8619_29 (e : Evidence) :
    review check_1b7ca53c8619_29 e = .matched ↔ confirmed check_1b7ca53c8619_29 e :=
  matched_iff check_1b7ca53c8619_29 e
example : tests check_1b7ca53c8619_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
