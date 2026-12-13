import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第二条（节选）　本规定所称重大事项，是指本市行政区域内政治、经济、文化、社会发展以及公民普遍关心的，带有根本性、全局性、长远性的，须经市人大常委会讨论、决定的事项。
定义的属类与限定语核对
-/
def check_f41fe4b5c920_2 : Rule :=
  ⟨"重大事项", "本市行政区域内政治、经济、文化、社会发展以及公民普遍关心的，带有根本性、全局性、长远性的，须经市人大常委会讨论、决定", "事项", []⟩
theorem rule_f41fe4b5c920_2 (e : Evidence) :
    review check_f41fe4b5c920_2 e = .matched ↔ fits check_f41fe4b5c920_2 e :=
  matched_iff check_f41fe4b5c920_2 e
example : tests check_f41fe4b5c920_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第四十三条（节选）　本条例所称的养犬人，是指饲养犬只的单位或者个人。
定义的列明主体择一核对
-/
def check_9526c430861e_43 : Rule :=
  ⟨"养犬人", "饲养犬只", "单位", ["个人"]⟩
theorem rule_9526c430861e_43 (e : Evidence) :
    review check_9526c430861e_43 e = .matched ↔ fits check_9526c430861e_43 e :=
  matched_iff check_9526c430861e_43 e
example : tests check_9526c430861e_43 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第三十四条（节选）　本条例所称绿化设施，是指绿地中供人游览、观赏、休憩的各类构筑物，以及用于绿化养护管理的各种辅助设施。
定义的属类与限定语核对
-/
def check_ac4ce39fa7fc_34 : Rule :=
  ⟨"绿化设施", "绿地中供人游览、观赏、休憩的各类构筑物，以及用于绿化养护管理", "各种辅助设施", []⟩
theorem rule_ac4ce39fa7fc_34 (e : Evidence) :
    review check_ac4ce39fa7fc_34 e = .matched ↔ fits check_ac4ce39fa7fc_34 e :=
  matched_iff check_ac4ce39fa7fc_34 e
example : tests check_ac4ce39fa7fc_34 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第三条（节选）　本条例所称建筑节能，是指在保证民用建筑使用功能和室内热环境质量的前提下，降低其使用过程中能源消耗的活动。
定义的属类与限定语核对
-/
def check_fcff33f0bec0_3 : Rule :=
  ⟨"建筑节能", "在保证民用建筑使用功能和室内热环境质量的前提下，降低其使用过程中能源消耗", "活动", []⟩
theorem rule_fcff33f0bec0_3 (e : Evidence) :
    review check_fcff33f0bec0_3 e = .matched ↔ fits check_fcff33f0bec0_3 e :=
  matched_iff check_fcff33f0bec0_3 e
example : tests check_fcff33f0bec0_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第三条（节选）　本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_5a700e25ed78_3 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序", "活动", []⟩
theorem rule_5a700e25ed78_3 (e : Evidence) :
    review check_5a700e25ed78_3 e = .matched ↔ fits check_5a700e25ed78_3 e :=
  matched_iff check_5a700e25ed78_3 e
example : tests check_5a700e25ed78_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第二十二条（节选）　本条例所称前期物业管理，是指在业主或业主大会选聘物业服务企业之前，开发建设单位委托物业服务企业进行物业管理服务的活动。
定义的属类与限定语核对
-/
def check_5a700e25ed78_22 : Rule :=
  ⟨"前期物业管理", "在业主或业主大会选聘物业服务企业之前，开发建设单位委托物业服务企业进行物业管理服务", "活动", []⟩
theorem rule_5a700e25ed78_22 (e : Evidence) :
    review check_5a700e25ed78_22 e = .matched ↔ fits check_5a700e25ed78_22 e :=
  matched_iff check_5a700e25ed78_22 e
example : tests check_5a700e25ed78_22 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
