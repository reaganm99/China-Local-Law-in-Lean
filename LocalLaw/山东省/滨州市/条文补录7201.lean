import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第二十四条（节选）　特定区域的城市绿地实行永久性保护制度。
制度运行与推行核对
-/
def check_2047fc9d98bc_24 : Rule :=
  ⟨"特定区域的城市绿地", .stated, "", .operate, none, "永久性保护制度"⟩
theorem rule_2047fc9d98bc_24 (e : Evidence) :
    review check_2047fc9d98bc_24 e = .matched ↔ confirmed check_2047fc9d98bc_24 e :=
  matched_iff check_2047fc9d98bc_24 e
example : tests check_2047fc9d98bc_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第十一条（节选）　城镇容貌和环境卫生管理实行责任区制度，
制度运行与推行核对
-/
def check_2db1b8a357d7_11 : Rule :=
  ⟨"城镇容貌和环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_2db1b8a357d7_11 (e : Evidence) :
    review check_2db1b8a357d7_11 e = .matched ↔ confirmed check_2db1b8a357d7_11 e :=
  matched_iff check_2db1b8a357d7_11 e
example : tests check_2db1b8a357d7_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
