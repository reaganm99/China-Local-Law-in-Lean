import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第二十七条（节选）　海绵城市，是指通过加强城市规划建设管理，发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
术语与末尾属类同一对象核对
-/
def check_4c81fa3ef5d0_27 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", none⟩
theorem rule_4c81fa3ef5d0_27 (e : Evidence) :
    positive (review check_4c81fa3ef5d0_27 e) ↔ confirmed check_4c81fa3ef5d0_27 e :=
  positive_iff check_4c81fa3ef5d0_27 e
example : tests check_4c81fa3ef5d0_27 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
