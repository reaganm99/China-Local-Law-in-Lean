import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第十八条（节选）　因更换物业服务企业或者物业服务企业擅自终止服务导致居民住宅小区电梯使用单位缺失的，电梯所在地街道办事处、乡（镇）人民政府应当督促房屋所有权人选聘新的物业服务企业。
触发事实下的义务记录
-/
def check_d706d33accc0_18 : Rule :=
  ⟨"因更换物业服务企业或者物业服务企业擅自终止服务导致居民住宅小区电梯使用单位缺失的", "电梯所在地街道办事处、乡（镇）人民政府", "督促房屋所有权人选聘新的物业服务企业", .condition, .duty⟩
theorem rule_d706d33accc0_18 (e : Evidence) :
    review check_d706d33accc0_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d706d33accc0_18.condition = .yes ∧
      e.sameSubject check_d706d33accc0_18.subject = .yes ∧ stageFact check_d706d33accc0_18 e = .yes ∧
      e.occurrence check_d706d33accc0_18.action = .yes :=
  positive_iff check_d706d33accc0_18 e
example : tests check_d706d33accc0_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第五十五条（节选）　调解程序终结时，当事人未达成调解协议的，调解组织可以用书面形式记载调解过程中共同确认的事实，并由当事人签名或者盖章确认。
触发事实下的可选路径记录
-/
def check_018ffe94b876_55 : Rule :=
  ⟨"调解程序终结时，当事人未达成调解协议的", "调解组织", "用书面形式记载调解过程中共同确认的事实，并由当事人签名或者盖章确认", .condition, .option⟩
theorem rule_018ffe94b876_55 (e : Evidence) :
    review check_018ffe94b876_55 e = .selected ↔ e.scope = .yes ∧ e.facts check_018ffe94b876_55.condition = .yes ∧
      e.sameSubject check_018ffe94b876_55.subject = .yes ∧ stageFact check_018ffe94b876_55 e = .yes ∧
      e.occurrence check_018ffe94b876_55.action = .yes :=
  positive_iff check_018ffe94b876_55 e
example : tests check_018ffe94b876_55 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
