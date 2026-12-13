import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第二条（节选）　本省依法实行公民无偿献血制度。
制度运行与推行核对
-/
def check_1d40a7474914_2 : Rule :=
  ⟨"本省", .stated, "依法", .operate, none, "公民无偿献血制度"⟩
theorem rule_1d40a7474914_2 (e : Evidence) :
    review check_1d40a7474914_2 e = .matched ↔ confirmed check_1d40a7474914_2 e :=
  matched_iff check_1d40a7474914_2 e
example : tests check_1d40a7474914_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
