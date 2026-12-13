import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第三十七条（节选）　在历史文化名镇、名村、街区核心保护范围内，拆除历史建筑以外的建（构）筑物或者其他设施的，应当经城乡规划主管部门会同同级文物主管部门批准。
触发事实下的义务记录
-/
def check_ddf2fb5a196c_37 : Rule :=
  ⟨"在历史文化名镇、名村、街区核心保护范围内，拆除历史建筑以外的建（构）筑物或者其他设施的", "", "经城乡规划主管部门会同同级文物主管部门批准", .condition, .duty⟩
theorem rule_ddf2fb5a196c_37 (e : Evidence) :
    review check_ddf2fb5a196c_37 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_ddf2fb5a196c_37.condition = .yes ∧
      e.sameSubject check_ddf2fb5a196c_37.subject = .yes ∧ stageFact check_ddf2fb5a196c_37 e = .yes ∧
      e.occurrence check_ddf2fb5a196c_37.action = .yes :=
  positive_iff check_ddf2fb5a196c_37 e
example : tests check_ddf2fb5a196c_37 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第九十七条（节选）　在城市、镇的规划建设用地外已依法取得国有建设用地使用权证的国有建设用地上的建设项目，对经必要性论证，确需进行建设的，应当编制修建性详细规划，并依据审定的修建性详细规划，参照本条例的规定办理规划手续。
触发事实下的义务记录
-/
def check_be7bfb6ca5d0_97 : Rule :=
  ⟨"在城市、镇的规划建设用地外已依法取得国有建设用地使用权证的国有建设用地上的建设项目，对经必要性论证，确需进行建设的", "", "编制修建性详细规划，并依据审定的修建性详细规划，参照本条例的规定办理规划手续", .condition, .duty⟩
theorem rule_be7bfb6ca5d0_97 (e : Evidence) :
    review check_be7bfb6ca5d0_97 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_be7bfb6ca5d0_97.condition = .yes ∧
      e.sameSubject check_be7bfb6ca5d0_97.subject = .yes ∧ stageFact check_be7bfb6ca5d0_97 e = .yes ∧
      e.occurrence check_be7bfb6ca5d0_97.action = .yes :=
  positive_iff check_be7bfb6ca5d0_97 e
example : tests check_be7bfb6ca5d0_97 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第三十二条（节选）　符合《中华人民共和国行政强制法》规定代履行情形的，城市管理主管部门、交通行政执法机构或者市场监督管理部门可以依法代为拆除，或者委托没有利害关系的第三人依法代为拆除，其费用由设置者、发布者承担。
触发事实下的可选路径记录
-/
def check_48c03fe9e630_32 : Rule :=
  ⟨"符合《中华人民共和国行政强制法》规定代履行情形的", "城市管理主管部门、交通行政执法机构或者市场监督管理部门", "依法代为拆除，或者委托没有利害关系的第三人依法代为拆除，其费用由设置者、发布者承担", .condition, .option⟩
theorem rule_48c03fe9e630_32 (e : Evidence) :
    review check_48c03fe9e630_32 e = .selected ↔ e.scope = .yes ∧ e.facts check_48c03fe9e630_32.condition = .yes ∧
      e.sameSubject check_48c03fe9e630_32.subject = .yes ∧ stageFact check_48c03fe9e630_32 e = .yes ∧
      e.occurrence check_48c03fe9e630_32.action = .yes :=
  positive_iff check_48c03fe9e630_32 e
example : tests check_48c03fe9e630_32 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第五十六条（节选）　在本条例施行前已经设置的，应当在三个月内迁移或者停业。
触发事实下的义务记录
-/
def check_3319b6f498f7_56 : Rule :=
  ⟨"在本条例施行前已经设置的", "", "在三个月内迁移或者停业", .condition, .duty⟩
theorem rule_3319b6f498f7_56 (e : Evidence) :
    review check_3319b6f498f7_56 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_3319b6f498f7_56.condition = .yes ∧
      e.sameSubject check_3319b6f498f7_56.subject = .yes ∧ stageFact check_3319b6f498f7_56 e = .yes ∧
      e.occurrence check_3319b6f498f7_56.action = .yes :=
  positive_iff check_3319b6f498f7_56 e
example : tests check_3319b6f498f7_56 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第五十四条（节选）　（五）制动器失效的，不得在道路上行驶。
触发事实下的禁令记录
-/
def check_01e10a361e8c_54 : Rule :=
  ⟨"（五）制动器失效的", "", "在道路上行驶", .condition, .ban⟩
theorem rule_01e10a361e8c_54 (e : Evidence) :
    review check_01e10a361e8c_54 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_01e10a361e8c_54.condition = .yes ∧
      e.sameSubject check_01e10a361e8c_54.subject = .yes ∧ stageFact check_01e10a361e8c_54 e = .yes ∧
      e.occurrence check_01e10a361e8c_54.action = .yes :=
  positive_iff check_01e10a361e8c_54 e
example : tests check_01e10a361e8c_54 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第二十一条（节选）　拆除铁路线路安全保护区内的建筑物、构筑物、管道或者设备等，给他人造成损失的，应当依法给予补偿或者采取必要的补救措施。
触发事实下的义务记录
-/
def check_a86ce9b2de09_21 : Rule :=
  ⟨"拆除铁路线路安全保护区内的建筑物、构筑物、管道或者设备等，给他人造成损失的", "", "依法给予补偿或者采取必要的补救措施", .condition, .duty⟩
theorem rule_a86ce9b2de09_21 (e : Evidence) :
    review check_a86ce9b2de09_21 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_a86ce9b2de09_21.condition = .yes ∧
      e.sameSubject check_a86ce9b2de09_21.subject = .yes ∧ stageFact check_a86ce9b2de09_21 e = .yes ∧
      e.occurrence check_a86ce9b2de09_21.action = .yes :=
  positive_iff check_a86ce9b2de09_21 e
example : tests check_a86ce9b2de09_21 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
