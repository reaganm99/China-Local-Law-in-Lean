import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第三条（节选）　可回收物，是指生活中产生的适宜回收的可资源化利用的废弃物，包括废纸、废塑料、废玻璃、废金属、废旧纺织物、废弃电器电子产品等。
释义及其明列示例核对
-/
def check_89320eefb500_3 : Rule :=
  ⟨"可回收物", "生活中产生的适宜回收的可资源化利用", "废弃物", some "废纸、废塑料、废玻璃、废金属、废旧纺织物、废弃电器电子产品等"⟩
theorem rule_89320eefb500_3 (e : Evidence) :
    positive (review check_89320eefb500_3 e) ↔ confirmed check_89320eefb500_3 e :=
  positive_iff check_89320eefb500_3 e
example : tests check_89320eefb500_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
