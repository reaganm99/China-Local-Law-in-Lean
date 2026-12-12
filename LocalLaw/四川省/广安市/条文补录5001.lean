import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区和其他实行城市化管理区域的市容环境卫生工作。
地域与主事项核对
-/
def check_74345f4028a3_2 : Rule := ⟨"本市行政区域内", "城市建成区和其他实行城市化管理区域的市容环境卫生工作", none⟩
theorem rule_74345f4028a3_2 (e : Evidence) :
    matched (review check_74345f4028a3_2 e) ↔ (e check_74345f4028a3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_74345f4028a3_2).excluded = .no ∧
      ((e check_74345f4028a3_2).primary "城市建成区和其他实行城市化管理区域的市容环境卫生工作" = .yes ∨ extensionFact check_74345f4028a3_2 (e check_74345f4028a3_2) = .yes) :=
  review_iff check_74345f4028a3_2 e
example : tests check_74345f4028a3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第二条（节选）　本市行政区域内西溪河岸线保护、利用和管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_35c5acb87b53_2 : Rule := ⟨"本市行政区域内", "西溪河岸线保护、利用", (some "和管理活动")⟩
theorem rule_35c5acb87b53_2 (e : Evidence) :
    matched (review check_35c5acb87b53_2 e) ↔ (e check_35c5acb87b53_2).withinArea "本市行政区域内" = .yes ∧
      (e check_35c5acb87b53_2).excluded = .no ∧
      ((e check_35c5acb87b53_2).primary "西溪河岸线保护、利用" = .yes ∨ extensionFact check_35c5acb87b53_2 (e check_35c5acb87b53_2) = .yes) :=
  review_iff check_35c5acb87b53_2 e
example : tests check_35c5acb87b53_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
