import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第三条（节选）　本条例所称工资，是指用人单位依据国家有关规定或者劳动合同的约定，以货币形式支付给劳动者的劳动报酬。
术语与末尾属类同一对象核对
-/
def check_14d503fd401a_3 : Rule :=
  ⟨"工资", "用人单位依据国家有关规定或者劳动合同的约定，以货币形式支付给劳动者", "劳动报酬", none⟩
theorem rule_14d503fd401a_3 (e : Evidence) :
    positive (review check_14d503fd401a_3 e) ↔ confirmed check_14d503fd401a_3 e :=
  positive_iff check_14d503fd401a_3 e
example : tests check_14d503fd401a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
