import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第十条（节选）　历史建筑保护实行名录管理。
制度运行与推行核对
-/
def check_1df13cb0f7ea_10 : Rule :=
  ⟨"历史建筑保护", .stated, "", .operate, none, "名录管理"⟩
theorem rule_1df13cb0f7ea_10 (e : Evidence) :
    review check_1df13cb0f7ea_10 e = .matched ↔ confirmed check_1df13cb0f7ea_10 e :=
  matched_iff check_1df13cb0f7ea_10 e
example : tests check_1df13cb0f7ea_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第四十二条（节选）　县级以上人民政府逐步实行城市生活垃圾分类投放、收集、运输和处置制度，
制度运行与推行核对
-/
def check_b173d151d448_42 : Rule :=
  ⟨"县级以上人民政府", .stated, "逐步", .operate, none, "城市生活垃圾分类投放、收集、运输和处置制度"⟩
theorem rule_b173d151d448_42 (e : Evidence) :
    review check_b173d151d448_42 e = .matched ↔ confirmed check_b173d151d448_42 e :=
  matched_iff check_b173d151d448_42 e
example : tests check_b173d151d448_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第六条（节选）　立法规划项目库实行动态管理，
制度运行与推行核对
-/
def check_fd807b6b9127_6 : Rule :=
  ⟨"立法规划项目库", .stated, "", .operate, none, "动态管理"⟩
theorem rule_fd807b6b9127_6 (e : Evidence) :
    review check_fd807b6b9127_6 e = .matched ↔ confirmed check_fd807b6b9127_6 e :=
  matched_iff check_fd807b6b9127_6 e
example : tests check_fd807b6b9127_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
