import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第九条（节选）　本市实行市容和环境卫生责任区制度。
制度运行与推行核对
-/
def check_87aa5a181f3a_9 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容和环境卫生责任区制度"⟩
theorem rule_87aa5a181f3a_9 (e : Evidence) :
    review check_87aa5a181f3a_9 e = .matched ↔ confirmed check_87aa5a181f3a_9 e :=
  matched_iff check_87aa5a181f3a_9 e
example : tests check_87aa5a181f3a_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
