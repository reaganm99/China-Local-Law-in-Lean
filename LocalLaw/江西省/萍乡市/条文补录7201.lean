import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第二十六条（节选）　本市实行文明行为记录制度。
制度运行与推行核对
-/
def check_2555d66fe92e_26 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "文明行为记录制度"⟩
theorem rule_2555d66fe92e_26 (e : Evidence) :
    review check_2555d66fe92e_26 e = .matched ↔ confirmed check_2555d66fe92e_26 e :=
  matched_iff check_2555d66fe92e_26 e
example : tests check_2555d66fe92e_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
