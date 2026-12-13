import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第二条（节选）　本条例所称辛安泉饮用水水源地，是指在辛安泉域范围内的潞城区辛安泉镇西流南村（西南村）辛安泉排泄区建设的城镇集中式饮用水水源地。
术语与末尾属类同一对象核对
-/
def check_2d76088cec0c_2 : Rule :=
  ⟨"辛安泉饮用水水源地", "在辛安泉域范围内的潞城区辛安泉镇西流南村（西南村）辛安泉排泄区建设", "城镇集中式饮用水水源地", none⟩
theorem rule_2d76088cec0c_2 (e : Evidence) :
    positive (review check_2d76088cec0c_2 e) ↔ confirmed check_2d76088cec0c_2 e :=
  positive_iff check_2d76088cec0c_2 e
example : tests check_2d76088cec0c_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
