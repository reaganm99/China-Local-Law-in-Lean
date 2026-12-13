import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第三十三条（节选）　业主申请在其拥有所有权或者使用权的专用固定停车位上安装自用电动汽车充电设施的，物业服务企业应当配合申请人或者其委托的建设单位，及时提供相关图纸资料，并协助供电企业和建设单位现场勘查、施工。
触发事实下的义务记录
-/
def check_abd2098a1b60_33 : Rule :=
  ⟨"业主申请在其拥有所有权或者使用权的专用固定停车位上安装自用电动汽车充电设施的", "物业服务企业", "配合申请人或者其委托的建设单位，及时提供相关图纸资料，并协助供电企业和建设单位现场勘查、施工", .condition, .duty⟩
theorem rule_abd2098a1b60_33 (e : Evidence) :
    review check_abd2098a1b60_33 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_abd2098a1b60_33.condition = .yes ∧
      e.sameSubject check_abd2098a1b60_33.subject = .yes ∧ stageFact check_abd2098a1b60_33 e = .yes ∧
      e.occurrence check_abd2098a1b60_33.action = .yes :=
  positive_iff check_abd2098a1b60_33 e
example : tests check_abd2098a1b60_33 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
