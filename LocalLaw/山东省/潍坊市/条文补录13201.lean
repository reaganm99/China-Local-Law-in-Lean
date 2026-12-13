import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第三十条（节选）　住宅小区内用热分户计量装置或者入户端口以外的供热设施，属于供热企业建设的或者移交供热企业的，由供热企业负责养护、检定、维修和更新。
完整前件与指定办理分支
-/
def check_b895a1a5951d_30 : Rule :=
  ⟨"住宅小区内用热分户计量装置或者入户端口以外的供热设施，属于供热企业建设的或者移交供热企业的", "由供热企业负责养护、检定、维修和更新", .assignment⟩
theorem rule_b895a1a5951d_30 (e : Evidence) :
    applyRule check_b895a1a5951d_30 e = result check_b895a1a5951d_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b895a1a5951d_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b895a1a5951d_30.response = .yes :=
  triggered_iff check_b895a1a5951d_30 e
example : tests check_b895a1a5951d_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第十六条（节选）　电梯使用单位不明确的，由电梯所在地镇人民政府（街道办事处）协调电梯所有权人确定电梯使用单位。
完整前件与指定办理分支
-/
def check_fc4a37c559f5_16 : Rule :=
  ⟨"电梯使用单位不明确的", "由电梯所在地镇人民政府（街道办事处）协调电梯所有权人确定电梯使用单位", .assignment⟩
theorem rule_fc4a37c559f5_16 (e : Evidence) :
    applyRule check_fc4a37c559f5_16 e = result check_fc4a37c559f5_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc4a37c559f5_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc4a37c559f5_16.response = .yes :=
  triggered_iff check_fc4a37c559f5_16 e
example : tests check_fc4a37c559f5_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第三十一条（节选）　乘客发现电梯运行异常的，有权向有关部门投诉举报，或者告知电梯使用单位。
完整前件与行权分支
-/
def check_fc4a37c559f5_31 : Rule :=
  ⟨"乘客发现电梯运行异常的", "有权向有关部门投诉举报，或者告知电梯使用单位", .right⟩
theorem rule_fc4a37c559f5_31 (e : Evidence) :
    applyRule check_fc4a37c559f5_31 e = result check_fc4a37c559f5_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc4a37c559f5_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc4a37c559f5_31.response = .yes :=
  triggered_iff check_fc4a37c559f5_31 e
example : tests check_fc4a37c559f5_31 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
