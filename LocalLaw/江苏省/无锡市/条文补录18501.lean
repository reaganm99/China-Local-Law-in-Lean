import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第八条（节选）　建设工程应当依法获得施工许可，建设单位在申领施工许可证时，应当有保证建设工程安全的具体措施。
按条内指引核对完整前件与应办分支
-/
def check_ba9e1a2068c9_8 : Rule :=
  ⟨"建设工程应当依法获得施工许可，建设单位在申领施工许可证时", "应当有保证建设工程安全的具体措施", .duty⟩
theorem rule_ba9e1a2068c9_8 (e : Evidence) :
    applyRule check_ba9e1a2068c9_8 e = result check_ba9e1a2068c9_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba9e1a2068c9_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba9e1a2068c9_8.response = .yes :=
  triggered_iff check_ba9e1a2068c9_8 e
example : tests check_ba9e1a2068c9_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第二十五条（节选）　被督导单位存在国家和省规定的履行教育职责不到位、办学行为不规范等应当约谈情形的，教育督导主管部门应当对相关负责人进行约谈，并将约谈记录报送被督导单位所在地党委、政府及其上级主管部门备案。
按条内指引核对完整前件与应办分支
-/
def check_a851c0dc8868_25 : Rule :=
  ⟨"被督导单位存在国家和省规定的履行教育职责不到位、办学行为不规范等应当约谈情形的", "教育督导主管部门应当对相关负责人进行约谈，并将约谈记录报送被督导单位所在地党委、政府及其上级主管部门备案", .duty⟩
theorem rule_a851c0dc8868_25 (e : Evidence) :
    applyRule check_a851c0dc8868_25 e = result check_a851c0dc8868_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a851c0dc8868_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a851c0dc8868_25.response = .yes :=
  triggered_iff check_a851c0dc8868_25 e
example : tests check_a851c0dc8868_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第四十条（节选）　用户消除安全隐患后申请恢复用气的，燃气经营企业应当在四十八小时内进行核查，符合要求的，应当在二十四小时内恢复供气。
按条内指引核对完整前件与应办分支
-/
def check_4034f05c8b82_40 : Rule :=
  ⟨"用户消除安全隐患后申请恢复用气的，燃气经营企业应当在四十八小时内进行核查，符合要求的", "应当在二十四小时内恢复供气", .duty⟩
theorem rule_4034f05c8b82_40 (e : Evidence) :
    applyRule check_4034f05c8b82_40 e = result check_4034f05c8b82_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4034f05c8b82_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4034f05c8b82_40.response = .yes :=
  triggered_iff check_4034f05c8b82_40 e
example : tests check_4034f05c8b82_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第六十条（节选）　本条例规定的行政处罚，按照城市管理相对集中行政处罚权的相关规定，应当由城市管理综合行政执法部门行使的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_9e42d22ba14c_60 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理相对集中行政处罚权的相关规定，应当由城市管理综合行政执法部门行使的", "从其规定", .referral⟩
theorem rule_9e42d22ba14c_60 (e : Evidence) :
    applyRule check_9e42d22ba14c_60 e = result check_9e42d22ba14c_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e42d22ba14c_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e42d22ba14c_60.response = .yes :=
  triggered_iff check_9e42d22ba14c_60 e
example : tests check_9e42d22ba14c_60 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
