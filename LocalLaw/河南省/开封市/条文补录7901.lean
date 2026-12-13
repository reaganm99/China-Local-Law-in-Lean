import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第九条（节选）　公民应当维护城市公共形象，自觉遵守下列规定：（一）不乱扔垃圾，不随地吐痰、便溺，文明如厕，爱护公厕设施；（二）不践踏公共绿地，不违规移栽、攀折花木，不乱刻画树木；（三）在公共场所和乘坐公共交通工具时，衣着得体，举止文明，不赤膊裸背，不脱鞋晾脚，不争吵谩骂，不大声喧哗，不使用低俗语言；（四）不在禁止吸烟的场所吸烟，在非禁止吸烟的场所吸烟时合理避开他人；（五）在室内公共场所和公共交通工具内使用手机等电子设备时，不外放声音，接打电话时避免影响他人；（六）公共汽车、出租车、网约车等驾驶员文明待客、规范服务，不故意绕道行驶，不抢客、欺客、无故拒载；（七）不攀爬文物古迹，不借助开封城墙等文物的墙体打网球、篮球或者悬挂物品；（八）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_5f2e532f03ce_9 : Rule :=
  ⟨"公民应当维护城市公共形象，自觉遵守下列规定：", .joint, "不乱扔垃圾，不随地吐痰、便溺，文明如厕，爱护公厕设施", "不践踏公共绿地，不违规移栽、攀折花木，不乱刻画树木", ["在公共场所和乘坐公共交通工具时，衣着得体，举止文明，不赤膊裸背，不脱鞋晾脚，不争吵谩骂，不大声喧哗，不使用低俗语言",
   "不在禁止吸烟的场所吸烟，在非禁止吸烟的场所吸烟时合理避开他人",
   "在室内公共场所和公共交通工具内使用手机等电子设备时，不外放声音，接打电话时避免影响他人",
   "公共汽车、出租车、网约车等驾驶员文明待客、规范服务，不故意绕道行驶，不抢客、欺客、无故拒载",
   "不攀爬文物古迹，不借助开封城墙等文物的墙体打网球、篮球或者悬挂物品",
   "法律、法规的其他规定"]⟩
theorem rule_5f2e532f03ce_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5f2e532f03ce_9 s xs = hit check_5f2e532f03ce_9.mode ↔
      s = .yes ∧ xs.length = count check_5f2e532f03ce_9 ∧ witness check_5f2e532f03ce_9.mode ∈ xs :=
  hit_iff check_5f2e532f03ce_9 s xs
example : tests check_5f2e532f03ce_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第十条（节选）　公民应当参与乡村文明建设，自觉遵守下列规定：（一）爱护乡村文化、娱乐、体育等公共设施；（二）邻里之间和睦共处、互相帮助，尊老爱幼，关爱留守儿童和空巢老人；（三）抵制大操大办、铺张浪费、高价彩礼、厚葬薄养等不良风气，反对迷信、赌博等不良行为；（四）维护村容村貌，保持庭院以及房前屋后整洁美观，不随意堆放垃圾、土石、柴草等杂物；（五）文明祭祀，预防火灾，不破坏周边生态环境；（六）保护传统村落、传统民居等人文和自然资源；（七）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_5f2e532f03ce_10 : Rule :=
  ⟨"公民应当参与乡村文明建设，自觉遵守下列规定：", .joint, "爱护乡村文化、娱乐、体育等公共设施", "邻里之间和睦共处、互相帮助，尊老爱幼，关爱留守儿童和空巢老人", ["抵制大操大办、铺张浪费、高价彩礼、厚葬薄养等不良风气，反对迷信、赌博等不良行为",
   "维护村容村貌，保持庭院以及房前屋后整洁美观，不随意堆放垃圾、土石、柴草等杂物",
   "文明祭祀，预防火灾，不破坏周边生态环境",
   "保护传统村落、传统民居等人文和自然资源",
   "法律、法规的其他规定"]⟩
theorem rule_5f2e532f03ce_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5f2e532f03ce_10 s xs = hit check_5f2e532f03ce_10.mode ↔
      s = .yes ∧ xs.length = count check_5f2e532f03ce_10 ∧ witness check_5f2e532f03ce_10.mode ∈ xs :=
  hit_iff check_5f2e532f03ce_10 s xs
example : tests check_5f2e532f03ce_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第十五条（节选）　商品经营者、服务提供者应当文明经营，自觉遵守下列规定：（一）不欺诈、诱骗、误导消费者，不虚假宣传，不强迫消费；（二）不违规摆摊设点、占道经营；（三）不使用高音喇叭或者采用其他发出高噪声的方式从事经营活动；（四）不违规排放油烟，不乱倒餐厨废物；（五）及时清理经营活动产生的垃圾和杂物；（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_5f2e532f03ce_15 : Rule :=
  ⟨"商品经营者、服务提供者应当文明经营，自觉遵守下列规定：", .joint, "不欺诈、诱骗、误导消费者，不虚假宣传，不强迫消费", "不违规摆摊设点、占道经营", ["不使用高音喇叭或者采用其他发出高噪声的方式从事经营活动",
   "不违规排放油烟，不乱倒餐厨废物",
   "及时清理经营活动产生的垃圾和杂物",
   "法律、法规的其他规定"]⟩
theorem rule_5f2e532f03ce_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5f2e532f03ce_15 s xs = hit check_5f2e532f03ce_15.mode ↔
      s = .yes ∧ xs.length = count check_5f2e532f03ce_15 ∧ witness check_5f2e532f03ce_15.mode ∈ xs :=
  hit_iff check_5f2e532f03ce_15 s xs
example : tests check_5f2e532f03ce_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
