import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第十六条（节选）　本市实行女职工特殊权益保护专项集体合同制度。
制度运行与推行核对
-/
def check_ccfc7a60feb6_16 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "女职工特殊权益保护专项集体合同制度"⟩
theorem rule_ccfc7a60feb6_16 (e : Evidence) :
    review check_ccfc7a60feb6_16 e = .matched ↔ confirmed check_ccfc7a60feb6_16 e :=
  matched_iff check_ccfc7a60feb6_16 e
example : tests check_ccfc7a60feb6_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
