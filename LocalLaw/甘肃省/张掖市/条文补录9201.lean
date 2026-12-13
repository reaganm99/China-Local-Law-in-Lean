import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第三条（节选）　公共信用信息，是指国家机关和法律、法规授权的具有管理公共事务职能的组织、人民团体以及公共服务企业事业单位等公共信用信息提供单位，在履行法定职责、提供服务过程中产生和获取的社会信用信息。
术语与末尾属类同一对象核对
-/
def check_409d5a319aa2_3 : Rule :=
  ⟨"公共信用信息", "国家机关和法律、法规授权的具有管理公共事务职能的组织、人民团体以及公共服务企业事业单位等公共信用信息提供单位，在履行法定职责、提供服务过程中产生和获取", "社会信用信息", none⟩
theorem rule_409d5a319aa2_3 (e : Evidence) :
    positive (review check_409d5a319aa2_3 e) ↔ confirmed check_409d5a319aa2_3 e :=
  positive_iff check_409d5a319aa2_3 e
example : tests check_409d5a319aa2_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
