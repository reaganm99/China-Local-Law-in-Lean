import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第二条（节选）　本规定适用于本市市区内设置在城市道路上的电力、通信、有线电视、交通信号、路灯、燃气、热力、供水、排水等各种地下管线设施的检查井、阀门井等的井盖、井箅及其附属设施（以下简称井盖设施）的管理。
地域边界与适用事项比对
-/
def check_50cc0b53432a_2 : Rule :=
  ⟨.area, "本市市区内", "设置在城市道路上的电力、通信、有线电视、交通信号、路灯、燃气、热力、供水、排水等各种地下管线设施的检查井、阀门井等的井盖、井箅及其附属设施（以下简称井盖设施）的管理"⟩
theorem rule_50cc0b53432a_2 (e : Evidence) :
    route check_50cc0b53432a_2 e = .matches ↔ e.sameVersion = true ∧ gate check_50cc0b53432a_2 e = .yes ∧
      e.matter check_50cc0b53432a_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_50cc0b53432a_2 e
example : tests check_50cc0b53432a_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第二条（节选）　本市行政区域内养犬行为、犬只经营服务及其管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_d8558067ceb3_2 : Rule :=
  ⟨.area, "本市行政区域内", "养犬行为、犬只经营服务及其管理活动"⟩
theorem rule_d8558067ceb3_2 (e : Evidence) :
    route check_d8558067ceb3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d8558067ceb3_2 e = .yes ∧
      e.matter check_d8558067ceb3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d8558067ceb3_2 e
example : tests check_d8558067ceb3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
