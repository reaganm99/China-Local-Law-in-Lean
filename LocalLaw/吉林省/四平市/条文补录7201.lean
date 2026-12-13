import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第五条（节选）　水源地实行保护区及准保护区管理，
制度运行与推行核对
-/
def check_5058bfab234b_5 : Rule :=
  ⟨"水源地", .stated, "", .operate, none, "保护区及准保护区管理"⟩
theorem rule_5058bfab234b_5 (e : Evidence) :
    review check_5058bfab234b_5 e = .matched ↔ confirmed check_5058bfab234b_5 e :=
  matched_iff check_5058bfab234b_5 e
example : tests check_5058bfab234b_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
