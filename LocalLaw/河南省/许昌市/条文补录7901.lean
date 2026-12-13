import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第二十五条（节选）　禁止下列损害城市绿化及其设施的行为：（一）擅自采摘花果枝叶、采收种条、采挖根苗等损害绿化的；（二）攀爬树木，在树木上擅自悬挂物品、架设电线，或者捆绑铁丝，包裹树木，硬化树穴，剥损树皮，钉钉、刻划等损害城市树木的；（三）践踏花草，将非作业车辆驶入绿地或者在绿地内停放的；（四）在绿地内挖坑取土、堆放杂物、动用明火、种菜、养殖、放牧等危害行为的；（五）损毁绿篱、花卉、草坪的；（六）损毁绿地内园林小品以及其他园林绿化设施的；（七）在绿地内葬坟或者擅自设置营业摊点、搭建建（构）筑物的；（八）在树旁或者绿地内倾倒热水、油污等妨碍树木生长的物质的；（九）法律、法规规定的其他行为。
逐项禁止与行为发生核对
-/
def check_a4212af67cb9_25 : Rule :=
  ⟨"禁止下列损害城市绿化及其设施的行为：", .ban, "擅自采摘花果枝叶、采收种条、采挖根苗等损害绿化的", "攀爬树木，在树木上擅自悬挂物品、架设电线，或者捆绑铁丝，包裹树木，硬化树穴，剥损树皮，钉钉、刻划等损害城市树木的", ["践踏花草，将非作业车辆驶入绿地或者在绿地内停放的",
   "在绿地内挖坑取土、堆放杂物、动用明火、种菜、养殖、放牧等危害行为的",
   "损毁绿篱、花卉、草坪的",
   "损毁绿地内园林小品以及其他园林绿化设施的",
   "在绿地内葬坟或者擅自设置营业摊点、搭建建（构）筑物的",
   "在树旁或者绿地内倾倒热水、油污等妨碍树木生长的物质的",
   "法律、法规规定的其他行为"]⟩
theorem rule_a4212af67cb9_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a4212af67cb9_25 s xs = hit check_a4212af67cb9_25.mode ↔
      s = .yes ∧ xs.length = count check_a4212af67cb9_25 ∧ witness check_a4212af67cb9_25.mode ∈ xs :=
  hit_iff check_a4212af67cb9_25 s xs
example : tests check_a4212af67cb9_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第十条（节选）　公民应当文明出行，遵守下列规定：（一）行人通过路口、横过道路时，不浏览、操作手持电子设备；（二）不在道路上使用滑板、旱冰鞋等滑行工具以及骑行平板车、平衡车等非交通工具；（三）电动自行车驾驶人员和乘坐人员佩戴安全头盔；（四）非机动车不得加装遮阳篷（伞）；（五）驾驶车辆通过积水、扬尘路段，减速慢行，防止溅污他人；（六）驾驶车辆行经人行横道时礼让行人，行人安全快速通过；（七）车辆未使用充电设施进行充电时，不得停放在充电专用停车位；（八）不将车辆持续停放在公共道路免费停车泊位超过三日；（九）法律、法规规定的其他情形。
逐项履行和适用性核对
-/
def check_f5baf8e9b95c_10 : Rule :=
  ⟨"公民应当文明出行，遵守下列规定：", .joint, "行人通过路口、横过道路时，不浏览、操作手持电子设备", "不在道路上使用滑板、旱冰鞋等滑行工具以及骑行平板车、平衡车等非交通工具", ["电动自行车驾驶人员和乘坐人员佩戴安全头盔",
   "非机动车不得加装遮阳篷（伞）",
   "驾驶车辆通过积水、扬尘路段，减速慢行，防止溅污他人",
   "驾驶车辆行经人行横道时礼让行人，行人安全快速通过",
   "车辆未使用充电设施进行充电时，不得停放在充电专用停车位",
   "不将车辆持续停放在公共道路免费停车泊位超过三日",
   "法律、法规规定的其他情形"]⟩
theorem rule_f5baf8e9b95c_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f5baf8e9b95c_10 s xs = hit check_f5baf8e9b95c_10.mode ↔
      s = .yes ∧ xs.length = count check_f5baf8e9b95c_10 ∧ witness check_f5baf8e9b95c_10.mode ∈ xs :=
  hit_iff check_f5baf8e9b95c_10 s xs
example : tests check_f5baf8e9b95c_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
