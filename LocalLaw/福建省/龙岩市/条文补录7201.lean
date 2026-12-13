import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第十二条（节选）　本市建立饮用水水源保护区制度。
制度建设动作核对
-/
def check_c2062644816b_12 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "饮用水水源保护区制度"⟩
theorem rule_c2062644816b_12 (e : Evidence) :
    review check_c2062644816b_12 e = .matched ↔ confirmed check_c2062644816b_12 e :=
  matched_iff check_c2062644816b_12 e
example : tests check_c2062644816b_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
