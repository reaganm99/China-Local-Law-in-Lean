import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第五十八条（节选）　职工董事、职工监事除享有公司其他董事、监事的权利和履行公司其他董事、监事的义务外，还应当履行下列职责:（一）定期听取职工意见、建议，在董事会、监事会上真实、准确、全面地反映职工的意见和建议；（二）维护职工的利益，在董事会和监事会讨论涉及职工切身利益的重大问题和事项时，提出意见和建议；（三）参加职工代表大会的有关活动，执行职工代表大会的有关决议，在董事会会议、监事会会议上按照职工代表大会的相关决议发表意见，行使表决权；（四）每年向职工代表大会或者职工大会报告履职情况，并接受评议和监督。
逐项履行和适用性核对
-/
def check_450c1c9ee4cc_58 : Rule :=
  ⟨"职工董事、职工监事除享有公司其他董事、监事的权利和履行公司其他董事、监事的义务外，还应当履行下列职责:", .joint, "定期听取职工意见、建议，在董事会、监事会上真实、准确、全面地反映职工的意见和建议", "维护职工的利益，在董事会和监事会讨论涉及职工切身利益的重大问题和事项时，提出意见和建议", ["参加职工代表大会的有关活动，执行职工代表大会的有关决议，在董事会会议、监事会会议上按照职工代表大会的相关决议发表意见，行使表决权",
   "每年向职工代表大会或者职工大会报告履职情况，并接受评议和监督"]⟩
theorem rule_450c1c9ee4cc_58 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_450c1c9ee4cc_58 s xs = hit check_450c1c9ee4cc_58.mode ↔
      s = .yes ∧ xs.length = count check_450c1c9ee4cc_58 ∧ witness check_450c1c9ee4cc_58.mode ∈ xs :=
  hit_iff check_450c1c9ee4cc_58 s xs
example : tests check_450c1c9ee4cc_58 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第二十二条（节选）　有下列情形之一的，应当签订书面协议:（一）对人身安全、身心健康有一定风险的;（二）连续提供专项服务超过十五日的;（三）为大型社会活动提供志愿服务的;（四）派遣志愿者到本市行政区域以外参加志愿服务的。
择一事由和适用性核对
-/
def check_f9c9473f78d8_22 : Rule :=
  ⟨"有下列情形之一的，应当签订书面协议:", .trigger, "对人身安全、身心健康有一定风险的", "连续提供专项服务超过十五日的", ["为大型社会活动提供志愿服务的",
   "派遣志愿者到本市行政区域以外参加志愿服务的"]⟩
theorem rule_f9c9473f78d8_22 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f9c9473f78d8_22 s xs = hit check_f9c9473f78d8_22.mode ↔
      s = .yes ∧ xs.length = count check_f9c9473f78d8_22 ∧ witness check_f9c9473f78d8_22.mode ∈ xs :=
  hit_iff check_f9c9473f78d8_22 s xs
example : tests check_f9c9473f78d8_22 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第十九条（节选）　电梯安全管理人员应当履行下列职责：（一）建立电梯安全技术档案;（二）对电梯运行情况进行巡查，并如实记录巡查情况;（三）编制电梯定期检验计划，督促落实定期检验工作;（四）张贴使用标志、警示标志、安全注意事项;（五）管理电梯钥匙;（六）接到电梯困人报告后，立即组织救援;（七）监督电梯维护保养工作，并对维护保养记录签字确认;（八）组织开展电梯安全教育和技能培训;（九）按照规定报告电梯事故，参加事故救援，协助事故调查;（十）发现电梯安全隐患，立即进行处理。
逐项履行和适用性核对
-/
def check_67190466cbb5_19 : Rule :=
  ⟨"电梯安全管理人员应当履行下列职责：", .joint, "建立电梯安全技术档案", "对电梯运行情况进行巡查，并如实记录巡查情况", ["编制电梯定期检验计划，督促落实定期检验工作",
   "张贴使用标志、警示标志、安全注意事项",
   "管理电梯钥匙",
   "接到电梯困人报告后，立即组织救援",
   "监督电梯维护保养工作，并对维护保养记录签字确认",
   "组织开展电梯安全教育和技能培训",
   "按照规定报告电梯事故，参加事故救援，协助事故调查",
   "发现电梯安全隐患，立即进行处理"]⟩
theorem rule_67190466cbb5_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_67190466cbb5_19 s xs = hit check_67190466cbb5_19.mode ↔
      s = .yes ∧ xs.length = count check_67190466cbb5_19 ∧ witness check_67190466cbb5_19.mode ∈ xs :=
  hit_iff check_67190466cbb5_19 s xs
example : tests check_67190466cbb5_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第二十四条（节选）　乘客应当按照规定乘用电梯，不得有下列行为：（一）使用明示停用的电梯;（二）超过额定载荷使用电梯;（三）强行开启、撞击、倚靠电梯门;（四）用身体、物品阻挡关门;（五）在自动扶梯上逆行或者使用童车;（六）在电梯上打闹、蹦跳，在出入口滞留;（七）拆除或者损坏电梯零部件、附属设施、标志、标识;（八）在电梯轿厢内吸烟或者抛扔杂物;（九）其他危及人身安全或者电梯运行安全的行为。
逐项禁止与行为发生核对
-/
def check_67190466cbb5_24 : Rule :=
  ⟨"乘客应当按照规定乘用电梯，不得有下列行为：", .ban, "使用明示停用的电梯", "超过额定载荷使用电梯", ["强行开启、撞击、倚靠电梯门",
   "用身体、物品阻挡关门",
   "在自动扶梯上逆行或者使用童车",
   "在电梯上打闹、蹦跳，在出入口滞留",
   "拆除或者损坏电梯零部件、附属设施、标志、标识",
   "在电梯轿厢内吸烟或者抛扔杂物",
   "其他危及人身安全或者电梯运行安全的行为"]⟩
theorem rule_67190466cbb5_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_67190466cbb5_24 s xs = hit check_67190466cbb5_24.mode ↔
      s = .yes ∧ xs.length = count check_67190466cbb5_24 ∧ witness check_67190466cbb5_24.mode ∈ xs :=
  hit_iff check_67190466cbb5_24 s xs
example : tests check_67190466cbb5_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第三十四条（节选）　电梯有下列情形之一，使用管理单位应当向特种设备检验机构提出检验申请：（一）检验合格有效期届满的;（二）停用一年以上重新使用的;（三）因自然灾害或者设备事故等致使电梯安全技术性能受到影响，重新使用的;（四）其他规定情形的。
择一事由和适用性核对
-/
def check_67190466cbb5_34 : Rule :=
  ⟨"电梯有下列情形之一，使用管理单位应当向特种设备检验机构提出检验申请：", .trigger, "检验合格有效期届满的", "停用一年以上重新使用的", ["因自然灾害或者设备事故等致使电梯安全技术性能受到影响，重新使用的",
   "其他规定情形的"]⟩
theorem rule_67190466cbb5_34 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_67190466cbb5_34 s xs = hit check_67190466cbb5_34.mode ↔
      s = .yes ∧ xs.length = count check_67190466cbb5_34 ∧ witness check_67190466cbb5_34.mode ∈ xs :=
  hit_iff check_67190466cbb5_34 s xs
example : tests check_67190466cbb5_34 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
