import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第九条（节选）　符合下列条件之一的，可以成立业主大会：（一）一个物业管理区域内，已交付业主的专有部分面积占比百分之五十以上的；（二）分期开发建设项目首期交付业主的专有部分面积占比当期百分之五十以上的。
择一事由和适用性核对
-/
def check_8b1d0031dabf_9 : Rule :=
  ⟨"符合下列条件之一的，可以成立业主大会：", .trigger, "一个物业管理区域内，已交付业主的专有部分面积占比百分之五十以上的", "分期开发建设项目首期交付业主的专有部分面积占比当期百分之五十以上的", []⟩
theorem rule_8b1d0031dabf_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8b1d0031dabf_9 s xs = hit check_8b1d0031dabf_9.mode ↔
      s = .yes ∧ xs.length = count check_8b1d0031dabf_9 ∧ witness check_8b1d0031dabf_9.mode ∈ xs :=
  hit_iff check_8b1d0031dabf_9 s xs
example : tests check_8b1d0031dabf_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会制定的地方性法规有以下情况之一时，由市人民代表大会常务委员会解释：（一）法规的规定需要进一步明确含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_e18200e5f990_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规有以下情况之一时，由市人民代表大会常务委员会解释：", .trigger, "法规的规定需要进一步明确含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_e18200e5f990_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e18200e5f990_49 s xs = hit check_e18200e5f990_49.mode ↔
      s = .yes ∧ xs.length = count check_e18200e5f990_49 ∧ witness check_e18200e5f990_49.mode ∈ xs :=
  hit_iff check_e18200e5f990_49 s xs
example : tests check_e18200e5f990_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第二十四条（节选）　客运出租汽车必须达到下列要求：（一）车辆技术性能完好，外观无损，车身、车箱、座垫（套）和行李箱整洁；（二）车顶装置统一编号的标志灯，夜间明亮；（三）按规定装置计价器和防劫设施；（四）营运证件、车辆专用牌照和车门两侧的行业标志、营运编号以及空车标志灯清晰、有效；（五）在车厢内规定位置设置标明企业名称、经营者、从业人员姓名、收费标准、监督电话号码、车牌号码等服务标志；（六）经客运出租汽车管理机构批准，方可设置广告、宣传标语，并保持完好。
逐项履行和适用性核对
-/
def check_0c7313950453_24 : Rule :=
  ⟨"客运出租汽车必须达到下列要求：", .joint, "车辆技术性能完好，外观无损，车身、车箱、座垫（套）和行李箱整洁", "车顶装置统一编号的标志灯，夜间明亮", ["按规定装置计价器和防劫设施",
   "营运证件、车辆专用牌照和车门两侧的行业标志、营运编号以及空车标志灯清晰、有效",
   "在车厢内规定位置设置标明企业名称、经营者、从业人员姓名、收费标准、监督电话号码、车牌号码等服务标志",
   "经客运出租汽车管理机构批准，方可设置广告、宣传标语，并保持完好"]⟩
theorem rule_0c7313950453_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c7313950453_24 s xs = hit check_0c7313950453_24.mode ↔
      s = .yes ∧ xs.length = count check_0c7313950453_24 ∧ witness check_0c7313950453_24.mode ∈ xs :=
  hit_iff check_0c7313950453_24 s xs
example : tests check_0c7313950453_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第二十八条（节选）　乘客遇有下列情况之一时可拒绝支付车费：（一）租乘的客运出租汽车无计价器或者不使用计价器的；（二）驾驶员拒付车费发票的；（三）租乘的客运出租汽车在起步里程内发生故障，无法完成运送服务的；（四）未经乘客允许，搭载他人或者办理与客运无关的事的。
择一事由和适用性核对
-/
def check_0c7313950453_28 : Rule :=
  ⟨"乘客遇有下列情况之一时可拒绝支付车费：", .trigger, "租乘的客运出租汽车无计价器或者不使用计价器的", "驾驶员拒付车费发票的", ["租乘的客运出租汽车在起步里程内发生故障，无法完成运送服务的",
   "未经乘客允许，搭载他人或者办理与客运无关的事的"]⟩
theorem rule_0c7313950453_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c7313950453_28 s xs = hit check_0c7313950453_28.mode ↔
      s = .yes ∧ xs.length = count check_0c7313950453_28 ∧ witness check_0c7313950453_28.mode ∈ xs :=
  hit_iff check_0c7313950453_28 s xs
example : tests check_0c7313950453_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第十八条（节选）　房屋有下列情形之一的，登记机关依法直接代为登记：（一）房地产行政主管部门直管和代管的房屋；（二）无人主张权利或者权利人放弃权利的房屋；（三）法律、法规规定的其他情形。
择一事由和适用性核对
-/
def check_eb81c31c59b4_18 : Rule :=
  ⟨"房屋有下列情形之一的，登记机关依法直接代为登记：", .trigger, "房地产行政主管部门直管和代管的房屋", "无人主张权利或者权利人放弃权利的房屋", ["法律、法规规定的其他情形"]⟩
theorem rule_eb81c31c59b4_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eb81c31c59b4_18 s xs = hit check_eb81c31c59b4_18.mode ↔
      s = .yes ∧ xs.length = count check_eb81c31c59b4_18 ∧ witness check_eb81c31c59b4_18.mode ∈ xs :=
  hit_iff check_eb81c31c59b4_18 s xs
example : tests check_eb81c31c59b4_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第三十一条（节选）　物业服务企业享有下列权利：（一）按照物业服务合同的约定收取物业服务费用；（二）接受业主的委托，提供物业服务合同约定以外的服务，并向接受服务的业主收取约定的费用；（三）选聘专营企业承担专项服务。
逐项权利行使核对
-/
def check_eb7a7c354e0f_31 : Rule :=
  ⟨"物业服务企业享有下列权利：", .right, "按照物业服务合同的约定收取物业服务费用", "接受业主的委托，提供物业服务合同约定以外的服务，并向接受服务的业主收取约定的费用", ["选聘专营企业承担专项服务"]⟩
theorem rule_eb7a7c354e0f_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eb7a7c354e0f_31 s xs = hit check_eb7a7c354e0f_31.mode ↔
      s = .yes ∧ xs.length = count check_eb7a7c354e0f_31 ∧ witness check_eb7a7c354e0f_31.mode ∈ xs :=
  hit_iff check_eb7a7c354e0f_31 s xs
example : tests check_eb7a7c354e0f_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
