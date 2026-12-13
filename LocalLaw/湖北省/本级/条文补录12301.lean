import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第三十三条（节选）　国有独资企业、国有独资公司、国有资本控股公司对本条例第二十七条第一款第（一）、（三）、（五）项重大事项履行决策程序时，应当向履行出资人职责的机构提供法律意见书，分析相关的法律风险，明确法律责任。
办理场合下的义务记录
-/
def check_1607f82761db_33 : Rule :=
  ⟨"国有独资企业、国有独资公司、国有资本控股公司对本条例第二十七条第一款第（一）、（三）、（五）项重大事项履行决策程序时", "", "向履行出资人职责的机构提供法律意见书，分析相关的法律风险，明确法律责任", .during, .duty⟩
theorem rule_1607f82761db_33 (e : Evidence) :
    review check_1607f82761db_33 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_1607f82761db_33.condition = .yes ∧
      e.sameSubject check_1607f82761db_33.subject = .yes ∧ stageFact check_1607f82761db_33 e = .yes ∧
      e.occurrence check_1607f82761db_33.action = .yes :=
  positive_iff check_1607f82761db_33 e
example : tests check_1607f82761db_33 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第十三条（节选）　各级人民政府及其部门以及部门归口管理的单位，制定政策、计划，检查政策、计划执行情况，确定工作任务，考核工作实绩，进行奖励和惩罚等，需要使用统计资料时，必须以同级统计部门提供的统计资料为依据。
办理场合下的义务记录
-/
def check_a92d71086f35_13 : Rule :=
  ⟨"各级人民政府及其部门以及部门归口管理的单位，制定政策、计划，检查政策、计划执行情况，确定工作任务，考核工作实绩，进行奖励和惩罚等，需要使用统计资料时", "", "以同级统计部门提供的统计资料为依据", .during, .duty⟩
theorem rule_a92d71086f35_13 (e : Evidence) :
    review check_a92d71086f35_13 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_a92d71086f35_13.condition = .yes ∧
      e.sameSubject check_a92d71086f35_13.subject = .yes ∧ stageFact check_a92d71086f35_13 e = .yes ∧
      e.occurrence check_a92d71086f35_13.action = .yes :=
  positive_iff check_a92d71086f35_13 e
example : tests check_a92d71086f35_13 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第二十条（节选）　因砍伐林木给所有权人或者管理人造成损失的，应当依法予以补偿。
触发事实下的义务记录
-/
def check_de1fa597a792_20 : Rule :=
  ⟨"因砍伐林木给所有权人或者管理人造成损失的", "", "依法予以补偿", .condition, .duty⟩
theorem rule_de1fa597a792_20 (e : Evidence) :
    review check_de1fa597a792_20 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_de1fa597a792_20.condition = .yes ∧
      e.sameSubject check_de1fa597a792_20.subject = .yes ∧ stageFact check_de1fa597a792_20 e = .yes ∧
      e.occurrence check_de1fa597a792_20.action = .yes :=
  positive_iff check_de1fa597a792_20 e
example : tests check_de1fa597a792_20 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
