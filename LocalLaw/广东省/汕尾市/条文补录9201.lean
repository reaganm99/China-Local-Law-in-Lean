import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第三条（节选）　本条例所称企业信用，是指企业在社会和经济活动中履行法定义务或者约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_80f3ed62bca2_3 : Rule :=
  ⟨"企业信用", "企业在社会和经济活动中履行法定义务或者约定义务", "状态", none⟩
theorem rule_80f3ed62bca2_3 (e : Evidence) :
    positive (review check_80f3ed62bca2_3 e) ↔ confirmed check_80f3ed62bca2_3 e :=
  positive_iff check_80f3ed62bca2_3 e
example : tests check_80f3ed62bca2_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第三十九条（节选）　（四）公共路由，是指从镇（街道）、村（社区）统一的线缆接入点到各居民或者商业楼栋，为通信线、广播电视线等弱电线路提供规范化、集中化敷设的线路公共通道，包括地下管道、地上架空杆路、墙壁吊线、桥架、线槽、多网合一设施等形式。
释义及其明列示例核对
-/
def check_7ff37d4643af_39 : Rule :=
  ⟨"公共路由", "从镇（街道）、村（社区）统一的线缆接入点到各居民或者商业楼栋，为通信线、广播电视线等弱电线路提供规范化、集中化敷设", "线路公共通道", some "地下管道、地上架空杆路、墙壁吊线、桥架、线槽、多网合一设施等形式"⟩
theorem rule_7ff37d4643af_39 (e : Evidence) :
    positive (review check_7ff37d4643af_39 e) ↔ confirmed check_7ff37d4643af_39 e :=
  positive_iff check_7ff37d4643af_39 e
example : tests check_7ff37d4643af_39 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
