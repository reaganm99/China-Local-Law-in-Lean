import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第十二条（节选）　市、县（区）人民政府应当实行大气环境质量目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_63f46cd41419_12 : Rule :=
  ⟨"市、县（区）人民政府", .duty, "", .operate, none, "大气环境质量目标责任制和考核评价制度"⟩
theorem rule_63f46cd41419_12 (e : Evidence) :
    review check_63f46cd41419_12 e = .matched ↔ confirmed check_63f46cd41419_12 e :=
  matched_iff check_63f46cd41419_12 e
example : tests check_63f46cd41419_12 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

end LocalLaw.Supplement
