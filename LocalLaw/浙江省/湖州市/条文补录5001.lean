import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第二条（节选）　本市行政区域内法治乡村建设以及相关活动适用本条例。
地域与主事项核对
-/
def check_595fdbf562f6_2 : Rule := ⟨"本市行政区域内", "法治乡村建设以及相关活动", none⟩
theorem rule_595fdbf562f6_2 (e : Evidence) :
    matched (review check_595fdbf562f6_2 e) ↔ (e check_595fdbf562f6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_595fdbf562f6_2).excluded = .no ∧
      ((e check_595fdbf562f6_2).primary "法治乡村建设以及相关活动" = .yes ∨ extensionFact check_595fdbf562f6_2 (e check_595fdbf562f6_2) = .yes) :=
  review_iff check_595fdbf562f6_2 e
example : tests check_595fdbf562f6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第二条（节选）　本市行政区域内的物业管理、使用及其监督活动适用本条例。
地域与主事项核对
-/
def check_4b20664d0edc_2 : Rule := ⟨"本市行政区域内", "的物业管理、使用及其监督活动", none⟩
theorem rule_4b20664d0edc_2 (e : Evidence) :
    matched (review check_4b20664d0edc_2 e) ↔ (e check_4b20664d0edc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4b20664d0edc_2).excluded = .no ∧
      ((e check_4b20664d0edc_2).primary "的物业管理、使用及其监督活动" = .yes ∨ extensionFact check_4b20664d0edc_2 (e check_4b20664d0edc_2) = .yes) :=
  review_iff check_4b20664d0edc_2 e
example : tests check_4b20664d0edc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第二条（节选）　本市行政区域内促进绿色金融改革创新的相关工作和活动,适用本条例。
地域与主事项核对
-/
def check_27125dec9468_2 : Rule := ⟨"本市行政区域内", "促进绿色金融改革创新的相关工作和活动,", none⟩
theorem rule_27125dec9468_2 (e : Evidence) :
    matched (review check_27125dec9468_2 e) ↔ (e check_27125dec9468_2).withinArea "本市行政区域内" = .yes ∧
      (e check_27125dec9468_2).excluded = .no ∧
      ((e check_27125dec9468_2).primary "促进绿色金融改革创新的相关工作和活动," = .yes ∨ extensionFact check_27125dec9468_2 (e check_27125dec9468_2) = .yes) :=
  review_iff check_27125dec9468_2 e
example : tests check_27125dec9468_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
