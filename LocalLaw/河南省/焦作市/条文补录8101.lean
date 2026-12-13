import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第十五条（节选）　住房城乡建设、城市管理等部门应当对学校及其周边在建工程安全进行监督管理，
对字限定与同案行为核对
-/
def check_f3cca04da104_15 : Rule :=
  ⟨"住房城乡建设、城市管理等部门", false, .regarding, "学校及其周边在建工程安全", "进行", "监督管理"⟩
theorem rule_f3cca04da104_15 (e : Evidence) :
    review check_f3cca04da104_15 e = .matched ↔ confirmed check_f3cca04da104_15 e :=
  matched_iff check_f3cca04da104_15 e
example : tests check_f3cca04da104_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第二十五条（节选）　市、相关县（市）、区人民政府应当对北山范围内的历史事件、地名典故、传统工艺等非物质文化遗产进行搜集、整理、研究、保护和利用。
对字限定与同案行为核对
-/
def check_1083206f7556_25 : Rule :=
  ⟨"市、相关县（市）、区人民政府", false, .regarding, "北山范围内的历史事件、地名典故、传统工艺等非物质文化遗产", "进行", "搜集、整理、研究、保护和利用"⟩
theorem rule_1083206f7556_25 (e : Evidence) :
    review check_1083206f7556_25 e = .matched ↔ confirmed check_1083206f7556_25 e :=
  matched_iff check_1083206f7556_25 e
example : tests check_1083206f7556_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第三十五条（节选）　市、相关县（市）、区生态环境主管部门应当对北山范围内环境质量进行监测，
对字限定与同案行为核对
-/
def check_1083206f7556_35 : Rule :=
  ⟨"市、相关县（市）、区生态环境主管部门", false, .regarding, "北山范围内环境质量", "进行", "监测"⟩
theorem rule_1083206f7556_35 (e : Evidence) :
    review check_1083206f7556_35 e = .matched ↔ confirmed check_1083206f7556_35 e :=
  matched_iff check_1083206f7556_35 e
example : tests check_1083206f7556_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
