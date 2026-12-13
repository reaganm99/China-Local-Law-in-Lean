import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第十一条（节选）　由市人大常委会任命的其他国家机关工作人员，在市人民代表大会换届后继续担任原职务的，不再提请市人大常委会重新任命。
完整前件与排除分支
-/
def check_fd803b1c39d5_11 : Rule :=
  ⟨"由市人大常委会任命的其他国家机关工作人员，在市人民代表大会换届后继续担任原职务的", "不再提请市人大常委会重新任命", .exclusion⟩
theorem rule_fd803b1c39d5_11 (e : Evidence) :
    applyRule check_fd803b1c39d5_11 e = result check_fd803b1c39d5_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd803b1c39d5_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd803b1c39d5_11.response = .yes :=
  triggered_iff check_fd803b1c39d5_11 e
example : tests check_fd803b1c39d5_11 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第二十四条（节选）　城市照明设施因设备老化、城市发展需要维护改造的，由维护主体按照城市照明规划和技术规范编制改造方案，并依法组织实施。
完整前件与指定办理分支
-/
def check_3c7f56a488ab_24 : Rule :=
  ⟨"城市照明设施因设备老化、城市发展需要维护改造的", "由维护主体按照城市照明规划和技术规范编制改造方案，并依法组织实施", .assignment⟩
theorem rule_3c7f56a488ab_24 (e : Evidence) :
    applyRule check_3c7f56a488ab_24 e = result check_3c7f56a488ab_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3c7f56a488ab_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3c7f56a488ab_24.response = .yes :=
  triggered_iff check_3c7f56a488ab_24 e
example : tests check_3c7f56a488ab_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第三十四条（节选）　违反本条例规定，擅自在公路及其两侧建筑控制区范围内设置户外广告设施的，由交通运输行政主管部门依据《中华人民共和国公路法》和国务院《公路安全保护条例》的相关规定处理。
完整前件与指定办理分支
-/
def check_1d3a7abe210d_34 : Rule :=
  ⟨"违反本条例规定，擅自在公路及其两侧建筑控制区范围内设置户外广告设施的", "由交通运输行政主管部门依据《中华人民共和国公路法》和国务院《公路安全保护条例》的相关规定处理", .assignment⟩
theorem rule_1d3a7abe210d_34 (e : Evidence) :
    applyRule check_1d3a7abe210d_34 e = result check_1d3a7abe210d_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d3a7abe210d_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d3a7abe210d_34.response = .yes :=
  triggered_iff check_1d3a7abe210d_34 e
example : tests check_1d3a7abe210d_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第二十五条（节选）　违反本条例第八条第一款或者第十六条第二款规定的，按照《中华人民共和国计量法实施细则》和《四川省计量监督管理条例》的相关规定处理。
完整前件与适用依据分支
-/
def check_0cf9e7f12707_25 : Rule :=
  ⟨"违反本条例第八条第一款或者第十六条第二款规定的", "按照《中华人民共和国计量法实施细则》和《四川省计量监督管理条例》的相关规定处理", .referral⟩
theorem rule_0cf9e7f12707_25 (e : Evidence) :
    applyRule check_0cf9e7f12707_25 e = result check_0cf9e7f12707_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0cf9e7f12707_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0cf9e7f12707_25.response = .yes :=
  triggered_iff check_0cf9e7f12707_25 e
example : tests check_0cf9e7f12707_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第四十八条（节选）　灌区范围内的世界遗产、不可移动文物、历史文化名城名镇名村、历史建筑和历史文化街区、古树名木、风景名胜区、自然保护区、生态保护区等的保护，本条例没有规定的，适用相关法律法规的规定。
完整前件与适用依据分支
-/
def check_54ccddac04ca_48 : Rule :=
  ⟨"灌区范围内的世界遗产、不可移动文物、历史文化名城名镇名村、历史建筑和历史文化街区、古树名木、风景名胜区、自然保护区、生态保护区等的保护，本条例没有规定的", "适用相关法律法规的规定", .referral⟩
theorem rule_54ccddac04ca_48 (e : Evidence) :
    applyRule check_54ccddac04ca_48 e = result check_54ccddac04ca_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_54ccddac04ca_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_54ccddac04ca_48.response = .yes :=
  triggered_iff check_54ccddac04ca_48 e
example : tests check_54ccddac04ca_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第四十条（节选）　违反本条例第二十条第一款第一至三项规定、第二十条第二款、第二十一条或者第二十二条规定的，由市或者区（市）县生态环境行政主管部门按照相关法律、法规的规定处理。
完整前件与指定办理分支
-/
def check_316db6803b46_40 : Rule :=
  ⟨"违反本条例第二十条第一款第一至三项规定、第二十条第二款、第二十一条或者第二十二条规定的", "由市或者区（市）县生态环境行政主管部门按照相关法律、法规的规定处理", .assignment⟩
theorem rule_316db6803b46_40 (e : Evidence) :
    applyRule check_316db6803b46_40 e = result check_316db6803b46_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_316db6803b46_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_316db6803b46_40.response = .yes :=
  triggered_iff check_316db6803b46_40 e
example : tests check_316db6803b46_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第三十八条（节选）　城市森林公园经批准成为省级、国家级森林公园，本条例与省级、国家级森林公园有关法律法规规定不一致的，按省级、国家级森林公园有关法律法规规定执行。
完整前件与适用依据分支
-/
def check_e581c3678186_38 : Rule :=
  ⟨"城市森林公园经批准成为省级、国家级森林公园，本条例与省级、国家级森林公园有关法律法规规定不一致的", "按省级、国家级森林公园有关法律法规规定执行", .referral⟩
theorem rule_e581c3678186_38 (e : Evidence) :
    applyRule check_e581c3678186_38 e = result check_e581c3678186_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e581c3678186_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e581c3678186_38.response = .yes :=
  triggered_iff check_e581c3678186_38 e
example : tests check_e581c3678186_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
