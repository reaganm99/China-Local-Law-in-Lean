import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第二条（节选）　本市行政区域内经国家或者省人民政府批准设立的开发区、工业园区（以下统称工业园区）环境保护管理适用本条例。
地域与主事项核对
-/
def check_6c695ef1562d_2 : Rule := ⟨"本市行政区域内", "经国家或者省人民政府批准设立的开发区、工业园区（以下统称工业园区）环境保护管理", none⟩
theorem rule_6c695ef1562d_2 (e : Evidence) :
    matched (review check_6c695ef1562d_2 e) ↔ (e check_6c695ef1562d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6c695ef1562d_2).excluded = .no ∧
      ((e check_6c695ef1562d_2).primary "经国家或者省人民政府批准设立的开发区、工业园区（以下统称工业园区）环境保护管理" = .yes ∨ extensionFact check_6c695ef1562d_2 (e check_6c695ef1562d_2) = .yes) :=
  review_iff check_6c695ef1562d_2 e
example : tests check_6c695ef1562d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第二条（节选）　本市行政区域内的拥军优属工作适用本条例。
地域与主事项核对
-/
def check_608bec242744_2 : Rule := ⟨"本市行政区域内", "的拥军优属工作", none⟩
theorem rule_608bec242744_2 (e : Evidence) :
    matched (review check_608bec242744_2 e) ↔ (e check_608bec242744_2).withinArea "本市行政区域内" = .yes ∧
      (e check_608bec242744_2).excluded = .no ∧
      ((e check_608bec242744_2).primary "的拥军优属工作" = .yes ∨ extensionFact check_608bec242744_2 (e check_608bec242744_2) = .yes) :=
  review_iff check_608bec242744_2 e
example : tests check_608bec242744_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第二条（节选）　本市行政区域内促进数字经济发展的相关活动适用本条例。
地域与主事项核对
-/
def check_807617607413_2 : Rule := ⟨"本市行政区域内", "促进数字经济发展的相关活动", none⟩
theorem rule_807617607413_2 (e : Evidence) :
    matched (review check_807617607413_2 e) ↔ (e check_807617607413_2).withinArea "本市行政区域内" = .yes ∧
      (e check_807617607413_2).excluded = .no ∧
      ((e check_807617607413_2).primary "促进数字经济发展的相关活动" = .yes ∨ extensionFact check_807617607413_2 (e check_807617607413_2) = .yes) :=
  review_iff check_807617607413_2 e
example : tests check_807617607413_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第二条（节选）　本市行政区域内中等及其以下职业学校教育和各种形式的职业培训及相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_d4e08f31507b_2 : Rule := ⟨"本市行政区域内", "中等及其以下职业学校教育和各种形式的职业培训", (some "及相关管理活动")⟩
theorem rule_d4e08f31507b_2 (e : Evidence) :
    matched (review check_d4e08f31507b_2 e) ↔ (e check_d4e08f31507b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d4e08f31507b_2).excluded = .no ∧
      ((e check_d4e08f31507b_2).primary "中等及其以下职业学校教育和各种形式的职业培训" = .yes ∨ extensionFact check_d4e08f31507b_2 (e check_d4e08f31507b_2) = .yes) :=
  review_iff check_d4e08f31507b_2 e
example : tests check_d4e08f31507b_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
