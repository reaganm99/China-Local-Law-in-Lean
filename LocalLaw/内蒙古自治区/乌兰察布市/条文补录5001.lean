import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第二条（节选）　本市行政区域内货物运输车辆超限超载治理适用本条例。
地域与主事项核对
-/
def check_bdf1d6c99213_2 : Rule := ⟨"本市行政区域内", "货物运输车辆超限超载治理", none⟩
theorem rule_bdf1d6c99213_2 (e : Evidence) :
    matched (review check_bdf1d6c99213_2 e) ↔ (e check_bdf1d6c99213_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bdf1d6c99213_2).excluded = .no ∧
      ((e check_bdf1d6c99213_2).primary "货物运输车辆超限超载治理" = .yes ∨ extensionFact check_bdf1d6c99213_2 (e check_bdf1d6c99213_2) = .yes) :=
  review_iff check_bdf1d6c99213_2 e
example : tests check_bdf1d6c99213_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第二条（节选）　本市行政区域内物业的使用、维护、服务及其相关监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_2220f4bfd8f0_2 : Rule := ⟨"本市行政区域内", "物业的使用、维护、服务", (some "及其相关监督管理活动")⟩
theorem rule_2220f4bfd8f0_2 (e : Evidence) :
    matched (review check_2220f4bfd8f0_2 e) ↔ (e check_2220f4bfd8f0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2220f4bfd8f0_2).excluded = .no ∧
      ((e check_2220f4bfd8f0_2).primary "物业的使用、维护、服务" = .yes ∨ extensionFact check_2220f4bfd8f0_2 (e check_2220f4bfd8f0_2) = .yes) :=
  review_iff check_2220f4bfd8f0_2 e
example : tests check_2220f4bfd8f0_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
