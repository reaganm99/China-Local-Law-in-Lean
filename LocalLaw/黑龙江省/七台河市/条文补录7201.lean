import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第九条（节选）　倭肯河流域水环境保护实行目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_4f04aee2ba23_9 : Rule :=
  ⟨"倭肯河流域水环境保护", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_4f04aee2ba23_9 (e : Evidence) :
    review check_4f04aee2ba23_9 e = .matched ↔ confirmed check_4f04aee2ba23_9 e :=
  matched_iff check_4f04aee2ba23_9 e
example : tests check_4f04aee2ba23_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
