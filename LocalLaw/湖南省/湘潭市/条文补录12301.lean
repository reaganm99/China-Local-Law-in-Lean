import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第二十三条（节选）　市、县(市、区)人民政府及其部门作为绿化养护主体的，可以采取政府购买服务的方式实施绿化养护和管理。
触发事实下的可选路径记录
-/
def check_5ac078019551_23 : Rule :=
  ⟨"市、县(市、区)人民政府及其部门作为绿化养护主体的", "", "采取政府购买服务的方式实施绿化养护和管理", .condition, .option⟩
theorem rule_5ac078019551_23 (e : Evidence) :
    review check_5ac078019551_23 e = .selected ↔ e.scope = .yes ∧ e.facts check_5ac078019551_23.condition = .yes ∧
      e.sameSubject check_5ac078019551_23.subject = .yes ∧ stageFact check_5ac078019551_23 e = .yes ∧
      e.occurrence check_5ac078019551_23.action = .yes :=
  positive_iff check_5ac078019551_23 e
example : tests check_5ac078019551_23 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文节选
第八条（节选）　电梯使用管理责任人无法确定的，电梯所在地的乡镇人民政府、街道办事处应当指导、协调和督促所有权人实施委托管理或者确定实际负责人。
触发事实下的义务记录
-/
def check_8e4e9413bee0_8 : Rule :=
  ⟨"电梯使用管理责任人无法确定的", "电梯所在地的乡镇人民政府、街道办事处", "指导、协调和督促所有权人实施委托管理或者确定实际负责人", .condition, .duty⟩
theorem rule_8e4e9413bee0_8 (e : Evidence) :
    review check_8e4e9413bee0_8 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_8e4e9413bee0_8.condition = .yes ∧
      e.sameSubject check_8e4e9413bee0_8.subject = .yes ∧ stageFact check_8e4e9413bee0_8 e = .yes ∧
      e.occurrence check_8e4e9413bee0_8.action = .yes :=
  positive_iff check_8e4e9413bee0_8 e
example : tests check_8e4e9413bee0_8 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
