import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第十条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌；（二）爱护文物古迹、风景名胜、古树名木及其他重要历史文化遗产，爱护景区公共设施，不得刻画、涂污、攀爬、踩踏；（三）遵守爱国主义教育基地参观礼仪规范，爱护英雄烈士纪念设施，不得有损害纪念英雄烈士环境和氛围的行为；（四）遵守景区景点秩序，服从引导和管理，不得有危及他人以及自身人身财产安全的行为；（五）诚信经营，礼貌待客，客观介绍张掖历史文化、风土人情、自然景观，不得虚假宣传、低俗营销；（六）其他文明旅游的行为规范。
逐项履行和适用性核对
-/
def check_f91168fe104d_10 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌", "爱护文物古迹、风景名胜、古树名木及其他重要历史文化遗产，爱护景区公共设施，不得刻画、涂污、攀爬、踩踏", ["遵守爱国主义教育基地参观礼仪规范，爱护英雄烈士纪念设施，不得有损害纪念英雄烈士环境和氛围的行为",
   "遵守景区景点秩序，服从引导和管理，不得有危及他人以及自身人身财产安全的行为",
   "诚信经营，礼貌待客，客观介绍张掖历史文化、风土人情、自然景观，不得虚假宣传、低俗营销",
   "其他文明旅游的行为规范"]⟩
theorem rule_f91168fe104d_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f91168fe104d_10 s xs = hit check_f91168fe104d_10.mode ↔
      s = .yes ∧ xs.length = count check_f91168fe104d_10 ∧ witness check_f91168fe104d_10.mode ∈ xs :=
  hit_iff check_f91168fe104d_10 s xs
example : tests check_f91168fe104d_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第十一条（节选）　公民应当维护社区文明，自觉遵守下列规定：（一）合理使用共有区域，不得在建筑物的阳台外、窗外、屋顶、平台、走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全的物品，不得私自占用绿地、空地、空间；（二）不得违章搭建，不得抢占他人车位，不得擅自设置地桩、地锁等；（三）在室内进行装修装饰、安装维修作业或者进行娱乐、健身等活动时，采取有效措施，避免干扰他人正常生活；（四）不得在建筑物疏散通道、安全出口、楼梯间、单元门口、楼层楼道等公共区域停放电动车或者为其充电，不得使用载人电梯搭载电动车；（五）其他维护社区文明的行为规范。
逐项履行和适用性核对
-/
def check_f91168fe104d_11 : Rule :=
  ⟨"公民应当维护社区文明，自觉遵守下列规定：", .joint, "合理使用共有区域，不得在建筑物的阳台外、窗外、屋顶、平台、走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全的物品，不得私自占用绿地、空地、空间", "不得违章搭建，不得抢占他人车位，不得擅自设置地桩、地锁等", ["在室内进行装修装饰、安装维修作业或者进行娱乐、健身等活动时，采取有效措施，避免干扰他人正常生活",
   "不得在建筑物疏散通道、安全出口、楼梯间、单元门口、楼层楼道等公共区域停放电动车或者为其充电，不得使用载人电梯搭载电动车",
   "其他维护社区文明的行为规范"]⟩
theorem rule_f91168fe104d_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f91168fe104d_11 s xs = hit check_f91168fe104d_11.mode ↔
      s = .yes ∧ xs.length = count check_f91168fe104d_11 ∧ witness check_f91168fe104d_11.mode ∈ xs :=
  hit_iff check_f91168fe104d_11 s xs
example : tests check_f91168fe104d_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《张掖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0410387b903a5
原文节选
第十三条（节选）　公民应当维护乡村文明，自觉遵守下列规定：（一）遵守村规民约，摒弃陈规陋习，推动移风易俗，助力乡村振兴；（二）文明节俭办理红白喜事，自觉抵制高价彩礼，提倡厚养薄葬、生态殡葬，反对大操大办和使用封建迷信用品等祭祀陋习；（三）保持室内院落、房前屋后整洁卫生，按规定圈养家禽家畜，保持养殖区卫生，不得影响周边生活环境；（四）不得参与赌博、封建迷信和其他低俗活动；（五）不得在公路上晾晒玉米等农作物、农产品或者堆放柴草、农家肥等杂物；（六）其他维护乡村文明的行为规范。
逐项履行和适用性核对
-/
def check_f91168fe104d_13 : Rule :=
  ⟨"公民应当维护乡村文明，自觉遵守下列规定：", .joint, "遵守村规民约，摒弃陈规陋习，推动移风易俗，助力乡村振兴", "文明节俭办理红白喜事，自觉抵制高价彩礼，提倡厚养薄葬、生态殡葬，反对大操大办和使用封建迷信用品等祭祀陋习", ["保持室内院落、房前屋后整洁卫生，按规定圈养家禽家畜，保持养殖区卫生，不得影响周边生活环境",
   "不得参与赌博、封建迷信和其他低俗活动",
   "不得在公路上晾晒玉米等农作物、农产品或者堆放柴草、农家肥等杂物",
   "其他维护乡村文明的行为规范"]⟩
theorem rule_f91168fe104d_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f91168fe104d_13 s xs = hit check_f91168fe104d_13.mode ↔
      s = .yes ∧ xs.length = count check_f91168fe104d_13 ∧ witness check_f91168fe104d_13.mode ∈ xs :=
  hit_iff check_f91168fe104d_13 s xs
example : tests check_f91168fe104d_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
