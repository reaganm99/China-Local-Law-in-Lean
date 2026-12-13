import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第十三条（节选）　农村生活垃圾实行上门分类收集制度。
制度运行与推行核对
-/
def check_c1ef0ed3419a_13 : Rule :=
  ⟨"农村生活垃圾", .stated, "", .operate, none, "上门分类收集制度"⟩
theorem rule_c1ef0ed3419a_13 (e : Evidence) :
    review check_c1ef0ed3419a_13 e = .matched ↔ confirmed check_c1ef0ed3419a_13 e :=
  matched_iff check_c1ef0ed3419a_13 e
example : tests check_c1ef0ed3419a_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第二十五条（节选）　市、县（区）人民政府建立暴雨灾害抢险救援资金保障机制，
制度建设动作核对
-/
def check_6d983bd94006_25 : Rule :=
  ⟨"市、县（区）人民政府", .stated, "", .establish, none, "暴雨灾害抢险救援资金保障机制"⟩
theorem rule_6d983bd94006_25 (e : Evidence) :
    review check_6d983bd94006_25 e = .matched ↔ confirmed check_6d983bd94006_25 e :=
  matched_iff check_6d983bd94006_25 e
example : tests check_6d983bd94006_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第十八条（节选）　革命旧址保护名录实行动态管理，
制度运行与推行核对
-/
def check_3639ae57cd04_18 : Rule :=
  ⟨"革命旧址保护名录", .stated, "", .operate, none, "动态管理"⟩
theorem rule_3639ae57cd04_18 (e : Evidence) :
    review check_3639ae57cd04_18 e = .matched ↔ confirmed check_3639ae57cd04_18 e :=
  matched_iff check_3639ae57cd04_18 e
example : tests check_3639ae57cd04_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
