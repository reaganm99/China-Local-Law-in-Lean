import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第三条（节选）　本市行政区域内人防工程的建设和管理适用本条例。
地域和管理活动扩展核对
-/
def check_be37a6e5850b_3 : Rule := ⟨"本市行政区域内", "人防工程的建设", (some "和管理")⟩
theorem rule_be37a6e5850b_3 (e : Evidence) :
    matched (review check_be37a6e5850b_3 e) ↔ (e check_be37a6e5850b_3).withinArea "本市行政区域内" = .yes ∧
      (e check_be37a6e5850b_3).excluded = .no ∧
      ((e check_be37a6e5850b_3).primary "人防工程的建设" = .yes ∨ extensionFact check_be37a6e5850b_3 (e check_be37a6e5850b_3) = .yes) :=
  review_iff check_be37a6e5850b_3 e
example : tests check_be37a6e5850b_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第二条（节选）　本市行政区域内的企业民主管理活动适用本条例。
地域与主事项核对
-/
def check_450c1c9ee4cc_2 : Rule := ⟨"本市行政区域内", "的企业民主管理活动", none⟩
theorem rule_450c1c9ee4cc_2 (e : Evidence) :
    matched (review check_450c1c9ee4cc_2 e) ↔ (e check_450c1c9ee4cc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_450c1c9ee4cc_2).excluded = .no ∧
      ((e check_450c1c9ee4cc_2).primary "的企业民主管理活动" = .yes ∨ extensionFact check_450c1c9ee4cc_2 (e check_450c1c9ee4cc_2) = .yes) :=
  review_iff check_450c1c9ee4cc_2 e
example : tests check_450c1c9ee4cc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第三条（节选）　本市行政区域内国土绿化的规划、建设、管理等活动适用本条例。
地域与主事项核对
-/
def check_4eb250060ce2_3 : Rule := ⟨"本市行政区域内", "国土绿化的规划、建设、管理等活动", none⟩
theorem rule_4eb250060ce2_3 (e : Evidence) :
    matched (review check_4eb250060ce2_3 e) ↔ (e check_4eb250060ce2_3).withinArea "本市行政区域内" = .yes ∧
      (e check_4eb250060ce2_3).excluded = .no ∧
      ((e check_4eb250060ce2_3).primary "国土绿化的规划、建设、管理等活动" = .yes ∨ extensionFact check_4eb250060ce2_3 (e check_4eb250060ce2_3) = .yes) :=
  review_iff check_4eb250060ce2_3 e
example : tests check_4eb250060ce2_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第二条（节选）　本市行政区域内陶瓷琉璃的文化保护传承、产业创新发展等相关活动适用本条例。
地域与主事项核对
-/
def check_d51f1da6bd51_2 : Rule := ⟨"本市行政区域内", "陶瓷琉璃的文化保护传承、产业创新发展等相关活动", none⟩
theorem rule_d51f1da6bd51_2 (e : Evidence) :
    matched (review check_d51f1da6bd51_2 e) ↔ (e check_d51f1da6bd51_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d51f1da6bd51_2).excluded = .no ∧
      ((e check_d51f1da6bd51_2).primary "陶瓷琉璃的文化保护传承、产业创新发展等相关活动" = .yes ∨ extensionFact check_d51f1da6bd51_2 (e check_d51f1da6bd51_2) = .yes) :=
  review_iff check_d51f1da6bd51_2 e
example : tests check_d51f1da6bd51_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第二条（节选）　本市行政区域内黄河水资源节约集约利用及其相关活动适用本办法。
地域与主事项核对
-/
def check_1dbdd09f77f2_2 : Rule := ⟨"本市行政区域内", "黄河水资源节约集约利用及其相关活动", none⟩
theorem rule_1dbdd09f77f2_2 (e : Evidence) :
    matched (review check_1dbdd09f77f2_2 e) ↔ (e check_1dbdd09f77f2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1dbdd09f77f2_2).excluded = .no ∧
      ((e check_1dbdd09f77f2_2).primary "黄河水资源节约集约利用及其相关活动" = .yes ∨ extensionFact check_1dbdd09f77f2_2 (e check_1dbdd09f77f2_2) = .yes) :=
  review_iff check_1dbdd09f77f2_2 e
example : tests check_1dbdd09f77f2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
