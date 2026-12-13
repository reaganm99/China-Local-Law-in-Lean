import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第二十六条（节选）　市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_abaac634bcf3_26 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：", .trigger, "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_abaac634bcf3_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_abaac634bcf3_26 s xs = hit check_abaac634bcf3_26.mode ↔
      s = .yes ∧ xs.length = count check_abaac634bcf3_26 ∧ witness check_abaac634bcf3_26.mode ∈ xs :=
  hit_iff check_abaac634bcf3_26 s xs
example : tests check_abaac634bcf3_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第十条（节选）　瓶装燃气经营企业充装瓶装燃气，应当依法取得气瓶充装许可证，并遵守下列规定：（一）为自有气瓶办理气瓶使用登记，气瓶应当具有本单位标识、安全警示标志等标志标识和监督电话，在充装检查合格的气瓶上牢固粘贴充装产品合格标签，在充装气瓶上标示警示标签；（二）建立本单位的气瓶充装信息平台，为所充装的气瓶建立电子档案，及时上传每只气瓶充装前后的检查情况、充装记录等信息；（三）法律、法规和特种设备安全技术规范以及相关标准所作的其他规定。
逐项履行和适用性核对
-/
def check_ad0bf28ba75d_10 : Rule :=
  ⟨"瓶装燃气经营企业充装瓶装燃气，应当依法取得气瓶充装许可证，并遵守下列规定：", .joint, "为自有气瓶办理气瓶使用登记，气瓶应当具有本单位标识、安全警示标志等标志标识和监督电话，在充装检查合格的气瓶上牢固粘贴充装产品合格标签，在充装气瓶上标示警示标签", "建立本单位的气瓶充装信息平台，为所充装的气瓶建立电子档案，及时上传每只气瓶充装前后的检查情况、充装记录等信息", ["法律、法规和特种设备安全技术规范以及相关标准所作的其他规定"]⟩
theorem rule_ad0bf28ba75d_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ad0bf28ba75d_10 s xs = hit check_ad0bf28ba75d_10.mode ↔
      s = .yes ∧ xs.length = count check_ad0bf28ba75d_10 ∧ witness check_ad0bf28ba75d_10.mode ∈ xs :=
  hit_iff check_ad0bf28ba75d_10 s xs
example : tests check_ad0bf28ba75d_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
