import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第四十七条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_644c50a64345_47 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_644c50a64345_47 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_644c50a64345_47 s xs = hit check_644c50a64345_47.mode ↔
      s = .yes ∧ xs.length = count check_644c50a64345_47 ∧ witness check_644c50a64345_47.mode ∈ xs :=
  hit_iff check_644c50a64345_47 s xs
example : tests check_644c50a64345_47 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第二十条（节选）　在海洋牧场海域内从事生产经营活动时，应当防止、减少环境污染和生态破坏，并遵守下列规定：（一）从事海水养殖的，应当科学确定养殖密度和养殖规模，合理投饵、投饲、投药，防止造成海洋环境污染；（二）从事渔业捕捞的，应当遵守渔具准入、捕捞限额等管理规定，保持鱼类种群、资源平衡；（三）从事垂钓、体验式捕捞等休闲经营活动的，应当采取合法的方式，防止破坏渔业资源和生态环境；（四）法律、法规规定的其他要求。
逐项履行和适用性核对
-/
def check_ffb29b320ede_20 : Rule :=
  ⟨"在海洋牧场海域内从事生产经营活动时，应当防止、减少环境污染和生态破坏，并遵守下列规定：", .joint, "从事海水养殖的，应当科学确定养殖密度和养殖规模，合理投饵、投饲、投药，防止造成海洋环境污染", "从事渔业捕捞的，应当遵守渔具准入、捕捞限额等管理规定，保持鱼类种群、资源平衡", ["从事垂钓、体验式捕捞等休闲经营活动的，应当采取合法的方式，防止破坏渔业资源和生态环境",
   "法律、法规规定的其他要求"]⟩
theorem rule_ffb29b320ede_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ffb29b320ede_20 s xs = hit check_ffb29b320ede_20.mode ↔
      s = .yes ∧ xs.length = count check_ffb29b320ede_20 ∧ witness check_ffb29b320ede_20.mode ∈ xs :=
  hit_iff check_ffb29b320ede_20 s xs
example : tests check_ffb29b320ede_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第三十六条（节选）　机动车在道路上行驶，应当遵守下列规定：（一）在设有主路、辅路的道路上，进、出主路的机动车不得妨碍相关车道内正常行驶的车辆通行；（二）通过有交通信号灯控制的交叉路口，先于本放行信号放行的车辆仍在路口的，应当让其先行；（三）通过有方向指示信号灯并设置待行区的交叉路口，应当按照信号灯指示依次进入待行区停车等候；（四）严禁在有路灯照明的城市道路或者有交通信号灯的路口使用远光灯;（五）严禁互相追逐、竞驶、竞技、驾驶表演等危害道路交通安全的行为；（六）通过学校、幼儿园门前应当减速慢行；（七）不得故意在交通流量大的主、次干道上缓慢行驶；（八）法律、法规规定的其他情形。
逐项履行和适用性核对
-/
def check_3b38080ff161_36 : Rule :=
  ⟨"机动车在道路上行驶，应当遵守下列规定：", .joint, "在设有主路、辅路的道路上，进、出主路的机动车不得妨碍相关车道内正常行驶的车辆通行", "通过有交通信号灯控制的交叉路口，先于本放行信号放行的车辆仍在路口的，应当让其先行", ["通过有方向指示信号灯并设置待行区的交叉路口，应当按照信号灯指示依次进入待行区停车等候",
   "严禁在有路灯照明的城市道路或者有交通信号灯的路口使用远光灯",
   "严禁互相追逐、竞驶、竞技、驾驶表演等危害道路交通安全的行为",
   "通过学校、幼儿园门前应当减速慢行",
   "不得故意在交通流量大的主、次干道上缓慢行驶",
   "法律、法规规定的其他情形"]⟩
theorem rule_3b38080ff161_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3b38080ff161_36 s xs = hit check_3b38080ff161_36.mode ↔
      s = .yes ∧ xs.length = count check_3b38080ff161_36 ∧ witness check_3b38080ff161_36.mode ∈ xs :=
  hit_iff check_3b38080ff161_36 s xs
example : tests check_3b38080ff161_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第三十九条（节选）　城市公交车辆进出停靠站应当遵守下列规定:（一）按照交通标线停靠，无交通标线的应当距离道路右侧边缘一米以内单排停靠，安全上下乘客后立即驶离；（二）暂时不能进入停靠站的，在最右侧机动车道单排等候进站；（三）不得在停靠站以外上下乘客；（四）驶离停靠站时，依次单排顺序行驶。
逐项履行和适用性核对
-/
def check_3b38080ff161_39 : Rule :=
  ⟨"城市公交车辆进出停靠站应当遵守下列规定:", .joint, "按照交通标线停靠，无交通标线的应当距离道路右侧边缘一米以内单排停靠，安全上下乘客后立即驶离", "暂时不能进入停靠站的，在最右侧机动车道单排等候进站", ["不得在停靠站以外上下乘客",
   "驶离停靠站时，依次单排顺序行驶"]⟩
theorem rule_3b38080ff161_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3b38080ff161_39 s xs = hit check_3b38080ff161_39.mode ↔
      s = .yes ∧ xs.length = count check_3b38080ff161_39 ∧ witness check_3b38080ff161_39.mode ∈ xs :=
  hit_iff check_3b38080ff161_39 s xs
example : tests check_3b38080ff161_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
