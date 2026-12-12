import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第十六条（节选）　建筑物、构筑物、公共设施、路面、线杆、树木等以及公共区域的所有权人、使用人或者管理人，发现张贴、悬挂、涂写、刻画或者商业流动宣传、经营、表演的，应当立即制止或者清理。
履行时间限定核对
-/
def check_2db1b8a357d7_16 : Rule :=
  ⟨"建筑物、构筑物、公共设施、路面、线杆、树木等以及公共区域的所有权人、使用人或者管理人，发现张贴、悬挂、涂写、刻画或者商业流动宣传、经营、表演的，应当", "制止或者清理", .immediate, none⟩
theorem rule_2db1b8a357d7_16 (e : Evidence) :
    review check_2db1b8a357d7_16 e = .met ↔ fulfilled check_2db1b8a357d7_16 e :=
  met_iff check_2db1b8a357d7_16 e
example : tests check_2db1b8a357d7_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第十九条（节选）　城镇临街树木、绿篱、花坛（池）、草坪等，应当及时管护，
履行时间限定核对
-/
def check_2db1b8a357d7_19 : Rule :=
  ⟨"城镇临街树木、绿篱、花坛（池）、草坪等，应当", "管护", .timely, none⟩
theorem rule_2db1b8a357d7_19 (e : Evidence) :
    review check_2db1b8a357d7_19 e = .met ↔ fulfilled check_2db1b8a357d7_19 e :=
  met_iff check_2db1b8a357d7_19 e
example : tests check_2db1b8a357d7_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第二十七条（节选）　路面出现凹陷、碎裂、隆起、溢水以及水毁塌方等情况，养护单位应当及时修复。
履行时间限定核对
-/
def check_2db1b8a357d7_27 : Rule :=
  ⟨"路面出现凹陷、碎裂、隆起、溢水以及水毁塌方等情况，养护单位应当", "修复", .timely, none⟩
theorem rule_2db1b8a357d7_27 (e : Evidence) :
    review check_2db1b8a357d7_27 e = .met ↔ fulfilled check_2db1b8a357d7_27 e :=
  met_iff check_2db1b8a357d7_27 e
example : tests check_2db1b8a357d7_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
