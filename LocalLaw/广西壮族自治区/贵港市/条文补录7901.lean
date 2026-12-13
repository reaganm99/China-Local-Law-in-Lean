import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文节选
第三条（节选）　公民应当维护城镇公共形象，维护城市市容，自觉遵守下列规定：（一）在建（构）筑物外立面，不违规敷设电力、有线电视、通信等线缆；（二）在公共绿地，不违规移栽、攀折花木，不乱刻画树木，不采摘果实；（三）在公共场所，衣着得体，举止文明，不争吵谩骂、使用低俗语言或者大声喧哗；（四）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_5defb0597a9a_3 : Rule :=
  ⟨"公民应当维护城镇公共形象，维护城市市容，自觉遵守下列规定：", .joint, "在建（构）筑物外立面，不违规敷设电力、有线电视、通信等线缆", "在公共绿地，不违规移栽、攀折花木，不乱刻画树木，不采摘果实", ["在公共场所，衣着得体，举止文明，不争吵谩骂、使用低俗语言或者大声喧哗",
   "法律、法规的其他规定"]⟩
theorem rule_5defb0597a9a_3 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5defb0597a9a_3 s xs = hit check_5defb0597a9a_3.mode ↔
      s = .yes ∧ xs.length = count check_5defb0597a9a_3 ∧ witness check_5defb0597a9a_3.mode ∈ xs :=
  hit_iff check_5defb0597a9a_3 s xs
example : tests check_5defb0597a9a_3 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文节选
第四条（节选）　公民应当参与乡村文明建设，自觉遵守下列规定：（一）爱护乡村文化、娱乐、体育等公共设施；（二）邻里之间和睦共处、守望相助，尊老爱幼，关爱留守儿童和空巢老人；（三）抵制大操大办、铺张浪费、高价彩礼、人情攀比等不良风气，反对迷信、赌博等不良行为；（四）优化居住环境，保持房前屋后以及村庄卫生、整洁，不乱堆放土石、柴草等；（五）不在公路、村道上乱停乱放车辆；（六）文明祭祀，预防火灾，不破坏周边生态环境；（七）保护传统村落、传统民居、文物古迹、农业遗迹、非物质文化遗产等；（八）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_5defb0597a9a_4 : Rule :=
  ⟨"公民应当参与乡村文明建设，自觉遵守下列规定：", .joint, "爱护乡村文化、娱乐、体育等公共设施", "邻里之间和睦共处、守望相助，尊老爱幼，关爱留守儿童和空巢老人", ["抵制大操大办、铺张浪费、高价彩礼、人情攀比等不良风气，反对迷信、赌博等不良行为",
   "优化居住环境，保持房前屋后以及村庄卫生、整洁，不乱堆放土石、柴草等",
   "不在公路、村道上乱停乱放车辆",
   "文明祭祀，预防火灾，不破坏周边生态环境",
   "保护传统村落、传统民居、文物古迹、农业遗迹、非物质文化遗产等",
   "法律、法规的其他规定"]⟩
theorem rule_5defb0597a9a_4 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5defb0597a9a_4 s xs = hit check_5defb0597a9a_4.mode ↔
      s = .yes ∧ xs.length = count check_5defb0597a9a_4 ∧ witness check_5defb0597a9a_4.mode ∈ xs :=
  hit_iff check_5defb0597a9a_4 s xs
example : tests check_5defb0597a9a_4 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文节选
第五条（节选）　公民应当参与住宅小区文明建设，自觉遵守下列规定：（一）爱护小区公共设施、公共绿地；（二）在进行装修装饰作业或者开展文化、娱乐、健身等活动时，不干扰其他居民正常生活；（三）文明饲养宠物，按照有关规定采取必要的安全、卫生措施，不影响、伤害其他居民，不污染环境；（四）不在公共区域擅自设置地桩、地锁或者其他障碍物阻碍车辆停放和通行；（五）不在公共门厅、安全通道、电梯间、楼梯间、安全出口等公共区域堆放杂物、停放车辆；（六）不私拉电线为电动汽车、电动自行车和电动三轮车等电动交通工具充电；（七）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_5defb0597a9a_5 : Rule :=
  ⟨"公民应当参与住宅小区文明建设，自觉遵守下列规定：", .joint, "爱护小区公共设施、公共绿地", "在进行装修装饰作业或者开展文化、娱乐、健身等活动时，不干扰其他居民正常生活", ["文明饲养宠物，按照有关规定采取必要的安全、卫生措施，不影响、伤害其他居民，不污染环境",
   "不在公共区域擅自设置地桩、地锁或者其他障碍物阻碍车辆停放和通行",
   "不在公共门厅、安全通道、电梯间、楼梯间、安全出口等公共区域堆放杂物、停放车辆",
   "不私拉电线为电动汽车、电动自行车和电动三轮车等电动交通工具充电",
   "法律、法规的其他规定"]⟩
theorem rule_5defb0597a9a_5 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5defb0597a9a_5 s xs = hit check_5defb0597a9a_5.mode ↔
      s = .yes ∧ xs.length = count check_5defb0597a9a_5 ∧ witness check_5defb0597a9a_5.mode ∈ xs :=
  hit_iff check_5defb0597a9a_5 s xs
example : tests check_5defb0597a9a_5 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
