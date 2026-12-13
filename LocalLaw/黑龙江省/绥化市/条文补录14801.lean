import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第四十三条（节选）　中小学生校外托管机构，是指公民、法人或者其他组织举办的，受学生监护人委托在学校以外为学生提供就餐、午休、放学后托管等课后托管服务的机构。
术语与末尾属类同一对象核对
-/
def check_3b7ebb80b7b3_43 : Rule :=
  ⟨"中小学生校外托管机构", "公民、法人或者其他组织举办的，受学生监护人委托在学校以外为学生提供就餐、午休、放学后托管等课后托管服务", "机构", none⟩
theorem rule_3b7ebb80b7b3_43 (e : Evidence) :
    positive (review check_3b7ebb80b7b3_43 e) ↔ confirmed check_3b7ebb80b7b3_43 e :=
  positive_iff check_3b7ebb80b7b3_43 e
example : tests check_3b7ebb80b7b3_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
