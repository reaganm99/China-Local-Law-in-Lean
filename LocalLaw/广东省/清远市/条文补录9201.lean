import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第三十九条（节选）　本条例所称英德红茶，是指以在英德红茶地理标志保护范围内经国家和省级审定的适制英德红茶的茶树品种的鲜叶为原料，采用英德红茶加工工艺在英德市辖区内制成的符合英德红茶标准的红茶。
术语与末尾属类同一对象核对
-/
def check_91177504fb57_39 : Rule :=
  ⟨"英德红茶", "以在英德红茶地理标志保护范围内经国家和省级审定的适制英德红茶的茶树品种的鲜叶为原料，采用英德红茶加工工艺在英德市辖区内制成的符合英德红茶标准", "红茶", none⟩
theorem rule_91177504fb57_39 (e : Evidence) :
    positive (review check_91177504fb57_39 e) ↔ confirmed check_91177504fb57_39 e :=
  positive_iff check_91177504fb57_39 e
example : tests check_91177504fb57_39 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第四十一条（节选）　本条例所称村庄，是指农村村民居住和从事各种生产的聚居点。
术语与末尾属类同一对象核对
-/
def check_410b59294965_41 : Rule :=
  ⟨"村庄", "农村村民居住和从事各种生产", "聚居点", none⟩
theorem rule_410b59294965_41 (e : Evidence) :
    positive (review check_410b59294965_41 e) ↔ confirmed check_410b59294965_41 e :=
  positive_iff check_410b59294965_41 e
example : tests check_410b59294965_41 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
