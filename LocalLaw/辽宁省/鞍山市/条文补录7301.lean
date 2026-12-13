import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第二条（节选）　本规定所称重大事项，是指本行政区域内政治、经济、文化、社会、生态文明建设中带有全局性、根本性、长远性的事项，以及关系群众切身利益、社会普遍关注的事项。
定义的属类与限定语核对
-/
def check_b0c5f2f61d67_2 : Rule :=
  ⟨"重大事项", "本行政区域内政治、经济、文化、社会、生态文明建设中带有全局性、根本性、长远性的事项，以及关系群众切身利益、社会普遍关注", "事项", []⟩
theorem rule_b0c5f2f61d67_2 (e : Evidence) :
    review check_b0c5f2f61d67_2 e = .matched ↔ fits check_b0c5f2f61d67_2 e :=
  matched_iff check_b0c5f2f61d67_2 e
example : tests check_b0c5f2f61d67_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第二条（节选）　本条例所称劳动争议调解，是指具有劳动争议调解职能的组织通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，解决劳动争议的活动。
定义的属类与限定语核对
-/
def check_64ea01b7d744_2 : Rule :=
  ⟨"劳动争议调解", "具有劳动争议调解职能的组织通过说服、疏导等方法，促使当事人在平等协商基础上自愿达成调解协议，解决劳动争议", "活动", []⟩
theorem rule_64ea01b7d744_2 (e : Evidence) :
    review check_64ea01b7d744_2 e = .matched ↔ fits check_64ea01b7d744_2 e :=
  matched_iff check_64ea01b7d744_2 e
example : tests check_64ea01b7d744_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第三条（节选）　本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
定义的属类与限定语核对
-/
def check_984b0df7da74_3 : Rule :=
  ⟨"志愿服务", "志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供", "公益服务", []⟩
theorem rule_984b0df7da74_3 (e : Evidence) :
    review check_984b0df7da74_3 e = .matched ↔ fits check_984b0df7da74_3 e :=
  matched_iff check_984b0df7da74_3 e
example : tests check_984b0df7da74_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_b1296230f444_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_b1296230f444_3 (e : Evidence) :
    review check_b1296230f444_3 e = .matched ↔ fits check_b1296230f444_3 e :=
  matched_iff check_b1296230f444_3 e
example : tests check_b1296230f444_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第二条（节选）　本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和秩序的活动。
定义的属类与限定语核对
-/
def check_88c5a80c8c16_2 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和秩序", "活动", []⟩
theorem rule_88c5a80c8c16_2 (e : Evidence) :
    review check_88c5a80c8c16_2 e = .matched ↔ fits check_88c5a80c8c16_2 e :=
  matched_iff check_88c5a80c8c16_2 e
example : tests check_88c5a80c8c16_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
