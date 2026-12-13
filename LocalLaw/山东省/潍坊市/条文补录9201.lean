import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第三条（节选）　本条例所称会展业，是指通过在特定场所和一定期限内举办会议、展览、展销、节庆等活动，为参与者提供各类会议、展示推介、经贸洽谈、文体交流、休闲娱乐等服务的综合性产业。
术语与末尾属类同一对象核对
-/
def check_f2fc287c1390_3 : Rule :=
  ⟨"会展业", "通过在特定场所和一定期限内举办会议、展览、展销、节庆等活动，为参与者提供各类会议、展示推介、经贸洽谈、文体交流、休闲娱乐等服务", "综合性产业", none⟩
theorem rule_f2fc287c1390_3 (e : Evidence) :
    positive (review check_f2fc287c1390_3 e) ↔ confirmed check_f2fc287c1390_3 e :=
  positive_iff check_f2fc287c1390_3 e
example : tests check_f2fc287c1390_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第四十四条（节选）　立体绿化，是指应用植物攀援以及采用牵引或者支撑等工程技术将植物栽植并依附、铺贴于各种建筑物、构筑物及其他空间结构上的绿化方式。
术语与末尾属类同一对象核对
-/
def check_4dd4e4997210_44 : Rule :=
  ⟨"立体绿化", "应用植物攀援以及采用牵引或者支撑等工程技术将植物栽植并依附、铺贴于各种建筑物、构筑物及其他空间结构上", "绿化方式", none⟩
theorem rule_4dd4e4997210_44 (e : Evidence) :
    positive (review check_4dd4e4997210_44 e) ↔ confirmed check_4dd4e4997210_44 e :=
  positive_iff check_4dd4e4997210_44 e
example : tests check_4dd4e4997210_44 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
