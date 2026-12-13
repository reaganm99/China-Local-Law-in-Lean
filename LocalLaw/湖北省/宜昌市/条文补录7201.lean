import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第二十八条（节选）　本市建立公益慈善和志愿服务等文明行为记录工作制度。
制度建设动作核对
-/
def check_ac409b269bea_28 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "公益慈善和志愿服务等文明行为记录工作制度"⟩
theorem rule_ac409b269bea_28 (e : Evidence) :
    review check_ac409b269bea_28 e = .matched ↔ confirmed check_ac409b269bea_28 e :=
  matched_iff check_ac409b269bea_28 e
example : tests check_ac409b269bea_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
