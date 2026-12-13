import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第七十一条（节选）　市人民代表大会及其常务委员会制定的地方性法规，有以下情况之一的，由常务委员会负责解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_90be3d8a3bbb_71 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，有以下情况之一的，由常务委员会负责解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_90be3d8a3bbb_71 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_90be3d8a3bbb_71 s xs = hit check_90be3d8a3bbb_71.mode ↔
      s = .yes ∧ xs.length = count check_90be3d8a3bbb_71 ∧ witness check_90be3d8a3bbb_71.mode ∈ xs :=
  hit_iff check_90be3d8a3bbb_71 s xs
example : tests check_90be3d8a3bbb_71 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第十四条（节选）　委托物业服务企业管理的住宅小区电梯使用管理,除执行本条例规定的相应条款外，还应当遵守下列规定：（一）在物业服务合同中约定电梯安全使用管理权利、义务和责任；（二）电梯经安全评估的，应当在电梯轿厢内或者出入口处的显著位置张贴电梯安全评估结论；（三）电梯日常运行维护费用单独收取的，应当专款专用,并每年向业主公布费用的支出情况；（四）向相关业主公示电梯故障、事故隐患和故障排除、电梯修理等情况，并书面报告业主委员会;（五）不得以拖欠物业费为由限制使用电梯。
逐项履行和适用性核对
-/
def check_f9bdb0fbea7b_14 : Rule :=
  ⟨"委托物业服务企业管理的住宅小区电梯使用管理,除执行本条例规定的相应条款外，还应当遵守下列规定：", .joint, "在物业服务合同中约定电梯安全使用管理权利、义务和责任", "电梯经安全评估的，应当在电梯轿厢内或者出入口处的显著位置张贴电梯安全评估结论", ["电梯日常运行维护费用单独收取的，应当专款专用,并每年向业主公布费用的支出情况",
   "向相关业主公示电梯故障、事故隐患和故障排除、电梯修理等情况，并书面报告业主委员会",
   "不得以拖欠物业费为由限制使用电梯"]⟩
theorem rule_f9bdb0fbea7b_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f9bdb0fbea7b_14 s xs = hit check_f9bdb0fbea7b_14.mode ↔
      s = .yes ∧ xs.length = count check_f9bdb0fbea7b_14 ∧ witness check_f9bdb0fbea7b_14.mode ∈ xs :=
  hit_iff check_f9bdb0fbea7b_14 s xs
example : tests check_f9bdb0fbea7b_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第十六条（节选）　在用住宅电梯安装电梯卡应当符合下列规定:（一）物业服务合同中应当明确采用电梯卡模式管理电梯；（二）未签订物业服务合同的，商品房买卖合同中应当明确采用电梯卡模式管理电梯；（三）未明确采用电梯卡模式管理的在用电梯安装电梯卡的，应当征求业主意见，并经专有部分占建筑物总面积三分之二以上的业主且占总人数三分之二以上的业主同意。
逐项履行和适用性核对
-/
def check_f9bdb0fbea7b_16 : Rule :=
  ⟨"在用住宅电梯安装电梯卡应当符合下列规定:", .joint, "物业服务合同中应当明确采用电梯卡模式管理电梯", "未签订物业服务合同的，商品房买卖合同中应当明确采用电梯卡模式管理电梯", ["未明确采用电梯卡模式管理的在用电梯安装电梯卡的，应当征求业主意见，并经专有部分占建筑物总面积三分之二以上的业主且占总人数三分之二以上的业主同意"]⟩
theorem rule_f9bdb0fbea7b_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f9bdb0fbea7b_16 s xs = hit check_f9bdb0fbea7b_16.mode ↔
      s = .yes ∧ xs.length = count check_f9bdb0fbea7b_16 ∧ witness check_f9bdb0fbea7b_16.mode ∈ xs :=
  hit_iff check_f9bdb0fbea7b_16 s xs
example : tests check_f9bdb0fbea7b_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
