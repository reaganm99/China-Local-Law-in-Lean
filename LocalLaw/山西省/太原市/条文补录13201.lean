import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第三十六条（节选）　博物馆藏品属于文物的，按照文物保护相关法律法规执行。
完整前件与适用依据分支
-/
def check_d61fdf7a08d0_36 : Rule :=
  ⟨"博物馆藏品属于文物的", "按照文物保护相关法律法规执行", .referral⟩
theorem rule_d61fdf7a08d0_36 (e : Evidence) :
    applyRule check_d61fdf7a08d0_36 e = result check_d61fdf7a08d0_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d61fdf7a08d0_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d61fdf7a08d0_36.response = .yes :=
  triggered_iff check_d61fdf7a08d0_36 e
example : tests check_d61fdf7a08d0_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第六十条（节选）　开发建设单位、物业服务企业及其工作人员泄露业主信息或者由于管理不善导致业主信息泄露的，按照相关法律法规予以处理。
完整前件与适用依据分支
-/
def check_a9475638fdb3_60 : Rule :=
  ⟨"开发建设单位、物业服务企业及其工作人员泄露业主信息或者由于管理不善导致业主信息泄露的", "按照相关法律法规予以处理", .referral⟩
theorem rule_a9475638fdb3_60 (e : Evidence) :
    applyRule check_a9475638fdb3_60 e = result check_a9475638fdb3_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9475638fdb3_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9475638fdb3_60.response = .yes :=
  triggered_iff check_a9475638fdb3_60 e
example : tests check_a9475638fdb3_60 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第四十三条（节选）　违反本条例规定，在本市销售不符合国家安全技术标准的电动自行车或者不依法按照消费者的要求退货、换货的，依照《中华人民共和国产品质量法》和《中华人民共和国消费者权益保障法》等有关规定处理。
完整前件与适用依据分支
-/
def check_034014c7c57e_43 : Rule :=
  ⟨"违反本条例规定，在本市销售不符合国家安全技术标准的电动自行车或者不依法按照消费者的要求退货、换货的", "依照《中华人民共和国产品质量法》和《中华人民共和国消费者权益保障法》等有关规定处理", .referral⟩
theorem rule_034014c7c57e_43 (e : Evidence) :
    applyRule check_034014c7c57e_43 e = result check_034014c7c57e_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_034014c7c57e_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_034014c7c57e_43.response = .yes :=
  triggered_iff check_034014c7c57e_43 e
example : tests check_034014c7c57e_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第二十条（节选）　农村的老年人，无劳动能力、无生活来源、无赡养人和扶养人，或者其赡养人和扶养人确无赡养能力或者扶养能力的，由农村集体经济组织负担保吃、保穿、保住、保医、保葬的五保供养，乡(镇)人民政府、街道办事处负责组织实施。
完整前件与指定办理分支
-/
def check_8a3ff8ccc4bd_20 : Rule :=
  ⟨"农村的老年人，无劳动能力、无生活来源、无赡养人和扶养人，或者其赡养人和扶养人确无赡养能力或者扶养能力的", "由农村集体经济组织负担保吃、保穿、保住、保医、保葬的五保供养，乡(镇)人民政府、街道办事处负责组织实施", .assignment⟩
theorem rule_8a3ff8ccc4bd_20 (e : Evidence) :
    applyRule check_8a3ff8ccc4bd_20 e = result check_8a3ff8ccc4bd_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8a3ff8ccc4bd_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8a3ff8ccc4bd_20.response = .yes :=
  triggered_iff check_8a3ff8ccc4bd_20 e
example : tests check_8a3ff8ccc4bd_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
