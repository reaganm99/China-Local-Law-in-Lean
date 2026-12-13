import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第十八条（节选）　流域内实行河湖水域岸线分区管理。
制度运行与推行核对
-/
def check_48e279dddc45_18 : Rule :=
  ⟨"流域内", .stated, "", .operate, none, "河湖水域岸线分区管理"⟩
theorem rule_48e279dddc45_18 (e : Evidence) :
    review check_48e279dddc45_18 e = .matched ↔ confirmed check_48e279dddc45_18 e :=
  matched_iff check_48e279dddc45_18 e
example : tests check_48e279dddc45_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第二十九条（节选）　流域内实行水资源刚性约束制度，
制度运行与推行核对
-/
def check_48e279dddc45_29 : Rule :=
  ⟨"流域内", .stated, "", .operate, none, "水资源刚性约束制度"⟩
theorem rule_48e279dddc45_29 (e : Evidence) :
    review check_48e279dddc45_29 e = .matched ↔ confirmed check_48e279dddc45_29 e :=
  matched_iff check_48e279dddc45_29 e
example : tests check_48e279dddc45_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第八条（节选）　本市实行城市市容和环境卫生责任区制度。
制度运行与推行核对
-/
def check_08783636acd4_8 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "城市市容和环境卫生责任区制度"⟩
theorem rule_08783636acd4_8 (e : Evidence) :
    review check_08783636acd4_8 e = .matched ↔ confirmed check_08783636acd4_8 e :=
  matched_iff check_08783636acd4_8 e
example : tests check_08783636acd4_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
