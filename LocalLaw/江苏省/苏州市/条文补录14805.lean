import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第二十八条（节选）　本市实行公民个人储血、家庭互助、单位互助和社会互助相结合的用血制度。
制度运行与推行核对
-/
def check_c99da1dd989b_28 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "公民个人储血、家庭互助、单位互助和社会互助相结合的用血制度"⟩
theorem rule_c99da1dd989b_28 (e : Evidence) :
    review check_c99da1dd989b_28 e = .matched ↔ confirmed check_c99da1dd989b_28 e :=
  matched_iff check_c99da1dd989b_28 e
example : tests check_c99da1dd989b_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
