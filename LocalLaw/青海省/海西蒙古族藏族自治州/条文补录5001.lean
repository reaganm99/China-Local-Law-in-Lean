import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二条（节选）　自治州行政区域内促进生态旅游高质量发展的资源保护与合理利用、规划建设与发展布局、合作交流与融合发展、安全管理与服务保障等活动，适用本条例。
地域与主事项核对
-/
def check_4c63a627c2ee_2 : Rule := ⟨"自治州行政区域内", "促进生态旅游高质量发展的资源保护与合理利用、规划建设与发展布局、合作交流与融合发展、安全管理与服务保障等活动", none⟩
theorem rule_4c63a627c2ee_2 (e : Evidence) :
    matched (review check_4c63a627c2ee_2 e) ↔ (e check_4c63a627c2ee_2).withinArea "自治州行政区域内" = .yes ∧
      (e check_4c63a627c2ee_2).excluded = .no ∧
      ((e check_4c63a627c2ee_2).primary "促进生态旅游高质量发展的资源保护与合理利用、规划建设与发展布局、合作交流与融合发展、安全管理与服务保障等活动" = .yes ∨ extensionFact check_4c63a627c2ee_2 (e check_4c63a627c2ee_2) = .yes) :=
  review_iff check_4c63a627c2ee_2 e
example : tests check_4c63a627c2ee_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第二条（节选）　自治州行政区域内的移风易俗促进工作及其相关活动，适用本条例。
地域与主事项核对
-/
def check_23e49bfa13ee_2 : Rule := ⟨"自治州行政区域内", "的移风易俗促进工作及其相关活动", none⟩
theorem rule_23e49bfa13ee_2 (e : Evidence) :
    matched (review check_23e49bfa13ee_2 e) ↔ (e check_23e49bfa13ee_2).withinArea "自治州行政区域内" = .yes ∧
      (e check_23e49bfa13ee_2).excluded = .no ∧
      ((e check_23e49bfa13ee_2).primary "的移风易俗促进工作及其相关活动" = .yes ∨ extensionFact check_23e49bfa13ee_2 (e check_23e49bfa13ee_2) = .yes) :=
  review_iff check_23e49bfa13ee_2 e
example : tests check_23e49bfa13ee_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
