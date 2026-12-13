import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第四十九条（节选）　青稞、油菜等农作物实行品种登记制度。
制度运行与推行核对
-/
def check_ff32757226c4_49 : Rule :=
  ⟨"青稞、油菜等农作物", .stated, "", .operate, none, "品种登记制度"⟩
theorem rule_ff32757226c4_49 (e : Evidence) :
    review check_ff32757226c4_49 e = .matched ↔ confirmed check_ff32757226c4_49 e :=
  matched_iff check_ff32757226c4_49 e
example : tests check_ff32757226c4_49 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
