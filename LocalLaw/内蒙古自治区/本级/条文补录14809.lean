import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第十条（节选）　主要农作物实行品种审定制度。
制度运行与推行核对
-/
def check_f5708e579131_10 : Rule :=
  ⟨"主要农作物", .stated, "", .operate, none, "品种审定制度"⟩
theorem rule_f5708e579131_10 (e : Evidence) :
    review check_f5708e579131_10 e = .matched ↔ confirmed check_f5708e579131_10 e :=
  matched_iff check_f5708e579131_10 e
example : tests check_f5708e579131_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第六条（节选）　自治区实行农村牧区扶贫开发目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_c79355125bd7_6 : Rule :=
  ⟨"自治区", .stated, "", .operate, none, "农村牧区扶贫开发目标责任制和考核评价制度"⟩
theorem rule_c79355125bd7_6 (e : Evidence) :
    review check_c79355125bd7_6 e = .matched ↔ confirmed check_c79355125bd7_6 e :=
  matched_iff check_c79355125bd7_6 e
example : tests check_c79355125bd7_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
