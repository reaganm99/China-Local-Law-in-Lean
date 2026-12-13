import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第三条（节选）　本条例所称传统村落是指村落形成较早，拥有较丰富的物质文化遗产和非物质文化遗产等传统资源，具有地方特色，能较完整体现传统风貌，经国家、自治区或者市人民政府认定的村落。
术语与末尾属类同一对象核对
-/
def check_654e8fc2e62e_3 : Rule :=
  ⟨"传统村落", "村落形成较早，拥有较丰富的物质文化遗产和非物质文化遗产等传统资源，具有地方特色，能较完整体现传统风貌，经国家、自治区或者市人民政府认定", "村落", none⟩
theorem rule_654e8fc2e62e_3 (e : Evidence) :
    positive (review check_654e8fc2e62e_3 e) ↔ confirmed check_654e8fc2e62e_3 e :=
  positive_iff check_654e8fc2e62e_3 e
example : tests check_654e8fc2e62e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第六十五条（节选）　本条例所称第三卫生间是指为方便异性人士陪同不能自理的亲属如厕所设立的卫生间。
术语与末尾属类同一对象核对
-/
def check_cd9587d1fa35_65 : Rule :=
  ⟨"第三卫生间", "为方便异性人士陪同不能自理的亲属如厕所设立", "卫生间", none⟩
theorem rule_cd9587d1fa35_65 (e : Evidence) :
    positive (review check_cd9587d1fa35_65 e) ↔ confirmed check_cd9587d1fa35_65 e :=
  positive_iff check_cd9587d1fa35_65 e
example : tests check_cd9587d1fa35_65 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
