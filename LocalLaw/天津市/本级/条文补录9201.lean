import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第四十条（节选）　（一）举办单位，是指负责制定会展活动的实施方案和计划，对会展活动进行统筹、组织和安排的单位，包括主办单位和承办单位。
释义及其明列示例核对
-/
def check_cadd6af4b158_40 : Rule :=
  ⟨"举办单位", "负责制定会展活动的实施方案和计划，对会展活动进行统筹、组织和安排", "单位", some "主办单位和承办单位"⟩
theorem rule_cadd6af4b158_40 (e : Evidence) :
    positive (review check_cadd6af4b158_40 e) ↔ confirmed check_cadd6af4b158_40 e :=
  positive_iff check_cadd6af4b158_40 e
example : tests check_cadd6af4b158_40 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第五十条（节选）　本条例所称结建项目是指结合地表建筑一并开发建设的地下建设项目；
术语与末尾属类同一对象核对
-/
def check_d03b7849f840_50 : Rule :=
  ⟨"结建项目", "结合地表建筑一并开发建设", "地下建设项目", none⟩
theorem rule_d03b7849f840_50 (e : Evidence) :
    positive (review check_d03b7849f840_50 e) ↔ confirmed check_d03b7849f840_50 e :=
  positive_iff check_d03b7849f840_50 e
example : tests check_d03b7849f840_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第七十一条（节选）　城镇公共排水设施，是指服务于公众，承担转输上游排水的城镇排水设施。
术语与末尾属类同一对象核对
-/
def check_4973dc53ebc4_71 : Rule :=
  ⟨"城镇公共排水设施", "服务于公众，承担转输上游排水", "城镇排水设施", none⟩
theorem rule_4973dc53ebc4_71 (e : Evidence) :
    positive (review check_4973dc53ebc4_71 e) ↔ confirmed check_4973dc53ebc4_71 e :=
  positive_iff check_4973dc53ebc4_71 e
example : tests check_4973dc53ebc4_71 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
