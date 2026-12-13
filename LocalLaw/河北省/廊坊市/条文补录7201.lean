import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第十一条（节选）　本市实行市容和环境卫生责任区制度。
制度运行与推行核对
-/
def check_7b42560fa6aa_11 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容和环境卫生责任区制度"⟩
theorem rule_7b42560fa6aa_11 (e : Evidence) :
    review check_7b42560fa6aa_11 e = .matched ↔ confirmed check_7b42560fa6aa_11 e :=
  matched_iff check_7b42560fa6aa_11 e
example : tests check_7b42560fa6aa_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
