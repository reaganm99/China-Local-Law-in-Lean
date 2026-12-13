import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第三十七条（节选）　环境卫生设施不符合规划条件的，建设单位不得组织竣工验收。
完整前件与禁止分支
-/
def check_5fbb5c80a713_37 : Rule :=
  ⟨"环境卫生设施不符合规划条件的", "建设单位不得组织竣工验收", .ban⟩
theorem rule_5fbb5c80a713_37 (e : Evidence) :
    applyRule check_5fbb5c80a713_37 e = result check_5fbb5c80a713_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5fbb5c80a713_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5fbb5c80a713_37.response = .yes :=
  triggered_iff check_5fbb5c80a713_37 e
example : tests check_5fbb5c80a713_37 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规、地方性法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_5fbb5c80a713_55 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规、地方性法规已有规定的", "从其规定", .referral⟩
theorem rule_5fbb5c80a713_55 (e : Evidence) :
    applyRule check_5fbb5c80a713_55 e = result check_5fbb5c80a713_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5fbb5c80a713_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5fbb5c80a713_55.response = .yes :=
  triggered_iff check_5fbb5c80a713_55 e
example : tests check_5fbb5c80a713_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第二条（节选）　有关法律、法规对饮用水水源保护区、自然保护地等特殊区域另有规定的，适用其规定。
完整前件与适用依据分支
-/
def check_25d18bb74d44_2 : Rule :=
  ⟨"有关法律、法规对饮用水水源保护区、自然保护地等特殊区域另有规定的", "适用其规定", .referral⟩
theorem rule_25d18bb74d44_2 (e : Evidence) :
    applyRule check_25d18bb74d44_2 e = result check_25d18bb74d44_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25d18bb74d44_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25d18bb74d44_2.response = .yes :=
  triggered_iff check_25d18bb74d44_2 e
example : tests check_25d18bb74d44_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四十二条（节选）　安宁河干支流下泄流量不符合生态流量泄放要求的，由安宁河流域县级以上地方人民政府水行政主管部门提出整改措施并监督实施。
完整前件与指定办理分支
-/
def check_25d18bb74d44_42 : Rule :=
  ⟨"安宁河干支流下泄流量不符合生态流量泄放要求的", "由安宁河流域县级以上地方人民政府水行政主管部门提出整改措施并监督实施", .assignment⟩
theorem rule_25d18bb74d44_42 (e : Evidence) :
    applyRule check_25d18bb74d44_42 e = result check_25d18bb74d44_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25d18bb74d44_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25d18bb74d44_42.response = .yes :=
  triggered_iff check_25d18bb74d44_42 e
example : tests check_25d18bb74d44_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第八条（节选）　维修经营者承接电动自行车维修业务的，应当按照产品合格证、强制性产品认证证书等载明的技术参数、安全要求等进行配件维修和更换。
完整前件与应办分支
-/
def check_023a6a3a325c_8 : Rule :=
  ⟨"维修经营者承接电动自行车维修业务的", "应当按照产品合格证、强制性产品认证证书等载明的技术参数、安全要求等进行配件维修和更换", .duty⟩
theorem rule_023a6a3a325c_8 (e : Evidence) :
    applyRule check_023a6a3a325c_8 e = result check_023a6a3a325c_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_023a6a3a325c_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_023a6a3a325c_8.response = .yes :=
  triggered_iff check_023a6a3a325c_8 e
example : tests check_023a6a3a325c_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
