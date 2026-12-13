import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第三十五条（节选）　违反本办法第二十二条第二款的规定，占用道路（含人行道）、居民住宅小区或者公共场所搭设灵棚，抛撒纸钱或者其他杂物污染环境、影响市容，或者办理丧事妨碍他人工作和生活的，由综合行政执法、生态环境、公安、民政、民族宗教等主管部门依据有关法律、法规予以处罚，并且不得享受本市殡葬基本服务费用的减免。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_db227fe0cec8_35 : Rule :=
  ⟨"违反本办法第二十二条第二款的规定，占用道路（含人行道）、居民住宅小区或者公共场所搭设灵棚，抛撒纸钱或者其他杂物污染环境、影响市容，或者办理丧事妨碍他人工作和生活的", "由综合行政执法、生态环境、公安、民政、民族宗教等主管部门依据有关法律、法规予以处罚，并且不得享受本市殡葬基本服务费用的减免", .assignment⟩
theorem rule_db227fe0cec8_35 (e : Evidence) :
    applyRule check_db227fe0cec8_35 e = result check_db227fe0cec8_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db227fe0cec8_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db227fe0cec8_35.response = .yes :=
  triggered_iff check_db227fe0cec8_35 e
example : tests check_db227fe0cec8_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
