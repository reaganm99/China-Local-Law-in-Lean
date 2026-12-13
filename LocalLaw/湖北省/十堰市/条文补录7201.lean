import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第七条（节选）　生态环境主管部门对扬尘污染防治实施统一监督管理，
制度运行与推行核对
-/
def check_9ac9a2dbc9d8_7 : Rule :=
  ⟨"生态环境主管部门对扬尘污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_9ac9a2dbc9d8_7 (e : Evidence) :
    review check_9ac9a2dbc9d8_7 e = .matched ↔ confirmed check_9ac9a2dbc9d8_7 e :=
  matched_iff check_9ac9a2dbc9d8_7 e
example : tests check_9ac9a2dbc9d8_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
