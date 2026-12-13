import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第三条（节选）　本条例所称法规案，是指按照法定职权和程序向市人民代表大会及其常务委员会提出的制定、修改或者废止法规的议案。
术语与末尾属类同一对象核对
-/
def check_832ca0ef4d41_3 : Rule :=
  ⟨"法规案", "按照法定职权和程序向市人民代表大会及其常务委员会提出的制定、修改或者废止法规", "议案", none⟩
theorem rule_832ca0ef4d41_3 (e : Evidence) :
    positive (review check_832ca0ef4d41_3 e) ↔ confirmed check_832ca0ef4d41_3 e :=
  positive_iff check_832ca0ef4d41_3 e
example : tests check_832ca0ef4d41_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第二条（节选）　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、法规规定为生活垃圾的固体废物。
术语与末尾属类同一对象核对
-/
def check_fd6de7a768f1_2 : Rule :=
  ⟨"生活垃圾", "在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、法规规定为生活垃圾", "固体废物", none⟩
theorem rule_fd6de7a768f1_2 (e : Evidence) :
    positive (review check_fd6de7a768f1_2 e) ↔ confirmed check_fd6de7a768f1_2 e :=
  positive_iff check_fd6de7a768f1_2 e
example : tests check_fd6de7a768f1_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第三条（节选）　本规定所称建筑工程施工扬尘污染，是指建筑施工现场工程施工以及建筑土方、渣土、垃圾、砂石等在清运、堆存过程中产生的颗粒物对大气环境造成的污染。
术语与末尾属类同一对象核对
-/
def check_d3f127b8f70e_3 : Rule :=
  ⟨"建筑工程施工扬尘污染", "建筑施工现场工程施工以及建筑土方、渣土、垃圾、砂石等在清运、堆存过程中产生的颗粒物对大气环境造成", "污染", none⟩
theorem rule_d3f127b8f70e_3 (e : Evidence) :
    positive (review check_d3f127b8f70e_3 e) ↔ confirmed check_d3f127b8f70e_3 e :=
  positive_iff check_d3f127b8f70e_3 e
example : tests check_d3f127b8f70e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第二条（节选）　本条例所称晋西太德塬，是指本市以太德塬为代表的、以黄土塬地貌特征为主的本市西部区域，包括汾西县、蒲县、乡宁县、吉县、大宁县、隰县、永和县行政区域。
释义及其明列示例核对
-/
def check_0653bb47e2a6_2 : Rule :=
  ⟨"晋西太德塬", "本市以太德塬为代表的、以黄土塬地貌特征为主", "本市西部区域", some "汾西县、蒲县、乡宁县、吉县、大宁县、隰县、永和县行政区域"⟩
theorem rule_0653bb47e2a6_2 (e : Evidence) :
    positive (review check_0653bb47e2a6_2 e) ↔ confirmed check_0653bb47e2a6_2 e :=
  positive_iff check_0653bb47e2a6_2 e
example : tests check_0653bb47e2a6_2 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
