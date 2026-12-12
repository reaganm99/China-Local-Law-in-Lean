import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第二十五条（节选）　存在安全隐患的，应当及时加固或者拆除。
分句条件义务
-/
def check_7695cffe7983_25 : Branch := ⟨.d, "存在安全隐患的", "", "及时加固或者拆除", ""⟩
theorem rule_7695cffe7983_25 (e) :
    evaluate check_7695cffe7983_25 e = .opposed ↔ Violated check_7695cffe7983_25 e :=
  conflict_iff _ _
example : tests check_7695cffe7983_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第三十一条（节选）　确实无法避免降低行洪和调蓄能力、缩小水域面积的，应当同时建设等效替代工程或者采取其他功能补救措施。
分句条件义务
-/
def check_856b8d6d6417_31 : Branch := ⟨.d, "确实无法避免降低行洪和调蓄能力、缩小水域面积的", "", "同时建设等效替代工程或者采取其他功能补救措施", ""⟩
theorem rule_856b8d6d6417_31 (e) :
    evaluate check_856b8d6d6417_31 e = .opposed ↔ Violated check_856b8d6d6417_31 e :=
  conflict_iff _ _
example : tests check_856b8d6d6417_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第十六条（节选）　列入立法计划审议项目的，应当按计划提请市人民代表大会常务委员会审议；
分句条件义务
-/
def check_5839faa4836e_16 : Branch := ⟨.d, "列入立法计划审议项目的", "", "按计划提请市人民代表大会常务委员会审议", ""⟩
theorem rule_5839faa4836e_16 (e) :
    evaluate check_5839faa4836e_16 e = .opposed ↔ Violated check_5839faa4836e_16 e :=
  conflict_iff _ _
example : tests check_5839faa4836e_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第四十八条（节选）　地方性法规经市人民代表大会或者常务委员会审议通过后，常务委员会应当将报请批准的书面报告、通过的地方性法规文本及说明，并附有关资料报请省人民代表大会常务委员会批准。
条件下的两项义务
-/
def check_5839faa4836e_48 : Branch := ⟨.dd, "地方性法规经市人民代表大会或者常务委员会审议通过后", "常务委员会", "将报请批准的书面报告、通过的地方性法规文本及说明", "附有关资料报请省人民代表大会常务委员会批准"⟩
theorem rule_5839faa4836e_48 (e) :
    evaluate check_5839faa4836e_48 e = .opposed ↔ Violated check_5839faa4836e_48 e :=
  conflict_iff _ _
example : tests check_5839faa4836e_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第九条（节选）　对不听劝阻的，应当及时向市容环境卫生行政主管部门报告。
分句条件义务
-/
def check_c9df224107f8_9 : Branch := ⟨.d, "对不听劝阻的", "", "及时向市容环境卫生行政主管部门报告", ""⟩
theorem rule_c9df224107f8_9 (e) :
    evaluate check_c9df224107f8_9 e = .opposed ↔ Violated check_c9df224107f8_9 e :=
  conflict_iff _ _
example : tests check_c9df224107f8_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第二十八条（节选）　确有必要关闭、闲置或者拆除的，应当经市、县（区）人民政府市容环境卫生行政主管部门批准后实施。
分句条件义务
-/
def check_c9df224107f8_28 : Branch := ⟨.d, "确有必要关闭、闲置或者拆除的", "", "经市、县（区）人民政府市容环境卫生行政主管部门批准后实施", ""⟩
theorem rule_c9df224107f8_28 (e) :
    evaluate check_c9df224107f8_28 e = .opposed ↔ Violated check_c9df224107f8_28 e :=
  conflict_iff _ _
example : tests check_c9df224107f8_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第十三条（节选）　企业事业单位和其他生产经营者向大气排放污染物的，应当按照国家、省和市有关规定，设置并规范使用有明显标志的大气污染物排放口。
分句条件义务
-/
def check_1b642e31db52_13 : Branch := ⟨.d, "企业事业单位和其他生产经营者向大气排放污染物的", "", "按照国家、省和市有关规定，设置并规范使用有明显标志的大气污染物排放口", ""⟩
theorem rule_1b642e31db52_13 (e) :
    evaluate check_1b642e31db52_13 e = .opposed ↔ Violated check_1b642e31db52_13 e :=
  conflict_iff _ _
example : tests check_1b642e31db52_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第三十一条（节选）　矿产资源开采过程中，应当采取措施防治大气污染，并按规定进行生态修复。
条件下的两项义务
-/
def check_1b642e31db52_31 : Branch := ⟨.dd, "矿产资源开采过程中", "", "采取措施防治大气污染", "按规定进行生态修复"⟩
theorem rule_1b642e31db52_31 (e) :
    evaluate check_1b642e31db52_31 e = .opposed ↔ Violated check_1b642e31db52_31 e :=
  conflict_iff _ _
example : tests check_1b642e31db52_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第十三条（节选）　不具备利用条件的，应当委托具备条件的单位进行综合利用或者无害化处理。
分句条件义务
-/
def check_815670e9a2aa_13 : Branch := ⟨.d, "不具备利用条件的", "", "委托具备条件的单位进行综合利用或者无害化处理", ""⟩
theorem rule_815670e9a2aa_13 (e) :
    evaluate check_815670e9a2aa_13 e = .opposed ↔ Violated check_815670e9a2aa_13 e :=
  conflict_iff _ _
example : tests check_815670e9a2aa_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三十一条（节选）　对长期不能正常运行的，应当责令建设单位限期修复。
分句条件义务
-/
def check_815670e9a2aa_31 : Branch := ⟨.d, "对长期不能正常运行的", "", "责令建设单位限期修复", ""⟩
theorem rule_815670e9a2aa_31 (e) :
    evaluate check_815670e9a2aa_31 e = .opposed ↔ Violated check_815670e9a2aa_31 e :=
  conflict_iff _ _
example : tests check_815670e9a2aa_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第十八条（节选）　确因国家利益、社会公共利益需要改变政策承诺、行政许可、协议约定的，应当依照法定权限和程序进行，并依法予以补偿。
条件下的两项义务
-/
def check_ca5b4197d59e_18 : Branch := ⟨.dd, "确因国家利益、社会公共利益需要改变政策承诺、行政许可、协议约定的", "", "依照法定权限和程序进行", "依法予以补偿"⟩
theorem rule_ca5b4197d59e_18 (e) :
    evaluate check_ca5b4197d59e_18 e = .opposed ↔ Violated check_ca5b4197d59e_18 e :=
  conflict_iff _ _
example : tests check_ca5b4197d59e_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第十九条（节选）　国家机关、事业单位、国有企业不得违反法律、法规规定和协议约定迟延支付民营企业的货物、服务、工程等账款，不得在约定的付款方式之外以承兑汇票等形式变相延长付款期限。
两项禁止
-/
def check_ca5b4197d59e_19 : Branch := ⟨.bb, "", "国家机关、事业单位、国有企业", "违反法律、法规规定和协议约定迟延支付民营企业的货物、服务、工程等账款", "在约定的付款方式之外以承兑汇票等形式变相延长付款期限"⟩
theorem rule_ca5b4197d59e_19 (e) :
    evaluate check_ca5b4197d59e_19 e = .opposed ↔ Violated check_ca5b4197d59e_19 e :=
  conflict_iff _ _
example : tests check_ca5b4197d59e_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第十九条（节选）　浚县古城保护范围内建（构）筑物、道路、管线和其它设施需要新建、改建、修缮、维护的，建设单位或者个人应当向浚县人民政府确定的管理部门或者机构提交实施方案并征求意见，依法办理相关手续。
分句条件义务
-/
def check_a41118621cb2_19 : Branch := ⟨.d, "浚县古城保护范围内建（构）筑物、道路、管线和其它设施需要新建、改建、修缮、维护的", "建设单位或者个人", "向浚县人民政府确定的管理部门或者机构提交实施方案并征求意见，依法办理相关手续", ""⟩
theorem rule_a41118621cb2_19 (e) :
    evaluate check_a41118621cb2_19 e = .opposed ↔ Violated check_a41118621cb2_19 e :=
  conflict_iff _ _
example : tests check_a41118621cb2_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第二十条（节选）　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑，不得拆除历史建筑中具有历史、艺术价值的砖、木、石雕等建筑构件。
两项禁止
-/
def check_a41118621cb2_20 : Branch := ⟨.bb, "", "任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", "拆除历史建筑中具有历史、艺术价值的砖、木、石雕等建筑构件"⟩
theorem rule_a41118621cb2_20 (e) :
    evaluate check_a41118621cb2_20 e = .opposed ↔ Violated check_a41118621cb2_20 e :=
  conflict_iff _ _
example : tests check_a41118621cb2_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第十四条（节选）　改造后仍不符合要求的，应当依法迁出或者拆除。
分句条件义务
-/
def check_b57c8a14ed80_14 : Branch := ⟨.d, "改造后仍不符合要求的", "", "依法迁出或者拆除", ""⟩
theorem rule_b57c8a14ed80_14 (e) :
    evaluate check_b57c8a14ed80_14 e = .opposed ↔ Violated check_b57c8a14ed80_14 e :=
  conflict_iff _ _
example : tests check_b57c8a14ed80_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第七条（节选）　发现平台销售的电动自行车违反相关法律、法规规定的，应当依法采取必要的处置措施，并向市场监管部门报告。
条件下的两项义务
-/
def check_9360361b7127_7 : Branch := ⟨.dd, "发现平台销售的电动自行车违反相关法律、法规规定的", "", "依法采取必要的处置措施", "向市场监管部门报告"⟩
theorem rule_9360361b7127_7 (e) :
    evaluate check_9360361b7127_7 e = .opposed ↔ Violated check_9360361b7127_7 e :=
  conflict_iff _ _
example : tests check_9360361b7127_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第十四条（节选）　任何组织或者个人在辛村遗址保护范围和建设控制地带内发现文物或者其他文化遗存的，应当保护现场，并立即报告文物主管部门。
条件下的两项义务
-/
def check_1caf5587da9b_14 : Branch := ⟨.dd, "任何组织或者个人在辛村遗址保护范围和建设控制地带内发现文物或者其他文化遗存的", "", "保护现场", "立即报告文物主管部门"⟩
theorem rule_1caf5587da9b_14 (e) :
    evaluate check_1caf5587da9b_14 e = .opposed ↔ Violated check_1caf5587da9b_14 e :=
  conflict_iff _ _
example : tests check_1caf5587da9b_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
