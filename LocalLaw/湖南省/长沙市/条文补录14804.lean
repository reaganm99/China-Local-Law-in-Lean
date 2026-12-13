import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第七条（节选）　本市市区内实行电动车总量控制制度。
制度运行与推行核对
-/
def check_35bf5e19674b_7 : Rule :=
  ⟨"本市市区内", .stated, "", .operate, none, "电动车总量控制制度"⟩
theorem rule_35bf5e19674b_7 (e : Evidence) :
    review check_35bf5e19674b_7 e = .matched ↔ confirmed check_35bf5e19674b_7 e :=
  matched_iff check_35bf5e19674b_7 e
example : tests check_35bf5e19674b_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第十四条（节选）　市区内实行分区域限时货运制度。
制度运行与推行核对
-/
def check_35bf5e19674b_14 : Rule :=
  ⟨"市区内", .stated, "", .operate, none, "分区域限时货运制度"⟩
theorem rule_35bf5e19674b_14 (e : Evidence) :
    review check_35bf5e19674b_14 e = .matched ↔ confirmed check_35bf5e19674b_14 e :=
  matched_iff check_35bf5e19674b_14 e
example : tests check_35bf5e19674b_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第二十一条（节选）　生活垃圾分类投放实行管理责任人制度。
制度运行与推行核对
-/
def check_9a13eacbc090_21 : Rule :=
  ⟨"生活垃圾分类投放", .stated, "", .operate, none, "管理责任人制度"⟩
theorem rule_9a13eacbc090_21 (e : Evidence) :
    review check_9a13eacbc090_21 e = .matched ↔ confirmed check_9a13eacbc090_21 e :=
  matched_iff check_9a13eacbc090_21 e
example : tests check_9a13eacbc090_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
