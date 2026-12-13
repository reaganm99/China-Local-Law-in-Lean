import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第九条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）在公共场所着装得体，言行举止文明，不大声喧哗，控制手机等电子设备音量；（二）购买商品和等待服务时，有序排队，不拥挤、不加塞，必要时保持一米距离；（三）乘用电梯时文明礼让、有序乘梯；（四）不从建筑物、构筑物、车辆内向外抛撒物品；（五）文明开展室外文体娱乐活动，合理使用场地及设施、设备，不影响他人工作、生活；（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_8f3d0a0a6e65_9 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定：", .joint, "在公共场所着装得体，言行举止文明，不大声喧哗，控制手机等电子设备音量", "购买商品和等待服务时，有序排队，不拥挤、不加塞，必要时保持一米距离", ["乘用电梯时文明礼让、有序乘梯",
   "不从建筑物、构筑物、车辆内向外抛撒物品",
   "文明开展室外文体娱乐活动，合理使用场地及设施、设备，不影响他人工作、生活",
   "法律、法规的其他规定"]⟩
theorem rule_8f3d0a0a6e65_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8f3d0a0a6e65_9 s xs = hit check_8f3d0a0a6e65_9.mode ↔
      s = .yes ∧ xs.length = count check_8f3d0a0a6e65_9 ∧ witness check_8f3d0a0a6e65_9.mode ∈ xs :=
  hit_iff check_8f3d0a0a6e65_9 s xs
example : tests check_8f3d0a0a6e65_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第十三条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）遵守旅游管理规范，尊重当地风俗习惯、文化传统；（二）爱护文物古迹、古树名木及其他重要历史文化遗产，不喷涂、刻画、粘贴、攀爬，不违反规定拍摄、触摸；（三）服从景区、景点工作人员引导和管理，爱护景区公共设施，不从事危及人身财产安全的活动；（四）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_8f3d0a0a6e65_13 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "遵守旅游管理规范，尊重当地风俗习惯、文化传统", "爱护文物古迹、古树名木及其他重要历史文化遗产，不喷涂、刻画、粘贴、攀爬，不违反规定拍摄、触摸", ["服从景区、景点工作人员引导和管理，爱护景区公共设施，不从事危及人身财产安全的活动",
   "法律、法规的其他规定"]⟩
theorem rule_8f3d0a0a6e65_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8f3d0a0a6e65_13 s xs = hit check_8f3d0a0a6e65_13.mode ↔
      s = .yes ∧ xs.length = count check_8f3d0a0a6e65_13 ∧ witness check_8f3d0a0a6e65_13.mode ∈ xs :=
  hit_iff check_8f3d0a0a6e65_13 s xs
example : tests check_8f3d0a0a6e65_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第十四条（节选）　公民应当文明观赏，自觉遵守下列规定：（一）在图书馆、文化馆、博物馆、美术馆、科技馆、纪念馆、影剧院、体育场（馆）、公园、游园等公共场所遵守礼仪，服从管理，有序出入；（二）观看体育比赛、文艺演出时尊重运动员、教练员、裁判员、演职人员和其他观众，文明观看，文明喝彩；（三）爱护公共场所设施、设备、展品，遵守拍照、录音、录像等规定，离开时随身带走垃圾；（四）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_8f3d0a0a6e65_14 : Rule :=
  ⟨"公民应当文明观赏，自觉遵守下列规定：", .joint, "在图书馆、文化馆、博物馆、美术馆、科技馆、纪念馆、影剧院、体育场（馆）、公园、游园等公共场所遵守礼仪，服从管理，有序出入", "观看体育比赛、文艺演出时尊重运动员、教练员、裁判员、演职人员和其他观众，文明观看，文明喝彩", ["爱护公共场所设施、设备、展品，遵守拍照、录音、录像等规定，离开时随身带走垃圾",
   "法律、法规的其他规定"]⟩
theorem rule_8f3d0a0a6e65_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8f3d0a0a6e65_14 s xs = hit check_8f3d0a0a6e65_14.mode ↔
      s = .yes ∧ xs.length = count check_8f3d0a0a6e65_14 ∧ witness check_8f3d0a0a6e65_14.mode ∈ xs :=
  hit_iff check_8f3d0a0a6e65_14 s xs
example : tests check_8f3d0a0a6e65_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第十九条（节选）　商品经营者、服务提供者应当依法经营、诚实守信、公平竞争、文明服务，遵守下列规定:（一）不欺诈、诱骗、误导或者强迫消费；（二）不违反规定摆摊设点、占道经营；（三）不使用高音喇叭或者采用其他发出高噪声的方式从事经营活动；（四）不违反规定排放油烟，不乱倒餐厨垃圾；（五）不损坏城市绿化植物和设施，及时清理经营活动产生的垃圾和杂物；（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_8f3d0a0a6e65_19 : Rule :=
  ⟨"商品经营者、服务提供者应当依法经营、诚实守信、公平竞争、文明服务，遵守下列规定:", .joint, "不欺诈、诱骗、误导或者强迫消费", "不违反规定摆摊设点、占道经营", ["不使用高音喇叭或者采用其他发出高噪声的方式从事经营活动",
   "不违反规定排放油烟，不乱倒餐厨垃圾",
   "不损坏城市绿化植物和设施，及时清理经营活动产生的垃圾和杂物",
   "法律、法规的其他规定"]⟩
theorem rule_8f3d0a0a6e65_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8f3d0a0a6e65_19 s xs = hit check_8f3d0a0a6e65_19.mode ↔
      s = .yes ∧ xs.length = count check_8f3d0a0a6e65_19 ∧ witness check_8f3d0a0a6e65_19.mode ∈ xs :=
  hit_iff check_8f3d0a0a6e65_19 s xs
example : tests check_8f3d0a0a6e65_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第十条（节选）　电梯制造单位应当对电梯安全性能负责，并遵守下列规定：（一）提供电梯安全运行必需的技术指导和服务，协助排除电梯故障；（二）对电梯安全运行和维护保养情况进行跟踪调查和了解，对存在的问题提出改进建议；（三）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止制造、主动召回，及时告知电梯使用单位，并向特种设备安全监督主管部门报告；（四）不得设置影响电梯安全运行的技术障碍；（五）法律、法规和安全技术规范的其他规定。
逐项履行和适用性核对
-/
def check_21708708c562_10 : Rule :=
  ⟨"电梯制造单位应当对电梯安全性能负责，并遵守下列规定：", .joint, "提供电梯安全运行必需的技术指导和服务，协助排除电梯故障", "对电梯安全运行和维护保养情况进行跟踪调查和了解，对存在的问题提出改进建议", ["因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止制造、主动召回，及时告知电梯使用单位，并向特种设备安全监督主管部门报告",
   "不得设置影响电梯安全运行的技术障碍",
   "法律、法规和安全技术规范的其他规定"]⟩
theorem rule_21708708c562_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_21708708c562_10 s xs = hit check_21708708c562_10.mode ↔
      s = .yes ∧ xs.length = count check_21708708c562_10 ∧ witness check_21708708c562_10.mode ∈ xs :=
  hit_iff check_21708708c562_10 s xs
example : tests check_21708708c562_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
