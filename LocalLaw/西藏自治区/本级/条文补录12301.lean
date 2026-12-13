import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第十九条（节选）　在未划入国家公园、自然保护区等自然保护地以及生态保护红线的冰川周边区域，从事道路交通基础设施等建设以及采砂、采矿、采石、采伐、取土、取水等活动的，生态环境、自然资源、水行政、农业农村、林业草原等部门在办理环境影响评价、采矿许可、取水许可、采伐许可等相关事项时，应当加强对冰川周边区域建设和利用活动的必要性、合理性以及冰川保护措施等内容的审查，要求建设单位或者被许可人采取措施消除、减少对冰川的不利影响。
办理场合下的义务记录
-/
def check_3f3efb4dc3c9_19 : Rule :=
  ⟨"在未划入国家公园、自然保护区等自然保护地以及生态保护红线的冰川周边区域，从事道路交通基础设施等建设以及采砂、采矿、采石、采伐、取土、取水等活动的，生态环境、自然资源、水行政、农业农村、林业草原等部门在办理环境影响评价、采矿许可、取水许可、采伐许可等相关事项时", "", "加强对冰川周边区域建设和利用活动的必要性、合理性以及冰川保护措施等内容的审查，要求建设单位或者被许可人采取措施消除、减少对冰川的不利影响", .during, .duty⟩
theorem rule_3f3efb4dc3c9_19 (e : Evidence) :
    review check_3f3efb4dc3c9_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_3f3efb4dc3c9_19.condition = .yes ∧
      e.sameSubject check_3f3efb4dc3c9_19.subject = .yes ∧ stageFact check_3f3efb4dc3c9_19 e = .yes ∧
      e.occurrence check_3f3efb4dc3c9_19.action = .yes :=
  positive_iff check_3f3efb4dc3c9_19 e
example : tests check_3f3efb4dc3c9_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第十五条（节选）　财政监督检查人员与被监督检查单位或事项有利害关系的，应当回避，被监督检查单位也有权要求其回避。
触发事实下的义务记录
-/
def check_0ca0e597db78_15 : Rule :=
  ⟨"财政监督检查人员与被监督检查单位或事项有利害关系的", "", "回避，被监督检查单位也有权要求其回避", .condition, .duty⟩
theorem rule_0ca0e597db78_15 (e : Evidence) :
    review check_0ca0e597db78_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0ca0e597db78_15.condition = .yes ∧
      e.sameSubject check_0ca0e597db78_15.subject = .yes ∧ stageFact check_0ca0e597db78_15 e = .yes ∧
      e.occurrence check_0ca0e597db78_15.action = .yes :=
  positive_iff check_0ca0e597db78_15 e
example : tests check_0ca0e597db78_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
