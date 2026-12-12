import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第二条（节选）　本市行政区域内历史文化名城的保护，适用本条例。
地域与主事项核对
-/
def check_cdd50cb917f6_2 : Rule := ⟨"本市行政区域内", "历史文化名城的保护", none⟩
theorem rule_cdd50cb917f6_2 (e : Evidence) :
    matched (review check_cdd50cb917f6_2 e) ↔ (e check_cdd50cb917f6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cdd50cb917f6_2).excluded = .no ∧
      ((e check_cdd50cb917f6_2).primary "历史文化名城的保护" = .yes ∨ extensionFact check_cdd50cb917f6_2 (e check_cdd50cb917f6_2) = .yes) :=
  review_iff check_cdd50cb917f6_2 e
example : tests check_cdd50cb917f6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第二条（节选）　本市行政区域内优化营商环境活动适用本条例。
地域与主事项核对
-/
def check_1374f146715e_2 : Rule := ⟨"本市行政区域内", "优化营商环境活动", none⟩
theorem rule_1374f146715e_2 (e : Evidence) :
    matched (review check_1374f146715e_2 e) ↔ (e check_1374f146715e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1374f146715e_2).excluded = .no ∧
      ((e check_1374f146715e_2).primary "优化营商环境活动" = .yes ∨ extensionFact check_1374f146715e_2 (e check_1374f146715e_2) = .yes) :=
  review_iff check_1374f146715e_2 e
example : tests check_1374f146715e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第二条（节选）　本市行政区域内的妇女权益保障适用本条例。
地域与主事项核对
-/
def check_6c9e04c59817_2 : Rule := ⟨"本市行政区域内", "的妇女权益保障", none⟩
theorem rule_6c9e04c59817_2 (e : Evidence) :
    matched (review check_6c9e04c59817_2 e) ↔ (e check_6c9e04c59817_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6c9e04c59817_2).excluded = .no ∧
      ((e check_6c9e04c59817_2).primary "的妇女权益保障" = .yes ∨ extensionFact check_6c9e04c59817_2 (e check_6c9e04c59817_2) = .yes) :=
  review_iff check_6c9e04c59817_2 e
example : tests check_6c9e04c59817_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第二条（节选）　本市行政区域内的残疾人保障和服务工作，适用本条例。
地域与主事项核对
-/
def check_b8507bae058c_2 : Rule := ⟨"本市行政区域内", "的残疾人保障和服务工作", none⟩
theorem rule_b8507bae058c_2 (e : Evidence) :
    matched (review check_b8507bae058c_2 e) ↔ (e check_b8507bae058c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b8507bae058c_2).excluded = .no ∧
      ((e check_b8507bae058c_2).primary "的残疾人保障和服务工作" = .yes ∨ extensionFact check_b8507bae058c_2 (e check_b8507bae058c_2) = .yes) :=
  review_iff check_b8507bae058c_2 e
example : tests check_b8507bae058c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第二条（节选）　本市行政区域内生活垃圾的管理适用本条例。
地域与主事项核对
-/
def check_06c0477e609c_2 : Rule := ⟨"本市行政区域内", "生活垃圾的管理", none⟩
theorem rule_06c0477e609c_2 (e : Evidence) :
    matched (review check_06c0477e609c_2 e) ↔ (e check_06c0477e609c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_06c0477e609c_2).excluded = .no ∧
      ((e check_06c0477e609c_2).primary "生活垃圾的管理" = .yes ∨ extensionFact check_06c0477e609c_2 (e check_06c0477e609c_2) = .yes) :=
  review_iff check_06c0477e609c_2 e
example : tests check_06c0477e609c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
