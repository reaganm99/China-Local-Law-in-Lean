import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第六条（节选）　古树后备资源保护实行养护责任人制度。
制度运行与推行核对
-/
def check_a93356ec1a65_6 : Rule :=
  ⟨"古树后备资源保护", .stated, "", .operate, none, "养护责任人制度"⟩
theorem rule_a93356ec1a65_6 (e : Evidence) :
    review check_a93356ec1a65_6 e = .matched ↔ confirmed check_a93356ec1a65_6 e :=
  matched_iff check_a93356ec1a65_6 e
example : tests check_a93356ec1a65_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
