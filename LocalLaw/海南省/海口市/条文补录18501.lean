import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第九条（节选）　因特殊需要必须连续施工作业的，应当在施工前取得工程所在地生态环境行政主管部门的证明，并及时在施工现场显著位置公示或者以其他方式公告附近居民。
按条内指引核对完整前件与应办分支
-/
def check_c6b1965e2153_9 : Rule :=
  ⟨"因特殊需要必须连续施工作业的", "应当在施工前取得工程所在地生态环境行政主管部门的证明，并及时在施工现场显著位置公示或者以其他方式公告附近居民", .duty⟩
theorem rule_c6b1965e2153_9 (e : Evidence) :
    applyRule check_c6b1965e2153_9 e = result check_c6b1965e2153_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c6b1965e2153_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c6b1965e2153_9.response = .yes :=
  triggered_iff check_c6b1965e2153_9 e
example : tests check_c6b1965e2153_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第十一条（节选）　人民法院、人民检察院、公安机关工作人员以及法律援助人员在办理案件过程中，发现有依法应当作出终止法律援助决定情形的，应当及时告知相关法律援助机构。
按条内指引核对完整前件与应办分支
-/
def check_bae2b395882f_11 : Rule :=
  ⟨"人民法院、人民检察院、公安机关工作人员以及法律援助人员在办理案件过程中，发现有依法应当作出终止法律援助决定情形的", "应当及时告知相关法律援助机构", .duty⟩
theorem rule_bae2b395882f_11 (e : Evidence) :
    applyRule check_bae2b395882f_11 e = result check_bae2b395882f_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bae2b395882f_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bae2b395882f_11.response = .yes :=
  triggered_iff check_bae2b395882f_11 e
example : tests check_bae2b395882f_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
