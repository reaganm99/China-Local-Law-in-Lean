import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第十九条（节选）　在集中管理的建筑或者单位中，包含多个排水户的，产权单位或者管理单位可以申请统一办理排水许可证，并由领证单位对排水行为负责。
触发事实下的可选路径记录
-/
def check_667813961dc9_19 : Rule :=
  ⟨"在集中管理的建筑或者单位中，包含多个排水户的", "产权单位或者管理单位", "申请统一办理排水许可证，并由领证单位对排水行为负责", .condition, .option⟩
theorem rule_667813961dc9_19 (e : Evidence) :
    review check_667813961dc9_19 e = .selected ↔ e.scope = .yes ∧ e.facts check_667813961dc9_19.condition = .yes ∧
      e.sameSubject check_667813961dc9_19.subject = .yes ∧ stageFact check_667813961dc9_19 e = .yes ∧
      e.occurrence check_667813961dc9_19.action = .yes :=
  positive_iff check_667813961dc9_19 e
example : tests check_667813961dc9_19 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第十六条（节选）　因吹填固基、整治疏浚河道、航道和涉水工程等活动进行河道采砂的，应当编制采砂可行性论证报告，报经有管辖权的水行政主管部门或者流域管理机构批准，不需要办理河道采砂许可证，所采砂石由市、县（区）人民政府统一处置。
触发事实下的义务记录
-/
def check_2438e3e147ed_16 : Rule :=
  ⟨"因吹填固基、整治疏浚河道、航道和涉水工程等活动进行河道采砂的", "", "编制采砂可行性论证报告，报经有管辖权的水行政主管部门或者流域管理机构批准，不需要办理河道采砂许可证，所采砂石由市、县（区）人民政府统一处置", .condition, .duty⟩
theorem rule_2438e3e147ed_16 (e : Evidence) :
    review check_2438e3e147ed_16 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_2438e3e147ed_16.condition = .yes ∧
      e.sameSubject check_2438e3e147ed_16.subject = .yes ∧ stageFact check_2438e3e147ed_16 e = .yes ∧
      e.occurrence check_2438e3e147ed_16.action = .yes :=
  positive_iff check_2438e3e147ed_16 e
example : tests check_2438e3e147ed_16 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第二十三条（节选）　在进行工程建设或者农业生产中，发现红色资源的，乡（镇）人民政府、街道办事处应当采取临时性保护措施，并及时报告所在地县（区）人民政府文化文物旅游主管部门。
触发事实下的义务记录
-/
def check_9d14e8868137_23 : Rule :=
  ⟨"在进行工程建设或者农业生产中，发现红色资源的", "乡（镇）人民政府、街道办事处", "采取临时性保护措施，并及时报告所在地县（区）人民政府文化文物旅游主管部门", .condition, .duty⟩
theorem rule_9d14e8868137_23 (e : Evidence) :
    review check_9d14e8868137_23 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_9d14e8868137_23.condition = .yes ∧
      e.sameSubject check_9d14e8868137_23.subject = .yes ∧ stageFact check_9d14e8868137_23 e = .yes ∧
      e.occurrence check_9d14e8868137_23.action = .yes :=
  positive_iff check_9d14e8868137_23 e
example : tests check_9d14e8868137_23 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
