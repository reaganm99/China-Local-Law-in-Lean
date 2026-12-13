import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第六十三条（节选）　（一）养老服务组织，是指养老机构、医养结合机构、从事居家社区养老服务以及其他为老年人提供养老服务的组织。
分项释义同一对象核对
-/
def check_2fd93f15a258_63 : Rule :=
  ⟨"养老服务组织", "养老机构、医养结合机构、从事居家社区养老服务以及其他为老年人提供养老服务", "组织", none⟩
theorem rule_2fd93f15a258_63 (e : Evidence) :
    positive (review check_2fd93f15a258_63 e) ↔ confirmed check_2fd93f15a258_63 e :=
  positive_iff check_2fd93f15a258_63 e
example : tests check_2fd93f15a258_63 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第三条（节选）　本条例所称城市公共交通，是指在市、县（市）人民政府确定的区域内，运用公共汽车及城市公共交通设施，按照核定的线路、站点、时间和票价运营，为公众提供基本公共出行服务的公益性事业。
术语与末尾属类同一对象核对
-/
def check_828faf43a59b_3 : Rule :=
  ⟨"城市公共交通", "在市、县（市）人民政府确定的区域内，运用公共汽车及城市公共交通设施，按照核定的线路、站点、时间和票价运营，为公众提供基本公共出行服务", "公益性事业", none⟩
theorem rule_828faf43a59b_3 (e : Evidence) :
    positive (review check_828faf43a59b_3 e) ↔ confirmed check_828faf43a59b_3 e :=
  positive_iff check_828faf43a59b_3 e
example : tests check_828faf43a59b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
