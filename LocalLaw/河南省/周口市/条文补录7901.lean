import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第十二条（节选）　公民应当参与文明社区建设，遵守下列规定：（一）开展室内装修或者娱乐、体育锻炼等活动时，采取有效措施，避免干扰周边居民正常生活；（二）不违法搭建建筑物、构筑物，不私拉乱扯电线，不乱停乱放车辆；（三）不在公共绿地、楼道、楼顶等社区公共空间堆放物品、饲养动物、私自种植、悬挂私人物品、晾晒衣物等；（四）不从建筑物中抛掷物品；（五）不参加邪教组织，不参与色情、赌博、封建迷信等活动；（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_eb4b1286092b_12 : Rule :=
  ⟨"公民应当参与文明社区建设，遵守下列规定：", .joint, "开展室内装修或者娱乐、体育锻炼等活动时，采取有效措施，避免干扰周边居民正常生活", "不违法搭建建筑物、构筑物，不私拉乱扯电线，不乱停乱放车辆", ["不在公共绿地、楼道、楼顶等社区公共空间堆放物品、饲养动物、私自种植、悬挂私人物品、晾晒衣物等",
   "不从建筑物中抛掷物品",
   "不参加邪教组织，不参与色情、赌博、封建迷信等活动",
   "法律、法规的其他规定"]⟩
theorem rule_eb4b1286092b_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eb4b1286092b_12 s xs = hit check_eb4b1286092b_12.mode ↔
      s = .yes ∧ xs.length = count check_eb4b1286092b_12 ∧ witness check_eb4b1286092b_12.mode ∈ xs :=
  hit_iff check_eb4b1286092b_12 s xs
example : tests check_eb4b1286092b_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第十四条（节选）　公民应当文明旅游，遵守下列规定：（一）尊重当地文化传统、民族习俗和宗教信仰；（二）服从景区景点管理，爱护景区景点公共设施；（三）不损害名胜古迹、珍贵文物、古树名木及其他重要历史文化遗产，不刻画，不涂污，不攀爬，不违反规定拍照、摄像、触摸；（四）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_eb4b1286092b_14 : Rule :=
  ⟨"公民应当文明旅游，遵守下列规定：", .joint, "尊重当地文化传统、民族习俗和宗教信仰", "服从景区景点管理，爱护景区景点公共设施", ["不损害名胜古迹、珍贵文物、古树名木及其他重要历史文化遗产，不刻画，不涂污，不攀爬，不违反规定拍照、摄像、触摸",
   "法律、法规的其他规定"]⟩
theorem rule_eb4b1286092b_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eb4b1286092b_14 s xs = hit check_eb4b1286092b_14.mode ↔
      s = .yes ∧ xs.length = count check_eb4b1286092b_14 ∧ witness check_eb4b1286092b_14.mode ∈ xs :=
  hit_iff check_eb4b1286092b_14 s xs
example : tests check_eb4b1286092b_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第十六条（节选）　商品经营者、服务提供者应当依法经营，文明服务，遵守下列规定：（一）不违反规定摆摊设点、占道经营；（二）不使用高音喇叭或者采用其他发出高噪声的方法从事经营活动；（三）不违反规定排放油烟，不乱倒餐厨垃圾；（四）不损毁经营场所前的城市绿化树木和设施，及时清理经营活动产生的垃圾和杂物；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_eb4b1286092b_16 : Rule :=
  ⟨"商品经营者、服务提供者应当依法经营，文明服务，遵守下列规定：", .joint, "不违反规定摆摊设点、占道经营", "不使用高音喇叭或者采用其他发出高噪声的方法从事经营活动", ["不违反规定排放油烟，不乱倒餐厨垃圾",
   "不损毁经营场所前的城市绿化树木和设施，及时清理经营活动产生的垃圾和杂物",
   "法律、法规的其他规定"]⟩
theorem rule_eb4b1286092b_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eb4b1286092b_16 s xs = hit check_eb4b1286092b_16.mode ↔
      s = .yes ∧ xs.length = count check_eb4b1286092b_16 ∧ witness check_eb4b1286092b_16.mode ∈ xs :=
  hit_iff check_eb4b1286092b_16 s xs
example : tests check_eb4b1286092b_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第十七条（节选）　电梯有下列情形之一的，不得移装:（一）经过非法改造、修理的；（二）技术资料不齐全且无法提供的;（三）经检验不合格的；（四）法律、法规以及安全技术规范和相关标准等规定的其他情形。
择一事由和适用性核对
-/
def check_088736a29cc9_17 : Rule :=
  ⟨"电梯有下列情形之一的，不得移装:", .trigger, "经过非法改造、修理的", "技术资料不齐全且无法提供的", ["经检验不合格的",
   "法律、法规以及安全技术规范和相关标准等规定的其他情形"]⟩
theorem rule_088736a29cc9_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_088736a29cc9_17 s xs = hit check_088736a29cc9_17.mode ↔
      s = .yes ∧ xs.length = count check_088736a29cc9_17 ∧ witness check_088736a29cc9_17.mode ∈ xs :=
  hit_iff check_088736a29cc9_17 s xs
example : tests check_088736a29cc9_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
