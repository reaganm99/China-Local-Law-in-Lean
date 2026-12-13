import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第三十九条（节选）　市人民代表大会及其常务委员会制定的法规，有以下情形之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_d5f91d80b5c7_39 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，有以下情形之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：", .trigger, "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_d5f91d80b5c7_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d5f91d80b5c7_39 s xs = hit check_d5f91d80b5c7_39.mode ↔
      s = .yes ∧ xs.length = count check_d5f91d80b5c7_39 ∧ witness check_d5f91d80b5c7_39.mode ∈ xs :=
  hit_iff check_d5f91d80b5c7_39 s xs
example : tests check_d5f91d80b5c7_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第十八条（节选）　公民应当培育、传承和弘扬良好家风，遵守下列规定：（一）尊敬长辈，赡养老人；（二）夫妻和睦，平等相待；（三）关爱未成年人健康成长，教育和约束未成年人遵守文明行为规范，培育文明行为习惯；（四）家庭成员之间互相扶持；（五）其他家庭文明行为规范。
逐项履行和适用性核对
-/
def check_bc072e6bf9dd_18 : Rule :=
  ⟨"公民应当培育、传承和弘扬良好家风，遵守下列规定：", .joint, "尊敬长辈，赡养老人", "夫妻和睦，平等相待", ["关爱未成年人健康成长，教育和约束未成年人遵守文明行为规范，培育文明行为习惯",
   "家庭成员之间互相扶持",
   "其他家庭文明行为规范"]⟩
theorem rule_bc072e6bf9dd_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bc072e6bf9dd_18 s xs = hit check_bc072e6bf9dd_18.mode ↔
      s = .yes ∧ xs.length = count check_bc072e6bf9dd_18 ∧ witness check_bc072e6bf9dd_18.mode ∈ xs :=
  hit_iff check_bc072e6bf9dd_18 s xs
example : tests check_bc072e6bf9dd_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第二十条（节选）　经营者应当依法经营、诚实守信、公平竞争，遵守下列规定：（一）礼貌待客；（二）明码标价；（三）不得强制交易；（四）不得作虚假或者引人误解的宣传；（五）不得销售假冒伪劣商品和侵权商品；（六）不得恶意竞争；（七）不得组织、参加传销活动；（八）不得违反规定摆摊设点、占道经营、店外经营；（九）不得使用高音喇叭或者采用其他发出高噪声的方法从事经营活动；（十）不得损毁经营场所前的城市绿化树木和设施，及时清理经营活动产生的垃圾和杂物；（十一）不得未经同意收集、使用消费者个人信息，不得泄露消费者个人信息；（十二）其他文明经营行为规范。
逐项履行和适用性核对
-/
def check_bc072e6bf9dd_20 : Rule :=
  ⟨"经营者应当依法经营、诚实守信、公平竞争，遵守下列规定：", .joint, "礼貌待客", "明码标价", ["不得强制交易",
   "不得作虚假或者引人误解的宣传",
   "不得销售假冒伪劣商品和侵权商品",
   "不得恶意竞争",
   "不得组织、参加传销活动",
   "不得违反规定摆摊设点、占道经营、店外经营",
   "不得使用高音喇叭或者采用其他发出高噪声的方法从事经营活动",
   "不得损毁经营场所前的城市绿化树木和设施，及时清理经营活动产生的垃圾和杂物",
   "不得未经同意收集、使用消费者个人信息，不得泄露消费者个人信息",
   "其他文明经营行为规范"]⟩
theorem rule_bc072e6bf9dd_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bc072e6bf9dd_20 s xs = hit check_bc072e6bf9dd_20.mode ↔
      s = .yes ∧ xs.length = count check_bc072e6bf9dd_20 ∧ witness check_bc072e6bf9dd_20.mode ∈ xs :=
  hit_iff check_bc072e6bf9dd_20 s xs
example : tests check_bc072e6bf9dd_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第二十一条（节选）　公民应当文明旅游，遵守下列规定：（一）尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌；（二）服从景区引导和管理，爱护景区公共设施；（三）爱护文物古迹以及其他重要历史文化遗产，不得刻划、涂污或者以其他方式故意损坏文物、名胜古迹；（四）在设有英雄烈士纪念设施等的庄严肃穆的景区内，不得嬉戏打闹，不得实施有损景区氛围的行为；（五）保护英雄烈士纪念设施，不得实施歪曲、丑化、亵渎、否定英雄烈士形象和事迹的行为；（六）其他文明旅游行为规范。
逐项履行和适用性核对
-/
def check_bc072e6bf9dd_21 : Rule :=
  ⟨"公民应当文明旅游，遵守下列规定：", .joint, "尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌", "服从景区引导和管理，爱护景区公共设施", ["爱护文物古迹以及其他重要历史文化遗产，不得刻划、涂污或者以其他方式故意损坏文物、名胜古迹",
   "在设有英雄烈士纪念设施等的庄严肃穆的景区内，不得嬉戏打闹，不得实施有损景区氛围的行为",
   "保护英雄烈士纪念设施，不得实施歪曲、丑化、亵渎、否定英雄烈士形象和事迹的行为",
   "其他文明旅游行为规范"]⟩
theorem rule_bc072e6bf9dd_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bc072e6bf9dd_21 s xs = hit check_bc072e6bf9dd_21.mode ↔
      s = .yes ∧ xs.length = count check_bc072e6bf9dd_21 ∧ witness check_bc072e6bf9dd_21.mode ∈ xs :=
  hit_iff check_bc072e6bf9dd_21 s xs
example : tests check_bc072e6bf9dd_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第二十三条（节选）　公民应当维护网络文明，遵守下列规定：（一）以发帖、跟帖、转发、评论等方式参与网络活动时，文明互动，理性表达；（二）尊重他人隐私，不得泄露他人信息；（三）抵制网络谣言和不良信息，不造谣、不信谣、不传谣；（四）其他维护网络文明行为规范。
逐项履行和适用性核对
-/
def check_bc072e6bf9dd_23 : Rule :=
  ⟨"公民应当维护网络文明，遵守下列规定：", .joint, "以发帖、跟帖、转发、评论等方式参与网络活动时，文明互动，理性表达", "尊重他人隐私，不得泄露他人信息", ["抵制网络谣言和不良信息，不造谣、不信谣、不传谣",
   "其他维护网络文明行为规范"]⟩
theorem rule_bc072e6bf9dd_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bc072e6bf9dd_23 s xs = hit check_bc072e6bf9dd_23.mode ↔
      s = .yes ∧ xs.length = count check_bc072e6bf9dd_23 ∧ witness check_bc072e6bf9dd_23.mode ∈ xs :=
  hit_iff check_bc072e6bf9dd_23 s xs
example : tests check_bc072e6bf9dd_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第十七条（节选）　在用机动车所有人应当遵守下列规定:（一）按照规定对机动车进行排气污染定期检验；（二）不得拆除、更改、闲置、租借机动车排气污染控制装置；（三）不得更改、破坏机动车车载排放诊断系统；（四）法律、法规规定的其他事项。
逐项履行和适用性核对
-/
def check_5b4100ec8d2b_17 : Rule :=
  ⟨"在用机动车所有人应当遵守下列规定:", .joint, "按照规定对机动车进行排气污染定期检验", "不得拆除、更改、闲置、租借机动车排气污染控制装置", ["不得更改、破坏机动车车载排放诊断系统",
   "法律、法规规定的其他事项"]⟩
theorem rule_5b4100ec8d2b_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5b4100ec8d2b_17 s xs = hit check_5b4100ec8d2b_17.mode ↔
      s = .yes ∧ xs.length = count check_5b4100ec8d2b_17 ∧ witness check_5b4100ec8d2b_17.mode ∈ xs :=
  hit_iff check_5b4100ec8d2b_17 s xs
example : tests check_5b4100ec8d2b_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
