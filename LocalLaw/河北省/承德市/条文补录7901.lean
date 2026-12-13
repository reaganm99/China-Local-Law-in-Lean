import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第十条（节选）　公民应当文明出行，自觉遵守下列规定：（一）遵守文明出行行为规范和道路交通安全管理规定；（二）驾驶机动车应当主动礼让行人，夜间驾车正确使用远近光灯，不在禁鸣区域内鸣笛，不在禁停区域内停放车辆，不向车外抛洒物品；（三）驾驶非机动车按照规定路线行驶，不超速，不逆行，不闯红灯；（四）行人应当在人行道内行走，横过道路时走过街设施或人行横道，不跨越交通隔离设施；（五）乘坐公共交通工具，应当主动为老、弱、病、残、孕等特殊乘客让座，不多占用座位，不干扰驾驶人员安全驾驶；（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_f63ef00251ed_10 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定：", .joint, "遵守文明出行行为规范和道路交通安全管理规定", "驾驶机动车应当主动礼让行人，夜间驾车正确使用远近光灯，不在禁鸣区域内鸣笛，不在禁停区域内停放车辆，不向车外抛洒物品", ["驾驶非机动车按照规定路线行驶，不超速，不逆行，不闯红灯",
   "行人应当在人行道内行走，横过道路时走过街设施或人行横道，不跨越交通隔离设施",
   "乘坐公共交通工具，应当主动为老、弱、病、残、孕等特殊乘客让座，不多占用座位，不干扰驾驶人员安全驾驶",
   "法律、法规的其他规定"]⟩
theorem rule_f63ef00251ed_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f63ef00251ed_10 s xs = hit check_f63ef00251ed_10.mode ↔
      s = .yes ∧ xs.length = count check_f63ef00251ed_10 ∧ witness check_f63ef00251ed_10.mode ∈ xs :=
  hit_iff check_f63ef00251ed_10 s xs
example : tests check_f63ef00251ed_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第十一条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）尊重历史，尊敬历史人物，崇尚英雄，不发表和从事有损英雄、烈士名誉的各种言行和活动；（三）爱护文物古迹，不触摸涂刻攀爬文物，遵守拍照摄像的相关规定；（四）尊重他人权益，不强行与他人合影留念，不大声交谈喧哗；（五）服从景区景点工作人员引导和管理，排队购票、有序出入，不占道、不拥挤，文明观瞻、文明游览；（六）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_f63ef00251ed_11 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "尊重当地风俗习惯、文化传统和宗教信仰", "尊重历史，尊敬历史人物，崇尚英雄，不发表和从事有损英雄、烈士名誉的各种言行和活动", ["爱护文物古迹，不触摸涂刻攀爬文物，遵守拍照摄像的相关规定",
   "尊重他人权益，不强行与他人合影留念，不大声交谈喧哗",
   "服从景区景点工作人员引导和管理，排队购票、有序出入，不占道、不拥挤，文明观瞻、文明游览",
   "法律、法规的其他规定"]⟩
theorem rule_f63ef00251ed_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f63ef00251ed_11 s xs = hit check_f63ef00251ed_11.mode ↔
      s = .yes ∧ xs.length = count check_f63ef00251ed_11 ∧ witness check_f63ef00251ed_11.mode ∈ xs :=
  hit_iff check_f63ef00251ed_11 s xs
example : tests check_f63ef00251ed_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第十四条（节选）　任何单位和个人应当保护村庄环境及卫生设施,禁止以下行为:（一）向河道、湖泊、水库、沟渠等水体直接排放粪便、污水以及丢弃畜禽尸体,倾倒垃圾和其他废弃物;（二）随意倾倒、抛撒、堆放或者焚烧生活垃圾;（三）露天焚烧秸秆、落叶等产生烟尘污染的物质;（四）擅自关闭、闲置、拆除生活垃圾处理设施、场所;（五）在耕地、林地和山地以及乡村公益性墓地以外的其他地方建造坟墓;（六）其他有损村庄环境的行为。
逐项禁止与行为发生核对
-/
def check_463ffca66613_14 : Rule :=
  ⟨"任何单位和个人应当保护村庄环境及卫生设施,禁止以下行为:", .ban, "向河道、湖泊、水库、沟渠等水体直接排放粪便、污水以及丢弃畜禽尸体,倾倒垃圾和其他废弃物", "随意倾倒、抛撒、堆放或者焚烧生活垃圾", ["露天焚烧秸秆、落叶等产生烟尘污染的物质",
   "擅自关闭、闲置、拆除生活垃圾处理设施、场所",
   "在耕地、林地和山地以及乡村公益性墓地以外的其他地方建造坟墓",
   "其他有损村庄环境的行为"]⟩
theorem rule_463ffca66613_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_463ffca66613_14 s xs = hit check_463ffca66613_14.mode ↔
      s = .yes ∧ xs.length = count check_463ffca66613_14 ∧ witness check_463ffca66613_14.mode ∈ xs :=
  hit_iff check_463ffca66613_14 s xs
example : tests check_463ffca66613_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
