import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第三条（节选）　本条例所称居家养老服务，是指以家庭为基础、以城乡社区（村）为依托、以社会保障制度为支撑，由政府提供基本公共服务，企业、社会组织提供专业化服务，基层群众性自治组织和志愿者提供公益互助服务，满足居家老年人养老需求的服务模式。
术语与末尾属类同一对象核对
-/
def check_9cdedb8abc3d_3 : Rule :=
  ⟨"居家养老服务", "以家庭为基础、以城乡社区（村）为依托、以社会保障制度为支撑，由政府提供基本公共服务，企业、社会组织提供专业化服务，基层群众性自治组织和志愿者提供公益互助服务，满足居家老年人养老需求", "服务模式", none⟩
theorem rule_9cdedb8abc3d_3 (e : Evidence) :
    positive (review check_9cdedb8abc3d_3 e) ↔ confirmed check_9cdedb8abc3d_3 e :=
  positive_iff check_9cdedb8abc3d_3 e
example : tests check_9cdedb8abc3d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第三条（节选）　本条例所称的门前责任区管理，是指责任人对责任区范围内的环境卫生、市容秩序等履行管理和维护的责任要求。
术语与末尾属类同一对象核对
-/
def check_6a85c3729ed7_3 : Rule :=
  ⟨"门前责任区管理", "责任人对责任区范围内的环境卫生、市容秩序等履行管理和维护", "责任要求", none⟩
theorem rule_6a85c3729ed7_3 (e : Evidence) :
    positive (review check_6a85c3729ed7_3 e) ↔ confirmed check_6a85c3729ed7_3 e :=
  positive_iff check_6a85c3729ed7_3 e
example : tests check_6a85c3729ed7_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
