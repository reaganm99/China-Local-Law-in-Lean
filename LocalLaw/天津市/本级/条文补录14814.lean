import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第五条（节选）　在示范区建立健全激励机制和容错纠错机制，
制度建立和完善分项核对
-/
def check_3a3560ea55e1_5 : Rule :=
  ⟨"在示范区", .stated, "", .establish, (some .strengthen), "激励机制和容错纠错机制"⟩
theorem rule_3a3560ea55e1_5 (e : Evidence) :
    review check_3a3560ea55e1_5 e = .matched ↔ confirmed check_3a3560ea55e1_5 e :=
  matched_iff check_3a3560ea55e1_5 e
example : tests check_3a3560ea55e1_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
