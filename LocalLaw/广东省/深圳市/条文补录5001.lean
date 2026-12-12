import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第二条（节选）　本市行政区域内的义工、义工服务组织及其活动适用本条例。
地域与主事项核对
-/
def check_859ead5dff3e_2 : Rule := ⟨"本市行政区域内", "的义工、义工服务组织及其活动", none⟩
theorem rule_859ead5dff3e_2 (e : Evidence) :
    matched (review check_859ead5dff3e_2 e) ↔ (e check_859ead5dff3e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_859ead5dff3e_2).excluded = .no ∧
      ((e check_859ead5dff3e_2).primary "的义工、义工服务组织及其活动" = .yes ∨ extensionFact check_859ead5dff3e_2 (e check_859ead5dff3e_2) = .yes) :=
  review_iff check_859ead5dff3e_2 e
example : tests check_859ead5dff3e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第二条（节选）　本市行政区域内的停车场（库）（以下简称停车场）的规划建设和机动车停放管理适用本条例。
地域与主事项核对
-/
def check_e77d893e5646_2 : Rule := ⟨"本市行政区域内", "的停车场（库）（以下简称停车场）的规划建设和机动车停放管理", none⟩
theorem rule_e77d893e5646_2 (e : Evidence) :
    matched (review check_e77d893e5646_2 e) ↔ (e check_e77d893e5646_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e77d893e5646_2).excluded = .no ∧
      ((e check_e77d893e5646_2).primary "的停车场（库）（以下简称停车场）的规划建设和机动车停放管理" = .yes ∨ extensionFact check_e77d893e5646_2 (e check_e77d893e5646_2) = .yes) :=
  review_iff check_e77d893e5646_2 e
example : tests check_e77d893e5646_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
