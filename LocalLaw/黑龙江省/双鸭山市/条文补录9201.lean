import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第三条（节选）　本条例所称煤矸石，是指在矿井建设、开拓掘进、采煤和煤炭洗选等生产过程中排出的含碳岩石。
术语与末尾属类同一对象核对
-/
def check_b9de4df9ca9e_3 : Rule :=
  ⟨"煤矸石", "在矿井建设、开拓掘进、采煤和煤炭洗选等生产过程中排出", "含碳岩石", none⟩
theorem rule_b9de4df9ca9e_3 (e : Evidence) :
    positive (review check_b9de4df9ca9e_3 e) ↔ confirmed check_b9de4df9ca9e_3 e :=
  positive_iff check_b9de4df9ca9e_3 e
example : tests check_b9de4df9ca9e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第三条（节选）　本条例所称赫哲族鱼皮技艺是指以北方冷水鱼等天然鱼类的鱼皮为原料，采用选料、剥皮、干燥、熟软、拼剪缝合、粘贴镂刻、艺术修饰等工序，制作鱼皮服饰、鱼皮画、鱼皮工艺品等制品的传统手工技艺。
术语与末尾属类同一对象核对
-/
def check_deaf38dfb11d_3 : Rule :=
  ⟨"赫哲族鱼皮技艺", "以北方冷水鱼等天然鱼类的鱼皮为原料，采用选料、剥皮、干燥、熟软、拼剪缝合、粘贴镂刻、艺术修饰等工序，制作鱼皮服饰、鱼皮画、鱼皮工艺品等制品", "传统手工技艺", none⟩
theorem rule_deaf38dfb11d_3 (e : Evidence) :
    positive (review check_deaf38dfb11d_3 e) ↔ confirmed check_deaf38dfb11d_3 e :=
  positive_iff check_deaf38dfb11d_3 e
example : tests check_deaf38dfb11d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
