import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第四十一条（节选）　本市建立健全接诉即办工作容错纠错机制，
制度建立和完善分项核对
-/
def check_4ef4e43f5313_41 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "接诉即办工作容错纠错机制"⟩
theorem rule_4ef4e43f5313_41 (e : Evidence) :
    review check_4ef4e43f5313_41 e = .matched ↔ confirmed check_4ef4e43f5313_41 e :=
  matched_iff check_4ef4e43f5313_41 e
example : tests check_4ef4e43f5313_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
