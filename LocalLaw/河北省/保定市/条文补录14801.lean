import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第十四条（节选）　本行政区内养犬实行名录化管理。
制度运行与推行核对
-/
def check_6bfb76cfe082_14 : Rule :=
  ⟨"本行政区内养犬", .stated, "", .operate, none, "名录化管理"⟩
theorem rule_6bfb76cfe082_14 (e : Evidence) :
    review check_6bfb76cfe082_14 e = .matched ↔ confirmed check_6bfb76cfe082_14 e :=
  matched_iff check_6bfb76cfe082_14 e
example : tests check_6bfb76cfe082_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
