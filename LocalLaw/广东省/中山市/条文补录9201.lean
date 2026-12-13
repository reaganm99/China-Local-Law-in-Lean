import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第三十八条（节选）　（三）公共排水设施，是指服务于公众，承担转输上游排水的排水设施。
分项释义同一对象核对
-/
def check_90f6773ccffc_38 : Rule :=
  ⟨"公共排水设施", "服务于公众，承担转输上游排水", "排水设施", none⟩
theorem rule_90f6773ccffc_38 (e : Evidence) :
    positive (review check_90f6773ccffc_38 e) ↔ confirmed check_90f6773ccffc_38 e :=
  positive_iff check_90f6773ccffc_38 e
example : tests check_90f6773ccffc_38 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第二十四条（节选）　本条例所称新建区域，是指城市新区、各类新建园区、成片开发区等建设项目较为集中的区域。
术语与末尾属类同一对象核对
-/
def check_946b43d36635_24 : Rule :=
  ⟨"新建区域", "城市新区、各类新建园区、成片开发区等建设项目较为集中", "区域", none⟩
theorem rule_946b43d36635_24 (e : Evidence) :
    positive (review check_946b43d36635_24 e) ↔ confirmed check_946b43d36635_24 e :=
  positive_iff check_946b43d36635_24 e
example : tests check_946b43d36635_24 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
