import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第二十一条（节选）　确因保护需要，无法按照标准和规范设置的，由市、县（市、区）人民政府应急管理主管部门及消防救援机构会同同级住房和城乡建设主管部门制定相应的消防安全措施。
分句明示条件·完整前件与指定办理分支
-/
def check_7f35c026810a_21 : Rule :=
  ⟨"确因保护需要，无法按照标准和规范设置的", "由市、县（市、区）人民政府应急管理主管部门及消防救援机构会同同级住房和城乡建设主管部门制定相应的消防安全措施", .assignment⟩
theorem rule_7f35c026810a_21 (e : Evidence) :
    applyRule check_7f35c026810a_21 e = result check_7f35c026810a_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f35c026810a_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f35c026810a_21.response = .yes :=
  triggered_iff check_7f35c026810a_21 e
example : tests check_7f35c026810a_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第二十九条（节选）　本条例实施范围内实行相对集中行政处罚权或者综合执法的，由相对集中行政处罚权或者综合执法的部门实施行政处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_7f35c026810a_29 : Rule :=
  ⟨"本条例实施范围内实行相对集中行政处罚权或者综合执法的", "由相对集中行政处罚权或者综合执法的部门实施行政处罚", .assignment⟩
theorem rule_7f35c026810a_29 (e : Evidence) :
    applyRule check_7f35c026810a_29 e = result check_7f35c026810a_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f35c026810a_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f35c026810a_29.response = .yes :=
  triggered_iff check_7f35c026810a_29 e
example : tests check_7f35c026810a_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第四十三条（节选）　违反本条例第十八条第三项规定，持续停放时间超过七十二小时的，由公安机关交通管理部门对机动车停放情况拍照取证、粘贴车位使用时限提示，并以电话、短信等形式通知机动车所有人在二十四小时内将机动车驶离。
分句明示条件·完整前件与指定办理分支
-/
def check_b8255bb92e67_43 : Rule :=
  ⟨"违反本条例第十八条第三项规定，持续停放时间超过七十二小时的", "由公安机关交通管理部门对机动车停放情况拍照取证、粘贴车位使用时限提示，并以电话、短信等形式通知机动车所有人在二十四小时内将机动车驶离", .assignment⟩
theorem rule_b8255bb92e67_43 (e : Evidence) :
    applyRule check_b8255bb92e67_43 e = result check_b8255bb92e67_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8255bb92e67_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8255bb92e67_43.response = .yes :=
  triggered_iff check_b8255bb92e67_43 e
example : tests check_b8255bb92e67_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
