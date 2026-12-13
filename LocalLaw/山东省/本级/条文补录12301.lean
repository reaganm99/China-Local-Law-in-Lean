import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第十九条（节选）　专利行政部门发现已经作出的专利侵权纠纷行政裁决中涉案专利被宣告全部无效或者部分无效且无效宣告决定书已经生效的，或者有其他需要纠正或者撤销情形的，应当依职权或者依申请予以变更或者撤销。
触发事实下的义务记录
-/
def check_e0c05f06098e_19 : Rule :=
  ⟨"专利行政部门发现已经作出的专利侵权纠纷行政裁决中涉案专利被宣告全部无效或者部分无效且无效宣告决定书已经生效的，或者有其他需要纠正或者撤销情形的", "", "依职权或者依申请予以变更或者撤销", .condition, .duty⟩
theorem rule_e0c05f06098e_19 (e : Evidence) :
    review check_e0c05f06098e_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_e0c05f06098e_19.condition = .yes ∧
      e.sameSubject check_e0c05f06098e_19.subject = .yes ∧ stageFact check_e0c05f06098e_19 e = .yes ∧
      e.occurrence check_e0c05f06098e_19.action = .yes :=
  positive_iff check_e0c05f06098e_19 e
example : tests check_e0c05f06098e_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第十九条（节选）　有关国家机关在备案审查工作中发现规范性文件有本条例第二十四条至第二十六条所列情形之一，移送本级人民代表大会常务委员会进行处理的，备案审查工作机构应当进行审查。
触发事实下的义务记录
-/
def check_3e603cd6703c_19 : Rule :=
  ⟨"有关国家机关在备案审查工作中发现规范性文件有本条例第二十四条至第二十六条所列情形之一，移送本级人民代表大会常务委员会进行处理的", "备案审查工作机构", "进行审查", .condition, .duty⟩
theorem rule_3e603cd6703c_19 (e : Evidence) :
    review check_3e603cd6703c_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_3e603cd6703c_19.condition = .yes ∧
      e.sameSubject check_3e603cd6703c_19.subject = .yes ∧ stageFact check_3e603cd6703c_19 e = .yes ∧
      e.occurrence check_3e603cd6703c_19.action = .yes :=
  positive_iff check_3e603cd6703c_19 e
example : tests check_3e603cd6703c_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第五十条（节选）　未成年人住所地的居民委员会、村民委员会、妇女联合会，未成年人的父母或者其他监护人所在单位，以及学校、幼儿园等有关密切接触未成年人的单位，发现未成年人的父母或者其他监护人拒绝、怠于履行家庭教育责任，或者非法阻碍其他监护人实施家庭教育的，应当予以批评教育、劝诫制止，必要时督促其接受家庭教育指导。
触发事实下的义务记录
-/
def check_472da91e071c_50 : Rule :=
  ⟨"未成年人住所地的居民委员会、村民委员会、妇女联合会，未成年人的父母或者其他监护人所在单位，以及学校、幼儿园等有关密切接触未成年人的单位，发现未成年人的父母或者其他监护人拒绝、怠于履行家庭教育责任，或者非法阻碍其他监护人实施家庭教育的", "", "予以批评教育、劝诫制止，必要时督促其接受家庭教育指导", .condition, .duty⟩
theorem rule_472da91e071c_50 (e : Evidence) :
    review check_472da91e071c_50 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_472da91e071c_50.condition = .yes ∧
      e.sameSubject check_472da91e071c_50.subject = .yes ∧ stageFact check_472da91e071c_50 e = .yes ∧
      e.occurrence check_472da91e071c_50.action = .yes :=
  positive_iff check_472da91e071c_50 e
example : tests check_472da91e071c_50 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第九条（节选）　设区的市级以上人民政府及其有关部门按照国家有关规定和省、市规划目录清单组织编制除指导性规划以外的相关专项规划时，应当在编制过程中组织规划的生态环境影响评价，编写生态环境影响报告书。
办理场合下的义务记录
-/
def check_93c4d81f64b3_9 : Rule :=
  ⟨"设区的市级以上人民政府及其有关部门按照国家有关规定和省、市规划目录清单组织编制除指导性规划以外的相关专项规划时", "", "在编制过程中组织规划的生态环境影响评价，编写生态环境影响报告书", .during, .duty⟩
theorem rule_93c4d81f64b3_9 (e : Evidence) :
    review check_93c4d81f64b3_9 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_93c4d81f64b3_9.condition = .yes ∧
      e.sameSubject check_93c4d81f64b3_9.subject = .yes ∧ stageFact check_93c4d81f64b3_9 e = .yes ∧
      e.occurrence check_93c4d81f64b3_9.action = .yes :=
  positive_iff check_93c4d81f64b3_9 e
example : tests check_93c4d81f64b3_9 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第十二条（节选）　黄河河道管理范围内已建工程和设施，如因黄河防洪标准变更或者黄河防洪兴利工程加固改建，或者由于黄河河床淤积、防洪水位抬高，影响防洪安全，需要进行加固、改建或者拆除的，原工程建设单位或者主管部门应当按照黄河河道主管机关的要求进行加固、改建或者拆除，并承担费用。
触发事实下的义务记录
-/
def check_538932b88f87_12 : Rule :=
  ⟨"黄河河道管理范围内已建工程和设施，如因黄河防洪标准变更或者黄河防洪兴利工程加固改建，或者由于黄河河床淤积、防洪水位抬高，影响防洪安全，需要进行加固、改建或者拆除的", "原工程建设单位或者主管部门", "按照黄河河道主管机关的要求进行加固、改建或者拆除，并承担费用", .condition, .duty⟩
theorem rule_538932b88f87_12 (e : Evidence) :
    review check_538932b88f87_12 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_538932b88f87_12.condition = .yes ∧
      e.sameSubject check_538932b88f87_12.subject = .yes ∧ stageFact check_538932b88f87_12 e = .yes ∧
      e.occurrence check_538932b88f87_12.action = .yes :=
  positive_iff check_538932b88f87_12 e
example : tests check_538932b88f87_12 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
