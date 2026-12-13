import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第二十六条（节选）　村（居）民委员会建立完善信用评价机制，
制度建立和完善分项核对
-/
def check_f0e6ee2ddbb1_26 : Rule :=
  ⟨"村（居）民委员会", .stated, "", .establish, (some .improve), "信用评价机制"⟩
theorem rule_f0e6ee2ddbb1_26 (e : Evidence) :
    review check_f0e6ee2ddbb1_26 e = .matched ↔ confirmed check_f0e6ee2ddbb1_26 e :=
  matched_iff check_f0e6ee2ddbb1_26 e
example : tests check_f0e6ee2ddbb1_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
