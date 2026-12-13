import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第十三条（节选）　公民应当文明出行，自觉遵守下列规定：（一）乘坐公共交通工具时，主动为老弱病残孕幼等有需要的人让座，不得抢座、霸座和强迫他人让座；（二）禁止在公共交通工具上辱骂、拉扯、殴打驾驶人员，不得抢夺方向盘、变速杆等操纵装置，或者以其他方式危害交通安全；（三）驾驶机动车不接打电话，不浏览电子设备，不违反规定使用远光灯、鸣笛；（四）驾驶机动车应当礼让行人，积水路段低速行驶，拥堵路段依次通行，不得强行超车、突然变道、急转急停；（五）开关车门不得妨碍其他车辆和行人通行；（六）驾驶和乘坐机动车不得向车外抛洒物品；（七）不得乱停乱放机动车、非机动车；（八）骑行非机动车不得闯红灯，不得进入机动车道、逆向行驶、扶身并行和追逐嬉戏；（九）电动自行车驾驶人及乘坐人应当佩戴安全头盔；（十）不得擅自在道路、广场等公共场地设置停车泊位、车位锁、隔离桩、栏杆以及其他影响通行的障碍物；（十一）行人不得闯红灯，不得乱穿马路和跨越道路隔离设施；（十二）不得在行车道内兜售、发放物品和乞讨。
逐项履行和适用性核对
-/
def check_72fe52c6eb0c_13 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定：", .joint, "乘坐公共交通工具时，主动为老弱病残孕幼等有需要的人让座，不得抢座、霸座和强迫他人让座", "禁止在公共交通工具上辱骂、拉扯、殴打驾驶人员，不得抢夺方向盘、变速杆等操纵装置，或者以其他方式危害交通安全", ["驾驶机动车不接打电话，不浏览电子设备，不违反规定使用远光灯、鸣笛",
   "驾驶机动车应当礼让行人，积水路段低速行驶，拥堵路段依次通行，不得强行超车、突然变道、急转急停",
   "开关车门不得妨碍其他车辆和行人通行",
   "驾驶和乘坐机动车不得向车外抛洒物品",
   "不得乱停乱放机动车、非机动车",
   "骑行非机动车不得闯红灯，不得进入机动车道、逆向行驶、扶身并行和追逐嬉戏",
   "电动自行车驾驶人及乘坐人应当佩戴安全头盔",
   "不得擅自在道路、广场等公共场地设置停车泊位、车位锁、隔离桩、栏杆以及其他影响通行的障碍物",
   "行人不得闯红灯，不得乱穿马路和跨越道路隔离设施",
   "不得在行车道内兜售、发放物品和乞讨"]⟩
theorem rule_72fe52c6eb0c_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_72fe52c6eb0c_13 s xs = hit check_72fe52c6eb0c_13.mode ↔
      s = .yes ∧ xs.length = count check_72fe52c6eb0c_13 ∧ witness check_72fe52c6eb0c_13.mode ∈ xs :=
  hit_iff check_72fe52c6eb0c_13 s xs
example : tests check_72fe52c6eb0c_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第十四条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）文明游园，不践踏草坪，不攀折花草树木；（二）爱护景区设施，服从景区管理；（三）爱护文物古迹、风景名胜、古树名木及其他重要历史文化遗产，不刻画，不涂污，不攀爬，不违反规定拍照、摄像、触摸；（四）尊重当地文化传统、民族习俗和宗教信仰。
逐项履行和适用性核对
-/
def check_72fe52c6eb0c_14 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "文明游园，不践踏草坪，不攀折花草树木", "爱护景区设施，服从景区管理", ["爱护文物古迹、风景名胜、古树名木及其他重要历史文化遗产，不刻画，不涂污，不攀爬，不违反规定拍照、摄像、触摸",
   "尊重当地文化传统、民族习俗和宗教信仰"]⟩
theorem rule_72fe52c6eb0c_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_72fe52c6eb0c_14 s xs = hit check_72fe52c6eb0c_14.mode ↔
      s = .yes ∧ xs.length = count check_72fe52c6eb0c_14 ∧ witness check_72fe52c6eb0c_14.mode ∈ xs :=
  hit_iff check_72fe52c6eb0c_14 s xs
example : tests check_72fe52c6eb0c_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
