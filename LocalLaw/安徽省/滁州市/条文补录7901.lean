import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第二十六条（节选）　市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_9138bc4f11fe_26 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：", .trigger, "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_9138bc4f11fe_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9138bc4f11fe_26 s xs = hit check_9138bc4f11fe_26.mode ↔
      s = .yes ∧ xs.length = count check_9138bc4f11fe_26 ∧ witness check_9138bc4f11fe_26.mode ∈ xs :=
  hit_iff check_9138bc4f11fe_26 s xs
example : tests check_9138bc4f11fe_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第十二条（节选）　滁州古城保护应当符合保护规划要求，实行整体保护，保持传统格局、历史风貌和空间尺度，并遵守下列规定：（一）保护古城与琅琊山的景观视线通廊，严格控制城市建设强度和建筑高度，传承和延续“环滁皆山”的历史文化景观；（二）保持历史街巷原有的肌理、空间结构及外观，保护合院式民居的传统院落空间，街巷重修时应当保持传统格局和历史风貌；（三）规范住户门牌、街巷路牌、街巷历史文化宣传标牌，设置店招、标志等设施应当符合要求，与景观、环境相协调；（四）保护、治理古河湖水系，恢复景观特色。
逐项履行和适用性核对
-/
def check_1ee4ce11d046_12 : Rule :=
  ⟨"滁州古城保护应当符合保护规划要求，实行整体保护，保持传统格局、历史风貌和空间尺度，并遵守下列规定：", .joint, "保护古城与琅琊山的景观视线通廊，严格控制城市建设强度和建筑高度，传承和延续“环滁皆山”的历史文化景观", "保持历史街巷原有的肌理、空间结构及外观，保护合院式民居的传统院落空间，街巷重修时应当保持传统格局和历史风貌", ["规范住户门牌、街巷路牌、街巷历史文化宣传标牌，设置店招、标志等设施应当符合要求，与景观、环境相协调",
   "保护、治理古河湖水系，恢复景观特色"]⟩
theorem rule_1ee4ce11d046_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1ee4ce11d046_12 s xs = hit check_1ee4ce11d046_12.mode ↔
      s = .yes ∧ xs.length = count check_1ee4ce11d046_12 ∧ witness check_1ee4ce11d046_12.mode ∈ xs :=
  hit_iff check_1ee4ce11d046_12 s xs
example : tests check_1ee4ce11d046_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第十七条（节选）　城市道路清扫及绿化保洁应当符合本地市容环境卫生作业质量标准，并符合下列扬尘污染防治要求：（一）城区主要道路实行机械化吸尘式清扫，其他道路逐步实行机械化吸尘式清扫，并及时清理道路两侧的泥土、泥浆及垃圾；（二）采用人工方式清扫的，应当采取洒水等防尘措施；（三）冲洗绿化带、行道树以及其他植物上附着的积尘，并实行错时作业；（四）在高温、干燥、静稳等容易产生扬尘污染的气象条件下，应当加大道路保洁力度，增加洒水及冲洗频次。
逐项履行和适用性核对
-/
def check_ad7f44e6dc70_17 : Rule :=
  ⟨"城市道路清扫及绿化保洁应当符合本地市容环境卫生作业质量标准，并符合下列扬尘污染防治要求：", .joint, "城区主要道路实行机械化吸尘式清扫，其他道路逐步实行机械化吸尘式清扫，并及时清理道路两侧的泥土、泥浆及垃圾", "采用人工方式清扫的，应当采取洒水等防尘措施", ["冲洗绿化带、行道树以及其他植物上附着的积尘，并实行错时作业",
   "在高温、干燥、静稳等容易产生扬尘污染的气象条件下，应当加大道路保洁力度，增加洒水及冲洗频次"]⟩
theorem rule_ad7f44e6dc70_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ad7f44e6dc70_17 s xs = hit check_ad7f44e6dc70_17.mode ↔
      s = .yes ∧ xs.length = count check_ad7f44e6dc70_17 ∧ witness check_ad7f44e6dc70_17.mode ∈ xs :=
  hit_iff check_ad7f44e6dc70_17 s xs
example : tests check_ad7f44e6dc70_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
