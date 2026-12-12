import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第二条（节选）　本条例适用于本市行政区域内古树名木和古树后备资源的保护管理。
地域与主事项核对
-/
def check_982f50e8f9d3_2 : Rule := ⟨"本市行政区域内", "古树名木和古树后备资源的保护管理", none⟩
theorem rule_982f50e8f9d3_2 (e : Evidence) :
    matched (review check_982f50e8f9d3_2 e) ↔ (e check_982f50e8f9d3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_982f50e8f9d3_2).excluded = .no ∧
      ((e check_982f50e8f9d3_2).primary "古树名木和古树后备资源的保护管理" = .yes ∨ extensionFact check_982f50e8f9d3_2 (e check_982f50e8f9d3_2) = .yes) :=
  review_iff check_982f50e8f9d3_2 e
example : tests check_982f50e8f9d3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第三条（节选）　本市行政区域内的工会劳动法律监督适用本条例。
地域与主事项核对
-/
def check_d12ec12d1618_3 : Rule := ⟨"本市行政区域内", "的工会劳动法律监督", none⟩
theorem rule_d12ec12d1618_3 (e : Evidence) :
    matched (review check_d12ec12d1618_3 e) ↔ (e check_d12ec12d1618_3).withinArea "本市行政区域内" = .yes ∧
      (e check_d12ec12d1618_3).excluded = .no ∧
      ((e check_d12ec12d1618_3).primary "的工会劳动法律监督" = .yes ∨ extensionFact check_d12ec12d1618_3 (e check_d12ec12d1618_3) = .yes) :=
  review_iff check_d12ec12d1618_3 e
example : tests check_d12ec12d1618_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第二条（节选）　本市行政区域内志愿者、志愿服务组织、志愿服务活动以及对志愿服务活动的支持与保障适用本条例。
地域与主事项核对
-/
def check_badc40058ed6_2 : Rule := ⟨"本市行政区域内", "志愿者、志愿服务组织、志愿服务活动以及对志愿服务活动的支持与保障", none⟩
theorem rule_badc40058ed6_2 (e : Evidence) :
    matched (review check_badc40058ed6_2 e) ↔ (e check_badc40058ed6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_badc40058ed6_2).excluded = .no ∧
      ((e check_badc40058ed6_2).primary "志愿者、志愿服务组织、志愿服务活动以及对志愿服务活动的支持与保障" = .yes ∨ extensionFact check_badc40058ed6_2 (e check_badc40058ed6_2) = .yes) :=
  review_iff check_badc40058ed6_2 e
example : tests check_badc40058ed6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二条（节选）　本条例适用于本市行政区域内饮用水水源的保护及其监督管理工作。
地域和管理活动扩展核对
-/
def check_a377b3df02c0_2 : Rule := ⟨"本市行政区域内", "饮用水水源的保护", (some "及其监督管理工作")⟩
theorem rule_a377b3df02c0_2 (e : Evidence) :
    matched (review check_a377b3df02c0_2 e) ↔ (e check_a377b3df02c0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a377b3df02c0_2).excluded = .no ∧
      ((e check_a377b3df02c0_2).primary "饮用水水源的保护" = .yes ∨ extensionFact check_a377b3df02c0_2 (e check_a377b3df02c0_2) = .yes) :=
  review_iff check_a377b3df02c0_2 e
example : tests check_a377b3df02c0_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
