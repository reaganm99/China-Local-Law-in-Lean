import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第二条（节选）　信江饮用水水源实行保护区制度。
制度运行与推行核对
-/
def check_b61346a612a5_2 : Rule :=
  ⟨"信江饮用水水源", .stated, "", .operate, none, "保护区制度"⟩
theorem rule_b61346a612a5_2 (e : Evidence) :
    review check_b61346a612a5_2 e = .matched ↔ confirmed check_b61346a612a5_2 e :=
  matched_iff check_b61346a612a5_2 e
example : tests check_b61346a612a5_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
