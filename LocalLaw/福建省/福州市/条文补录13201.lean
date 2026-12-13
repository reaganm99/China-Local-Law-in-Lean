import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第三十条（节选）　供水专项规划范围内，供水企业的服务水压不符合国家标准的，由供水企业投资建设和管理维护二次供水设施。
完整前件与指定办理分支
-/
def check_d57f67a8d2c5_30 : Rule :=
  ⟨"供水专项规划范围内，供水企业的服务水压不符合国家标准的", "由供水企业投资建设和管理维护二次供水设施", .assignment⟩
theorem rule_d57f67a8d2c5_30 (e : Evidence) :
    applyRule check_d57f67a8d2c5_30 e = result check_d57f67a8d2c5_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d57f67a8d2c5_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d57f67a8d2c5_30.response = .yes :=
  triggered_iff check_d57f67a8d2c5_30 e
example : tests check_d57f67a8d2c5_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第十四条（节选）　物业服务合同对管理责任人的责任归属有约定的，从其约定。
完整前件与适用依据分支
-/
def check_f7489d76a3d3_14 : Rule :=
  ⟨"物业服务合同对管理责任人的责任归属有约定的", "从其约定", .referral⟩
theorem rule_f7489d76a3d3_14 (e : Evidence) :
    applyRule check_f7489d76a3d3_14 e = result check_f7489d76a3d3_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7489d76a3d3_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7489d76a3d3_14.response = .yes :=
  triggered_iff check_f7489d76a3d3_14 e
example : tests check_f7489d76a3d3_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第四十七条（节选）　单位拒不履行生活垃圾分类义务，并造成严重不良影响和后果的，由市容环境卫生行政主管部门将其记入本市公共信用信息平台。
完整前件与指定办理分支
-/
def check_f7489d76a3d3_47 : Rule :=
  ⟨"单位拒不履行生活垃圾分类义务，并造成严重不良影响和后果的", "由市容环境卫生行政主管部门将其记入本市公共信用信息平台", .assignment⟩
theorem rule_f7489d76a3d3_47 (e : Evidence) :
    applyRule check_f7489d76a3d3_47 e = result check_f7489d76a3d3_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7489d76a3d3_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7489d76a3d3_47.response = .yes :=
  triggered_iff check_f7489d76a3d3_47 e
example : tests check_f7489d76a3d3_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律、法规的有关规定。
完整前件与适用依据分支
-/
def check_f3a21e21da68_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律、法规的有关规定", .referral⟩
theorem rule_f3a21e21da68_3 (e : Evidence) :
    applyRule check_f3a21e21da68_3 e = result check_f3a21e21da68_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3a21e21da68_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3a21e21da68_3.response = .yes :=
  triggered_iff check_f3a21e21da68_3 e
example : tests check_f3a21e21da68_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
