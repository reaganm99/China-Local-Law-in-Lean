import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第三条（节选）　公园实行名录管理。
制度运行与推行核对
-/
def check_ef5102b19337_3 : Rule :=
  ⟨"公园", .stated, "", .operate, none, "名录管理"⟩
theorem rule_ef5102b19337_3 (e : Evidence) :
    review check_ef5102b19337_3 e = .matched ↔ confirmed check_ef5102b19337_3 e :=
  matched_iff check_ef5102b19337_3 e
example : tests check_ef5102b19337_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
