import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第十七条（节选）　城市绿地实行绿线管理。
制度运行与推行核对
-/
def check_5b060620975d_17 : Rule :=
  ⟨"城市绿地", .stated, "", .operate, none, "绿线管理"⟩
theorem rule_5b060620975d_17 (e : Evidence) :
    review check_5b060620975d_17 e = .matched ↔ confirmed check_5b060620975d_17 e :=
  matched_iff check_5b060620975d_17 e
example : tests check_5b060620975d_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第五条（节选）　对大气环境质量改善目标和大气污染防治重点任务实行目标责任制度、考核评价制度。
制度运行与推行核对
-/
def check_6937638dab03_5 : Rule :=
  ⟨"对大气环境质量改善目标和大气污染防治重点任务", .stated, "", .operate, none, "目标责任制度、考核评价制度"⟩
theorem rule_6937638dab03_5 (e : Evidence) :
    review check_6937638dab03_5 e = .matched ↔ confirmed check_6937638dab03_5 e :=
  matched_iff check_6937638dab03_5 e
example : tests check_6937638dab03_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第十七条（节选）　煤炭资源储量实行统一登记、统计和核销制度。
制度运行与推行核对
-/
def check_a58592d3c24a_17 : Rule :=
  ⟨"煤炭资源储量", .stated, "", .operate, none, "统一登记、统计和核销制度"⟩
theorem rule_a58592d3c24a_17 (e : Evidence) :
    review check_a58592d3c24a_17 e = .matched ↔ confirmed check_a58592d3c24a_17 e :=
  matched_iff check_a58592d3c24a_17 e
example : tests check_a58592d3c24a_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第二十一条（节选）　煤炭矿山企业开采煤炭资源实行采区回采率考核制度。
制度运行与推行核对
-/
def check_a58592d3c24a_21 : Rule :=
  ⟨"煤炭矿山企业开采煤炭资源", .stated, "", .operate, none, "采区回采率考核制度"⟩
theorem rule_a58592d3c24a_21 (e : Evidence) :
    review check_a58592d3c24a_21 e = .matched ↔ confirmed check_a58592d3c24a_21 e :=
  matched_iff check_a58592d3c24a_21 e
example : tests check_a58592d3c24a_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第十条（节选）　餐厨废弃物的产生实行申报制度。
制度运行与推行核对
-/
def check_484ceb686cc5_10 : Rule :=
  ⟨"餐厨废弃物的产生", .stated, "", .operate, none, "申报制度"⟩
theorem rule_484ceb686cc5_10 (e : Evidence) :
    review check_484ceb686cc5_10 e = .matched ↔ confirmed check_484ceb686cc5_10 e :=
  matched_iff check_484ceb686cc5_10 e
example : tests check_484ceb686cc5_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
