import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第六条（节选）　公民应当维护交通安全，遵守下列规定：（一）驾驶或者乘坐机动车时，不得向车外抛掷物品；（二）驾驶机动车、非机动车行经积水、扬尘路段时低速通行，行经交通路口、斑马线时礼让行人；（三）摩托车、电动车驾驶人及乘坐人佩戴安全头盔，不得逆向行驶、随意调头或者穿插变道；（四）行人按照交通信号快速通过斑马线，不得随意横穿道路或者跨越、倚坐道路隔离设施，不得在车道内拦车、兜售物品、散发宣传品、招揽生意、索要财物；（五）不得乱停乱放机动车和共享单车，影响行人和其他车辆正常通行；（六）不得在公共交通工具上辱骂、拉扯、殴打驾驶人员或者抢夺方向盘。
逐项履行和适用性核对
-/
def check_46b432d5a4a8_6 : Rule :=
  ⟨"公民应当维护交通安全，遵守下列规定：", .joint, "驾驶或者乘坐机动车时，不得向车外抛掷物品", "驾驶机动车、非机动车行经积水、扬尘路段时低速通行，行经交通路口、斑马线时礼让行人", ["摩托车、电动车驾驶人及乘坐人佩戴安全头盔，不得逆向行驶、随意调头或者穿插变道",
   "行人按照交通信号快速通过斑马线，不得随意横穿道路或者跨越、倚坐道路隔离设施，不得在车道内拦车、兜售物品、散发宣传品、招揽生意、索要财物",
   "不得乱停乱放机动车和共享单车，影响行人和其他车辆正常通行",
   "不得在公共交通工具上辱骂、拉扯、殴打驾驶人员或者抢夺方向盘"]⟩
theorem rule_46b432d5a4a8_6 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_46b432d5a4a8_6 s xs = hit check_46b432d5a4a8_6.mode ↔
      s = .yes ∧ xs.length = count check_46b432d5a4a8_6 ∧ witness check_46b432d5a4a8_6.mode ∈ xs :=
  hit_iff check_46b432d5a4a8_6 s xs
example : tests check_46b432d5a4a8_6 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第十条（节选）　公民应当维护旅游秩序，遵守下列规定：（一）旅游从业人员应当履行约定，不得擅自变更旅游行程，不得诱导、欺骗、强迫游客消费；（二）游客应当按规定购票，尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌；（三）游客应当爱护文物古迹、风景名胜、服务设施，不得涂写刻画和违规拍照摄像。
逐项履行和适用性核对
-/
def check_46b432d5a4a8_10 : Rule :=
  ⟨"公民应当维护旅游秩序，遵守下列规定：", .joint, "旅游从业人员应当履行约定，不得擅自变更旅游行程，不得诱导、欺骗、强迫游客消费", "游客应当按规定购票，尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌", ["游客应当爱护文物古迹、风景名胜、服务设施，不得涂写刻画和违规拍照摄像"]⟩
theorem rule_46b432d5a4a8_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_46b432d5a4a8_10 s xs = hit check_46b432d5a4a8_10.mode ↔
      s = .yes ∧ xs.length = count check_46b432d5a4a8_10 ∧ witness check_46b432d5a4a8_10.mode ∈ xs :=
  hit_iff check_46b432d5a4a8_10 s xs
example : tests check_46b432d5a4a8_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第十三条（节选）　经营者应当维护商业秩序，遵守下列规定：（一）诚实守信，明码实价，不得欺行霸市、强迫交易；（二）按照规定设置户外广告招牌；（三）固定场所经营者落实“门前五包”责任，不得以任何方式擅自占用门前公共停车位；（四）早（夜）市小商贩、流动商贩在规定范围内开展经营服务，按时退市收摊并即时清理经营中产生的垃圾；（五）餐饮服务经营者安装油烟净化设施，不得低空排放油烟或将油烟排入城市地下管道；（六）预付卡经营者、保健品经营者履行承诺，不得夸大宣传、虚假宣传，不得诱导、欺骗消费者。
逐项履行和适用性核对
-/
def check_46b432d5a4a8_13 : Rule :=
  ⟨"经营者应当维护商业秩序，遵守下列规定：", .joint, "诚实守信，明码实价，不得欺行霸市、强迫交易", "按照规定设置户外广告招牌", ["固定场所经营者落实“门前五包”责任，不得以任何方式擅自占用门前公共停车位",
   "早（夜）市小商贩、流动商贩在规定范围内开展经营服务，按时退市收摊并即时清理经营中产生的垃圾",
   "餐饮服务经营者安装油烟净化设施，不得低空排放油烟或将油烟排入城市地下管道",
   "预付卡经营者、保健品经营者履行承诺，不得夸大宣传、虚假宣传，不得诱导、欺骗消费者"]⟩
theorem rule_46b432d5a4a8_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_46b432d5a4a8_13 s xs = hit check_46b432d5a4a8_13.mode ↔
      s = .yes ∧ xs.length = count check_46b432d5a4a8_13 ∧ witness check_46b432d5a4a8_13.mode ∈ xs :=
  hit_iff check_46b432d5a4a8_13 s xs
example : tests check_46b432d5a4a8_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
