import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第三条（节选）　古树名木实行属地保护管理，
制度运行与推行核对
-/
def check_e692d64eda79_3 : Rule :=
  ⟨"古树名木", .stated, "", .operate, none, "属地保护管理"⟩
theorem rule_e692d64eda79_3 (e : Evidence) :
    review check_e692d64eda79_3 e = .matched ↔ confirmed check_e692d64eda79_3 e :=
  matched_iff check_e692d64eda79_3 e
example : tests check_e692d64eda79_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第十二条（节选）　城镇容貌和环境卫生管理实行责任区制度。
制度运行与推行核对
-/
def check_4142b0dcd456_12 : Rule :=
  ⟨"城镇容貌和环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_4142b0dcd456_12 (e : Evidence) :
    review check_4142b0dcd456_12 e = .matched ↔ confirmed check_4142b0dcd456_12 e :=
  matched_iff check_4142b0dcd456_12 e
example : tests check_4142b0dcd456_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第二十六条（节选）　总体规划范围内的排灌站、涵洞、闸坝、生产桥等设施实行属地管理，
制度运行与推行核对
-/
def check_e4bb4907277a_26 : Rule :=
  ⟨"总体规划范围内的排灌站、涵洞、闸坝、生产桥等设施", .stated, "", .operate, none, "属地管理"⟩
theorem rule_e4bb4907277a_26 (e : Evidence) :
    review check_e4bb4907277a_26 e = .matched ↔ confirmed check_e4bb4907277a_26 e :=
  matched_iff check_e4bb4907277a_26 e
example : tests check_e4bb4907277a_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
