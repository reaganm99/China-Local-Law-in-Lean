import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第五十二条（节选）　白酒传统酿造技艺，指以传统纯粮固态发酵为核心技术，主要以制曲、酿酒、储藏以及勾调等生产环节为基本流程的白酒酿造工艺。
术语与末尾属类同一对象核对
-/
def check_98c468a8704c_52 : Rule :=
  ⟨"白酒传统酿造技艺", "以传统纯粮固态发酵为核心技术，主要以制曲、酿酒、储藏以及勾调等生产环节为基本流程", "白酒酿造工艺", none⟩
theorem rule_98c468a8704c_52 (e : Evidence) :
    positive (review check_98c468a8704c_52 e) ↔ confirmed check_98c468a8704c_52 e :=
  positive_iff check_98c468a8704c_52 e
example : tests check_98c468a8704c_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
