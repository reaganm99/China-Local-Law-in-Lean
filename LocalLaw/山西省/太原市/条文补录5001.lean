import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第二条（节选）　本市行政区域内中小学校、幼儿园的规划建设适用本条例。
地域与主事项核对
-/
def check_664e89766914_2 : Rule := ⟨"本市行政区域内", "中小学校、幼儿园的规划建设", none⟩
theorem rule_664e89766914_2 (e : Evidence) :
    matched (review check_664e89766914_2 e) ↔ (e check_664e89766914_2).withinArea "本市行政区域内" = .yes ∧
      (e check_664e89766914_2).excluded = .no ∧
      ((e check_664e89766914_2).primary "中小学校、幼儿园的规划建设" = .yes ∨ extensionFact check_664e89766914_2 (e check_664e89766914_2) = .yes) :=
  review_iff check_664e89766914_2 e
example : tests check_664e89766914_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第三条（节选）　本市行政区域内所有中小学教育和中等职业技术教育环境保护均适用本办法。
地域与主事项核对
-/
def check_4a7065597de8_3 : Rule := ⟨"本市行政区域内", "所有中小学教育和中等职业技术教育环境保护", none⟩
theorem rule_4a7065597de8_3 (e : Evidence) :
    matched (review check_4a7065597de8_3 e) ↔ (e check_4a7065597de8_3).withinArea "本市行政区域内" = .yes ∧
      (e check_4a7065597de8_3).excluded = .no ∧
      ((e check_4a7065597de8_3).primary "所有中小学教育和中等职业技术教育环境保护" = .yes ∨ extensionFact check_4a7065597de8_3 (e check_4a7065597de8_3) = .yes) :=
  review_iff check_4a7065597de8_3 e
example : tests check_4a7065597de8_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第二条（节选）　本市行政区域内的公园以及公园周边景观和规划确定的公园用地的规划、建设、管理与服务适用本条例。
地域与主事项核对
-/
def check_22daefde6d10_2 : Rule := ⟨"本市行政区域内", "的公园以及公园周边景观和规划确定的公园用地的规划、建设、管理与服务", none⟩
theorem rule_22daefde6d10_2 (e : Evidence) :
    matched (review check_22daefde6d10_2 e) ↔ (e check_22daefde6d10_2).withinArea "本市行政区域内" = .yes ∧
      (e check_22daefde6d10_2).excluded = .no ∧
      ((e check_22daefde6d10_2).primary "的公园以及公园周边景观和规划确定的公园用地的规划、建设、管理与服务" = .yes ∨ extensionFact check_22daefde6d10_2 (e check_22daefde6d10_2) = .yes) :=
  review_iff check_22daefde6d10_2 e
example : tests check_22daefde6d10_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第二条（节选）　本市行政区域内城乡建设档案的报送接收、保护利用和监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_3241ce50f9c9_2 : Rule := ⟨"本市行政区域内", "城乡建设档案的报送接收、保护利用", (some "和监督管理活动")⟩
theorem rule_3241ce50f9c9_2 (e : Evidence) :
    matched (review check_3241ce50f9c9_2 e) ↔ (e check_3241ce50f9c9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3241ce50f9c9_2).excluded = .no ∧
      ((e check_3241ce50f9c9_2).primary "城乡建设档案的报送接收、保护利用" = .yes ∨ extensionFact check_3241ce50f9c9_2 (e check_3241ce50f9c9_2) = .yes) :=
  review_iff check_3241ce50f9c9_2 e
example : tests check_3241ce50f9c9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第二条（节选）　本市行政区域内的文物保护和管理工作适用本办法。
地域和管理活动扩展核对
-/
def check_b305528cc6c1_2 : Rule := ⟨"本市行政区域内", "的文物保护", (some "和管理工作")⟩
theorem rule_b305528cc6c1_2 (e : Evidence) :
    matched (review check_b305528cc6c1_2 e) ↔ (e check_b305528cc6c1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b305528cc6c1_2).excluded = .no ∧
      ((e check_b305528cc6c1_2).primary "的文物保护" = .yes ∨ extensionFact check_b305528cc6c1_2 (e check_b305528cc6c1_2) = .yes) :=
  review_iff check_b305528cc6c1_2 e
example : tests check_b305528cc6c1_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第二条（节选）　本市行政区域内机动车和非道路移动机械排气污染防治适用本办法。
地域与主事项核对
-/
def check_6ba9e0822b7a_2 : Rule := ⟨"本市行政区域内", "机动车和非道路移动机械排气污染防治", none⟩
theorem rule_6ba9e0822b7a_2 (e : Evidence) :
    matched (review check_6ba9e0822b7a_2 e) ↔ (e check_6ba9e0822b7a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6ba9e0822b7a_2).excluded = .no ∧
      ((e check_6ba9e0822b7a_2).primary "机动车和非道路移动机械排气污染防治" = .yes ∨ extensionFact check_6ba9e0822b7a_2 (e check_6ba9e0822b7a_2) = .yes) :=
  review_iff check_6ba9e0822b7a_2 e
example : tests check_6ba9e0822b7a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第三条（节选）　本市行政区域内生活垃圾的减量与分类投放、收集、运输、利用、处置以及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_785c70d9d9af_3 : Rule := ⟨"本市行政区域内", "生活垃圾的减量与分类投放、收集、运输、利用、处置", (some "以及相关管理活动")⟩
theorem rule_785c70d9d9af_3 (e : Evidence) :
    matched (review check_785c70d9d9af_3 e) ↔ (e check_785c70d9d9af_3).withinArea "本市行政区域内" = .yes ∧
      (e check_785c70d9d9af_3).excluded = .no ∧
      ((e check_785c70d9d9af_3).primary "生活垃圾的减量与分类投放、收集、运输、利用、处置" = .yes ∨ extensionFact check_785c70d9d9af_3 (e check_785c70d9d9af_3) = .yes) :=
  review_iff check_785c70d9d9af_3 e
example : tests check_785c70d9d9af_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
