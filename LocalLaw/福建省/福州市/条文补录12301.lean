import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第七条（节选）　新建、改建、扩建建设项目，可能产生环境噪声污染的，其环境影响评价报告书中应当附具有关专家和该项目所在区域利害关系人的意见。
触发事实下的义务记录
-/
def check_64e94754a8af_7 : Rule :=
  ⟨"新建、改建、扩建建设项目，可能产生环境噪声污染的", "其环境影响评价报告书中", "附具有关专家和该项目所在区域利害关系人的意见", .condition, .duty⟩
theorem rule_64e94754a8af_7 (e : Evidence) :
    review check_64e94754a8af_7 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_64e94754a8af_7.condition = .yes ∧
      e.sameSubject check_64e94754a8af_7.subject = .yes ∧ stageFact check_64e94754a8af_7 e = .yes ∧
      e.occurrence check_64e94754a8af_7.action = .yes :=
  positive_iff check_64e94754a8af_7 e
example : tests check_64e94754a8af_7 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
