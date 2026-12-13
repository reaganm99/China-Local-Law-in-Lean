import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会通过的地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体界限、含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_cc8a510eee99_54 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体界限、含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_cc8a510eee99_54 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cc8a510eee99_54 s xs = hit check_cc8a510eee99_54.mode ↔
      s = .yes ∧ xs.length = count check_cc8a510eee99_54 ∧ witness check_cc8a510eee99_54.mode ∈ xs :=
  hit_iff check_cc8a510eee99_54 s xs
example : tests check_cc8a510eee99_54 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第十二条（节选）　公民应当遵守环境卫生管理规范，维护公共环境卫生，合理使用环境卫生设施，自觉遵守下列规定：（一）维护建（构）筑物、地面和其他公共设施的整洁，不在外墙、楼道和树木、电线杆、户外管线以及其他公共设施上擅自张贴、涂写、刻画、喷涂以及挂置宣传物品，不乱发广告、传单；（二）依法依规分类投放垃圾，不随地吐痰、便溺，不乱扔口香糖、塑料袋、果皮、纸屑、烟蒂等废弃物，不乱倒生活垃圾、污水；（三）保持公共厕所卫生，文明如厕，不无故占用无障碍卫生设施和母婴设施；（四）摆摊设点遵守市容和环境卫生管理有关规定；（五）牌匾、户外广告外观保持完好整洁，使用文字语言规范准确，内容真实、健康；（六）不随意在道路抛撒、焚烧丧葬祭奠物品；（七）其他公共环境卫生文明行为规范。
逐项履行和适用性核对
-/
def check_c340d8a07de7_12 : Rule :=
  ⟨"公民应当遵守环境卫生管理规范，维护公共环境卫生，合理使用环境卫生设施，自觉遵守下列规定：", .joint, "维护建（构）筑物、地面和其他公共设施的整洁，不在外墙、楼道和树木、电线杆、户外管线以及其他公共设施上擅自张贴、涂写、刻画、喷涂以及挂置宣传物品，不乱发广告、传单", "依法依规分类投放垃圾，不随地吐痰、便溺，不乱扔口香糖、塑料袋、果皮、纸屑、烟蒂等废弃物，不乱倒生活垃圾、污水", ["保持公共厕所卫生，文明如厕，不无故占用无障碍卫生设施和母婴设施",
   "摆摊设点遵守市容和环境卫生管理有关规定",
   "牌匾、户外广告外观保持完好整洁，使用文字语言规范准确，内容真实、健康",
   "不随意在道路抛撒、焚烧丧葬祭奠物品",
   "其他公共环境卫生文明行为规范"]⟩
theorem rule_c340d8a07de7_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c340d8a07de7_12 s xs = hit check_c340d8a07de7_12.mode ↔
      s = .yes ∧ xs.length = count check_c340d8a07de7_12 ∧ witness check_c340d8a07de7_12.mode ∈ xs :=
  hit_iff check_c340d8a07de7_12 s xs
example : tests check_c340d8a07de7_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第十六条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌；（二）遵守旅游场所管理规定，保护文物古迹、自然景观、旅游设施，不违规刻画、涂污、攀爬、采摘，不违规向动物投喂食物，维护旅游场所秩序和环境卫生；（三）爱护英雄烈士纪念设施，不在设有英雄烈士纪念设施的庄严肃穆景区内嬉戏打闹，不从事其他有损纪念英雄烈士环境和氛围的活动；（四）开展野外宿营、郊游踏青等户外活动，自行清理所产生的垃圾，不违规野外用火，不擅自进入未开放的区域；（五）遵守出国（境）旅游文明行为指南和当地法律法规，展现中华民族传统美德，维护国家荣誉和利益；（六）其他旅游文明行为规范。
逐项履行和适用性核对
-/
def check_c340d8a07de7_16 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "尊重当地风俗习惯、文化传统、宗教信仰和礼仪禁忌", "遵守旅游场所管理规定，保护文物古迹、自然景观、旅游设施，不违规刻画、涂污、攀爬、采摘，不违规向动物投喂食物，维护旅游场所秩序和环境卫生", ["爱护英雄烈士纪念设施，不在设有英雄烈士纪念设施的庄严肃穆景区内嬉戏打闹，不从事其他有损纪念英雄烈士环境和氛围的活动",
   "开展野外宿营、郊游踏青等户外活动，自行清理所产生的垃圾，不违规野外用火，不擅自进入未开放的区域",
   "遵守出国（境）旅游文明行为指南和当地法律法规，展现中华民族传统美德，维护国家荣誉和利益",
   "其他旅游文明行为规范"]⟩
theorem rule_c340d8a07de7_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c340d8a07de7_16 s xs = hit check_c340d8a07de7_16.mode ↔
      s = .yes ∧ xs.length = count check_c340d8a07de7_16 ∧ witness check_c340d8a07de7_16.mode ∈ xs :=
  hit_iff check_c340d8a07de7_16 s xs
example : tests check_c340d8a07de7_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第二十九条（节选）　业主委员会委员有下列情形之一的，经业主委员会三分之一以上委员或者持有百分之二十以上投票权数的业主提议，业主大会或者业主委员会根据业主大会的授权，可以决定是否终止其委员资格：（一）以书面方式提出辞职请求的；（二）利用委员身份谋取私利的；（三）侵害其他业主合法权益的；（四）没有正当理由，拒不履行委员职责或者业主义务的；（五）法律、法规、管理规约等规定的其他不宜担任委员会委员情形的。
择一事由和适用性核对
-/
def check_a896823fe225_29 : Rule :=
  ⟨"业主委员会委员有下列情形之一的，经业主委员会三分之一以上委员或者持有百分之二十以上投票权数的业主提议，业主大会或者业主委员会根据业主大会的授权，可以决定是否终止其委员资格：", .trigger, "以书面方式提出辞职请求的", "利用委员身份谋取私利的", ["侵害其他业主合法权益的",
   "没有正当理由，拒不履行委员职责或者业主义务的",
   "法律、法规、管理规约等规定的其他不宜担任委员会委员情形的"]⟩
theorem rule_a896823fe225_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a896823fe225_29 s xs = hit check_a896823fe225_29.mode ↔
      s = .yes ∧ xs.length = count check_a896823fe225_29 ∧ witness check_a896823fe225_29.mode ∈ xs :=
  hit_iff check_a896823fe225_29 s xs
example : tests check_a896823fe225_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
