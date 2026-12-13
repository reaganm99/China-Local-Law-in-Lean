import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第十五条（节选）　古树名木实行养护责任制。
制度运行与推行核对
-/
def check_e692d64eda79_15 : Rule :=
  ⟨"古树名木", .stated, "", .operate, none, "养护责任制"⟩
theorem rule_e692d64eda79_15 (e : Evidence) :
    review check_e692d64eda79_15 e = .matched ↔ confirmed check_e692d64eda79_15 e :=
  matched_iff check_e692d64eda79_15 e
example : tests check_e692d64eda79_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
