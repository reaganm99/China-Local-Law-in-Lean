import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第八条（节选）　东北抗联革命文物依照文物保护相关法律法规进行保护管理，属于英雄烈士纪念设施的，还应当遵照英雄烈士保护相关规定。
完整前件与应办分支
-/
def check_99afa30fb275_8 : Rule :=
  ⟨"东北抗联革命文物依照文物保护相关法律法规进行保护管理，属于英雄烈士纪念设施的", "还应当遵照英雄烈士保护相关规定", .duty⟩
theorem rule_99afa30fb275_8 (e : Evidence) :
    applyRule check_99afa30fb275_8 e = result check_99afa30fb275_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99afa30fb275_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99afa30fb275_8.response = .yes :=
  triggered_iff check_99afa30fb275_8 e
example : tests check_99afa30fb275_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第六十一条（节选）　社区居民委员会、村民委员会、物业服务企业发现本区域内违法建设行为的，有权予以制止，并及时向城乡规划主管部门或者乡、镇人民政府及街道办事处报告。
完整前件与行权分支
-/
def check_74a9f6ad62ef_61 : Rule :=
  ⟨"社区居民委员会、村民委员会、物业服务企业发现本区域内违法建设行为的", "有权予以制止，并及时向城乡规划主管部门或者乡、镇人民政府及街道办事处报告", .right⟩
theorem rule_74a9f6ad62ef_61 (e : Evidence) :
    applyRule check_74a9f6ad62ef_61 e = result check_74a9f6ad62ef_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_74a9f6ad62ef_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_74a9f6ad62ef_61.response = .yes :=
  triggered_iff check_74a9f6ad62ef_61 e
example : tests check_74a9f6ad62ef_61 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第二十五条（节选）　食品安全监督管理、教育行政等部门不履行食品安全监督管理职责，或者在查处食品安全违法行为中滥用职权、玩忽职守、徇私舞弊的，按照相关法律、法规给予处分。
完整前件与适用依据分支
-/
def check_1d5d10721ebf_25 : Rule :=
  ⟨"食品安全监督管理、教育行政等部门不履行食品安全监督管理职责，或者在查处食品安全违法行为中滥用职权、玩忽职守、徇私舞弊的", "按照相关法律、法规给予处分", .referral⟩
theorem rule_1d5d10721ebf_25 (e : Evidence) :
    applyRule check_1d5d10721ebf_25 e = result check_1d5d10721ebf_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d5d10721ebf_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d5d10721ebf_25.response = .yes :=
  triggered_iff check_1d5d10721ebf_25 e
example : tests check_1d5d10721ebf_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第十七条（节选）　建设单位要求施工单位提供履约担保的，同时也应当为施工单位提供工程款支付担保。
完整前件与应办分支
-/
def check_8b7cb6ae18ec_17 : Rule :=
  ⟨"建设单位要求施工单位提供履约担保的", "同时也应当为施工单位提供工程款支付担保", .duty⟩
theorem rule_8b7cb6ae18ec_17 (e : Evidence) :
    applyRule check_8b7cb6ae18ec_17 e = result check_8b7cb6ae18ec_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b7cb6ae18ec_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b7cb6ae18ec_17.response = .yes :=
  triggered_iff check_8b7cb6ae18ec_17 e
example : tests check_8b7cb6ae18ec_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第二十二条（节选）　民营企业的主体资格、经济和财务指标以及提供的担保等已经符合贷款审批条件的，银行业金融机构不得再违法要求该企业法定代表人、股东、实际控制人、董事、监事、高级管理人员及其近亲属提供保证担保。
完整前件与禁止分支
-/
def check_afde33c0db01_22 : Rule :=
  ⟨"民营企业的主体资格、经济和财务指标以及提供的担保等已经符合贷款审批条件的", "银行业金融机构不得再违法要求该企业法定代表人、股东、实际控制人、董事、监事、高级管理人员及其近亲属提供保证担保", .ban⟩
theorem rule_afde33c0db01_22 (e : Evidence) :
    applyRule check_afde33c0db01_22 e = result check_afde33c0db01_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_afde33c0db01_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_afde33c0db01_22.response = .yes :=
  triggered_iff check_afde33c0db01_22 e
example : tests check_afde33c0db01_22 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第二十七条（节选）　区人民政府、有关部门、遗址所在地的镇人民政府和街道办事处违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法处理。
完整前件与指定办理分支
-/
def check_0413cc6581f6_27 : Rule :=
  ⟨"区人民政府、有关部门、遗址所在地的镇人民政府和街道办事处违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "由有权机关对直接负责的主管人员和其他直接责任人员依法处理", .assignment⟩
theorem rule_0413cc6581f6_27 (e : Evidence) :
    applyRule check_0413cc6581f6_27 e = result check_0413cc6581f6_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0413cc6581f6_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0413cc6581f6_27.response = .yes :=
  triggered_iff check_0413cc6581f6_27 e
example : tests check_0413cc6581f6_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
