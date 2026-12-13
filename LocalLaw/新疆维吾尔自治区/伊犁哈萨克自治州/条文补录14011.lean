import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三条（节选）　有关法律、法规对特殊地域旅游另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_9fa4ed44f19b_3 : Rule :=
  ⟨"有关法律、法规对特殊地域旅游另有规定的", "从其规定", .referral⟩
theorem rule_9fa4ed44f19b_3 (e : Evidence) :
    applyRule check_9fa4ed44f19b_3 e = result check_9fa4ed44f19b_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fa4ed44f19b_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fa4ed44f19b_3.response = .yes :=
  triggered_iff check_9fa4ed44f19b_3 e
example : tests check_9fa4ed44f19b_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第十七条（节选）　未取得养殖证的，不得从事养殖生产。
完整前件与禁止分支
-/
def check_44a28eeead2a_17 : Rule :=
  ⟨"未取得养殖证的", "不得从事养殖生产", .ban⟩
theorem rule_44a28eeead2a_17 (e : Evidence) :
    applyRule check_44a28eeead2a_17 e = result check_44a28eeead2a_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44a28eeead2a_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44a28eeead2a_17.response = .yes :=
  triggered_iff check_44a28eeead2a_17 e
example : tests check_44a28eeead2a_17 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第十七条（节选）　城市绿地范围内国有建设用地闲置三个月以上的，土地使用人应当按照临时绿化标准在六个月内进行临时绿化。
完整前件与应办分支
-/
def check_8b92641bdabe_17 : Rule :=
  ⟨"城市绿地范围内国有建设用地闲置三个月以上的", "土地使用人应当按照临时绿化标准在六个月内进行临时绿化", .duty⟩
theorem rule_8b92641bdabe_17 (e : Evidence) :
    applyRule check_8b92641bdabe_17 e = result check_8b92641bdabe_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b92641bdabe_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b92641bdabe_17.response = .yes :=
  triggered_iff check_8b92641bdabe_17 e
example : tests check_8b92641bdabe_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第十八条（节选）　达到规定规模标准的，由州、地区、县（市）人民政府（行政公署）给予适当补贴。
完整前件与指定办理分支
-/
def check_8b92641bdabe_18 : Rule :=
  ⟨"达到规定规模标准的", "由州、地区、县（市）人民政府（行政公署）给予适当补贴", .assignment⟩
theorem rule_8b92641bdabe_18 (e : Evidence) :
    applyRule check_8b92641bdabe_18 e = result check_8b92641bdabe_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b92641bdabe_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b92641bdabe_18.response = .yes :=
  triggered_iff check_8b92641bdabe_18 e
example : tests check_8b92641bdabe_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第二十八条（节选）　因树木生长影响管道、线路、交通等公共设施使用或者安全的，绿化养护管理责任单位或者个人应当按照绿化养护技术规范及时进行修剪，修剪费用按照有关规定执行。
完整前件与应办分支
-/
def check_8b92641bdabe_28 : Rule :=
  ⟨"因树木生长影响管道、线路、交通等公共设施使用或者安全的", "绿化养护管理责任单位或者个人应当按照绿化养护技术规范及时进行修剪，修剪费用按照有关规定执行", .duty⟩
theorem rule_8b92641bdabe_28 (e : Evidence) :
    applyRule check_8b92641bdabe_28 e = result check_8b92641bdabe_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b92641bdabe_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b92641bdabe_28.response = .yes :=
  triggered_iff check_8b92641bdabe_28 e
example : tests check_8b92641bdabe_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第三十一条（节选）　新建、改建、扩建建设工程项目影响古树名木生长的，建设单位应当采取避让和保护措施。
完整前件与应办分支
-/
def check_8b92641bdabe_31 : Rule :=
  ⟨"新建、改建、扩建建设工程项目影响古树名木生长的", "建设单位应当采取避让和保护措施", .duty⟩
theorem rule_8b92641bdabe_31 (e : Evidence) :
    applyRule check_8b92641bdabe_31 e = result check_8b92641bdabe_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b92641bdabe_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b92641bdabe_31.response = .yes :=
  triggered_iff check_8b92641bdabe_31 e
example : tests check_8b92641bdabe_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第十三条（节选）　已建成的饮用水供水工程未采用封闭式管道引水的，应当逐步改用封闭式管道引水方式。
完整前件与应办分支
-/
def check_89277aa35227_13 : Rule :=
  ⟨"已建成的饮用水供水工程未采用封闭式管道引水的", "应当逐步改用封闭式管道引水方式", .duty⟩
theorem rule_89277aa35227_13 (e : Evidence) :
    applyRule check_89277aa35227_13 e = result check_89277aa35227_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89277aa35227_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89277aa35227_13.response = .yes :=
  triggered_iff check_89277aa35227_13 e
example : tests check_89277aa35227_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
