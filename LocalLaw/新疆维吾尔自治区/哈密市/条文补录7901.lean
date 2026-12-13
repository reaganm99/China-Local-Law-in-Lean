import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第十四条（节选）　公民应当文明出行，自觉遵守下列规定：（一）驾驶机动车行经斑马线应当减速行驶，遇行人通行时停车礼让，行经没有交通信号的道路、交叉路口时，避让行人；（二）驾驶非机动车应当按照规定车道和交通信号指示灯通行，不得逆向行驶；（三）行人应当按照交通信号指示灯通行，不得乱穿马路、翻越护栏，通过路口或者横穿道路时，不得浏览手持电子设备、嬉闹；（四）机动车应当按照公共停车泊位标识方向停放，不得越线停放;（五）乘坐交通工具主动为老、弱、病、残、孕及携带婴幼儿的乘客让座，不得干扰驾驶人员安全驾驶。
逐项履行和适用性核对
-/
def check_6dfdd79723ff_14 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定：", .joint, "驾驶机动车行经斑马线应当减速行驶，遇行人通行时停车礼让，行经没有交通信号的道路、交叉路口时，避让行人", "驾驶非机动车应当按照规定车道和交通信号指示灯通行，不得逆向行驶", ["行人应当按照交通信号指示灯通行，不得乱穿马路、翻越护栏，通过路口或者横穿道路时，不得浏览手持电子设备、嬉闹",
   "机动车应当按照公共停车泊位标识方向停放，不得越线停放",
   "乘坐交通工具主动为老、弱、病、残、孕及携带婴幼儿的乘客让座，不得干扰驾驶人员安全驾驶"]⟩
theorem rule_6dfdd79723ff_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6dfdd79723ff_14 s xs = hit check_6dfdd79723ff_14.mode ↔
      s = .yes ∧ xs.length = count check_6dfdd79723ff_14 ∧ witness check_6dfdd79723ff_14.mode ∈ xs :=
  hit_iff check_6dfdd79723ff_14 s xs
example : tests check_6dfdd79723ff_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第十六条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统；（二）爱护文物古迹、风景名胜等旅游资源；（三）服从景区、景点工作人员引导和管理，遵守旅游管理规范。
逐项履行和适用性核对
-/
def check_6dfdd79723ff_16 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "尊重当地风俗习惯、文化传统", "爱护文物古迹、风景名胜等旅游资源", ["服从景区、景点工作人员引导和管理，遵守旅游管理规范"]⟩
theorem rule_6dfdd79723ff_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6dfdd79723ff_16 s xs = hit check_6dfdd79723ff_16.mode ↔
      s = .yes ∧ xs.length = count check_6dfdd79723ff_16 ∧ witness check_6dfdd79723ff_16.mode ∈ xs :=
  hit_iff check_6dfdd79723ff_16 s xs
example : tests check_6dfdd79723ff_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
