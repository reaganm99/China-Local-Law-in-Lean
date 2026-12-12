import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第二条（节选）　本市行政区域内信阳毛尖茶的保护和管理及相关活动，适用本条例。
地域与主事项核对
-/
def check_c7aa218003b2_2 : Rule := ⟨"本市行政区域内", "信阳毛尖茶的保护和管理及相关活动", none⟩
theorem rule_c7aa218003b2_2 (e : Evidence) :
    matched (review check_c7aa218003b2_2 e) ↔ (e check_c7aa218003b2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c7aa218003b2_2).excluded = .no ∧
      ((e check_c7aa218003b2_2).primary "信阳毛尖茶的保护和管理及相关活动" = .yes ∨ extensionFact check_c7aa218003b2_2 (e check_c7aa218003b2_2) = .yes) :=
  review_iff check_c7aa218003b2_2 e
example : tests check_c7aa218003b2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第二条（节选）　本市行政区域内实行城市化管理区域排水和排水设施的规划建设、运行维护及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_667813961dc9_2 : Rule := ⟨"本市行政区域内", "实行城市化管理区域排水和排水设施的规划建设、运行维护", (some "及其监督管理活动")⟩
theorem rule_667813961dc9_2 (e : Evidence) :
    matched (review check_667813961dc9_2 e) ↔ (e check_667813961dc9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_667813961dc9_2).excluded = .no ∧
      ((e check_667813961dc9_2).primary "实行城市化管理区域排水和排水设施的规划建设、运行维护" = .yes ∨ extensionFact check_667813961dc9_2 (e check_667813961dc9_2) = .yes) :=
  review_iff check_667813961dc9_2 e
example : tests check_667813961dc9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第二条（节选）　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_ea33ca1693db_2 : Rule := ⟨"本市行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_ea33ca1693db_2 (e : Evidence) :
    matched (review check_ea33ca1693db_2 e) ↔ (e check_ea33ca1693db_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ea33ca1693db_2).excluded = .no ∧
      ((e check_ea33ca1693db_2).primary "的大气污染防治" = .yes ∨ extensionFact check_ea33ca1693db_2 (e check_ea33ca1693db_2) = .yes) :=
  review_iff check_ea33ca1693db_2 e
example : tests check_ea33ca1693db_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第二条（节选）　本市行政区域内的政务服务工作，适用本条例。
地域与主事项核对
-/
def check_1b4553b9c3f5_2 : Rule := ⟨"本市行政区域内", "的政务服务工作", none⟩
theorem rule_1b4553b9c3f5_2 (e : Evidence) :
    matched (review check_1b4553b9c3f5_2 e) ↔ (e check_1b4553b9c3f5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1b4553b9c3f5_2).excluded = .no ∧
      ((e check_1b4553b9c3f5_2).primary "的政务服务工作" = .yes ∨ extensionFact check_1b4553b9c3f5_2 (e check_1b4553b9c3f5_2) = .yes) :=
  review_iff check_1b4553b9c3f5_2 e
example : tests check_1b4553b9c3f5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第二条（节选）　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域与主事项核对
-/
def check_75bcef496782_2 : Rule := ⟨"本市行政区域内", "的文明行为促进及其相关工作", none⟩
theorem rule_75bcef496782_2 (e : Evidence) :
    matched (review check_75bcef496782_2 e) ↔ (e check_75bcef496782_2).withinArea "本市行政区域内" = .yes ∧
      (e check_75bcef496782_2).excluded = .no ∧
      ((e check_75bcef496782_2).primary "的文明行为促进及其相关工作" = .yes ∨ extensionFact check_75bcef496782_2 (e check_75bcef496782_2) = .yes) :=
  review_iff check_75bcef496782_2 e
example : tests check_75bcef496782_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第二条（节选）　本市行政区域内民宿的发展、经营和监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_ab519164291f_2 : Rule := ⟨"本市行政区域内", "民宿的发展、经营和监督管理等活动", none⟩
theorem rule_ab519164291f_2 (e : Evidence) :
    matched (review check_ab519164291f_2 e) ↔ (e check_ab519164291f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ab519164291f_2).excluded = .no ∧
      ((e check_ab519164291f_2).primary "民宿的发展、经营和监督管理等活动" = .yes ∨ extensionFact check_ab519164291f_2 (e check_ab519164291f_2) = .yes) :=
  review_iff check_ab519164291f_2 e
example : tests check_ab519164291f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
