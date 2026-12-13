import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三十三条（节选）　本市实施人才特派员制度，
制度运行与推行核对
-/
def check_cfb2d66d102a_33 : Rule :=
  ⟨"本市", .stated, "", .implement, none, "人才特派员制度"⟩
theorem rule_cfb2d66d102a_33 (e : Evidence) :
    review check_cfb2d66d102a_33 e = .matched ↔ confirmed check_cfb2d66d102a_33 e :=
  matched_iff check_cfb2d66d102a_33 e
example : tests check_cfb2d66d102a_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
