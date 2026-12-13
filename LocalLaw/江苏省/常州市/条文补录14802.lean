import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第三十一条（节选）　对机动车驾驶人道路交通安全违法行为实行累积记分制度。
制度运行与推行核对
-/
def check_924585373bff_31 : Rule :=
  ⟨"对机动车驾驶人道路交通安全违法行为", .stated, "", .operate, none, "累积记分制度"⟩
theorem rule_924585373bff_31 (e : Evidence) :
    review check_924585373bff_31 e = .matched ↔ confirmed check_924585373bff_31 e :=
  matched_iff check_924585373bff_31 e
example : tests check_924585373bff_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
