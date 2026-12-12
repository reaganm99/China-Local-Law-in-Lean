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

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第六十七条（节选）　修订或者修正的，应当载明原法规通过的日期和机关、修订或者修正通过的日期和机关；
分句条件义务
-/
def check_c3732a083d8c_67 : Branch := ⟨.d, "修订或者修正的", "", "载明原法规通过的日期和机关、修订或者修正通过的日期和机关", ""⟩
theorem rule_c3732a083d8c_67 (e) :
    evaluate check_c3732a083d8c_67 e = .opposed ↔ Violated check_c3732a083d8c_67 e :=
  conflict_iff _ _
example : tests check_c3732a083d8c_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第十七条（节选）　逾期未换届的，街道办事处或者乡镇人民政府应当指导协助其限期换届选举。
分句条件义务
-/
def check_a0ee6a018fa7_17 : Branch := ⟨.d, "逾期未换届的", "街道办事处或者乡镇人民政府", "指导协助其限期换届选举", ""⟩
theorem rule_a0ee6a018fa7_17 (e) :
    evaluate check_a0ee6a018fa7_17 e = .opposed ↔ Violated check_a0ee6a018fa7_17 e :=
  conflict_iff _ _
example : tests check_a0ee6a018fa7_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第二十九条（节选）　业主或者物业使用人未签订装饰装修服务协议或者违反相关规定及装饰装修服务协议的，物业服务人应当及时劝阻；
分句条件义务
-/
def check_a0ee6a018fa7_29 : Branch := ⟨.d, "业主或者物业使用人未签订装饰装修服务协议或者违反相关规定及装饰装修服务协议的", "物业服务人", "及时劝阻", ""⟩
theorem rule_a0ee6a018fa7_29 (e) :
    evaluate check_a0ee6a018fa7_29 e = .opposed ↔ Violated check_a0ee6a018fa7_29 e :=
  conflict_iff _ _
example : tests check_a0ee6a018fa7_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第九条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧建筑垃圾，不得将危险废物、工业垃圾、生活垃圾以及其他有毒有害垃圾混入建筑垃圾。
两项禁止
-/
def check_331d1c6e4aec_9 : Branch := ⟨.bb, "", "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧建筑垃圾", "将危险废物、工业垃圾、生活垃圾以及其他有毒有害垃圾混入建筑垃圾"⟩
theorem rule_331d1c6e4aec_9 (e) :
    evaluate check_331d1c6e4aec_9 e = .opposed ↔ Violated check_331d1c6e4aec_9 e :=
  conflict_iff _ _
example : tests check_331d1c6e4aec_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第十条（节选）　住房和城乡建设主管部门收到投诉、举报后，应当及时处理，并对举报人的相关信息予以保密；
条件下的两项义务
-/
def check_331d1c6e4aec_10 : Branch := ⟨.dd, "住房和城乡建设主管部门收到投诉、举报后", "", "及时处理", "对举报人的相关信息予以保密"⟩
theorem rule_331d1c6e4aec_10 (e) :
    evaluate check_331d1c6e4aec_10 e = .opposed ↔ Violated check_331d1c6e4aec_10 e :=
  conflict_iff _ _
example : tests check_331d1c6e4aec_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第十六条（节选）　市政工程需要进行管线铺设、道路开挖、管道清污、绿化等施工的，施工单位应当按照市政工程围蔽标准隔离作业，采取有效防尘保洁措施；
分句条件义务
-/
def check_331d1c6e4aec_16 : Branch := ⟨.d, "市政工程需要进行管线铺设、道路开挖、管道清污、绿化等施工的", "施工单位", "按照市政工程围蔽标准隔离作业，采取有效防尘保洁措施", ""⟩
theorem rule_331d1c6e4aec_16 (e) :
    evaluate check_331d1c6e4aec_16 e = .opposed ↔ Violated check_331d1c6e4aec_16 e :=
  conflict_iff _ _
example : tests check_331d1c6e4aec_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第二十一条（节选）　建筑垃圾运输过程中造成道路污染的，违法行为责任人应当及时清理；
分句条件义务
-/
def check_331d1c6e4aec_21 : Branch := ⟨.d, "建筑垃圾运输过程中造成道路污染的", "违法行为责任人", "及时清理", ""⟩
theorem rule_331d1c6e4aec_21 (e) :
    evaluate check_331d1c6e4aec_21 e = .opposed ↔ Violated check_331d1c6e4aec_21 e :=
  conflict_iff _ _
example : tests check_331d1c6e4aec_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第九条（节选）　城市绿化行政主管部门收到投诉、举报后，应当及时处理，并将处理结果反馈投诉人、举报人。
条件下的两项义务
-/
def check_bd3a2edd12a5_9 : Branch := ⟨.dd, "城市绿化行政主管部门收到投诉、举报后", "", "及时处理", "将处理结果反馈投诉人、举报人"⟩
theorem rule_bd3a2edd12a5_9 (e) :
    evaluate check_bd3a2edd12a5_9 e = .opposed ↔ Violated check_bd3a2edd12a5_9 e :=
  conflict_iff _ _
example : tests check_bd3a2edd12a5_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第三十条（节选）　砍伐树木及临时占用绿地的，施工单位应当在施工现场设立告示牌，向社会公示。
分句条件义务
-/
def check_bd3a2edd12a5_30 : Branch := ⟨.d, "砍伐树木及临时占用绿地的", "施工单位", "在施工现场设立告示牌，向社会公示", ""⟩
theorem rule_bd3a2edd12a5_30 (e) :
    evaluate check_bd3a2edd12a5_30 e = .opposed ↔ Violated check_bd3a2edd12a5_30 e :=
  conflict_iff _ _
example : tests check_bd3a2edd12a5_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第三十七条（节选）　造成损失的，应当负赔偿责任。
分句条件义务
-/
def check_bd3a2edd12a5_37 : Branch := ⟨.d, "造成损失的", "", "负赔偿责任", ""⟩
theorem rule_bd3a2edd12a5_37 (e) :
    evaluate check_bd3a2edd12a5_37 e = .opposed ↔ Violated check_bd3a2edd12a5_37 e :=
  conflict_iff _ _
example : tests check_bd3a2edd12a5_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第十九条（节选）　超过三个月的，应当采取绿化、铺装或者遮盖等防尘措施。
分句条件义务
-/
def check_7b82deb6ddfb_19 : Branch := ⟨.d, "超过三个月的", "", "采取绿化、铺装或者遮盖等防尘措施", ""⟩
theorem rule_7b82deb6ddfb_19 (e) :
    evaluate check_7b82deb6ddfb_19 e = .opposed ↔ Violated check_7b82deb6ddfb_19 e :=
  conflict_iff _ _
example : tests check_7b82deb6ddfb_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第二十一条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并进行完全覆盖；
条件下的两项义务
-/
def check_7b82deb6ddfb_21 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "进行完全覆盖"⟩
theorem rule_7b82deb6ddfb_21 (e) :
    evaluate check_7b82deb6ddfb_21 e = .opposed ↔ Violated check_7b82deb6ddfb_21 e :=
  conflict_iff _ _
example : tests check_7b82deb6ddfb_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第十二条（节选）　销售时，应当向购买者提供车辆合格证明和发票，告知所销售电动车的安全驾驶知识和注意事项。
分句条件义务
-/
def check_dd769864939c_12 : Branch := ⟨.d, "销售时", "", "向购买者提供车辆合格证明和发票，告知所销售电动车的安全驾驶知识和注意事项", ""⟩
theorem rule_dd769864939c_12 (e) :
    evaluate check_dd769864939c_12 e = .opposed ↔ Violated check_dd769864939c_12 e :=
  conflict_iff _ _
example : tests check_dd769864939c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第十四条（节选）　电动车所有人或者管理人应当将电动车废旧蓄电池交由具有相应危险废物经营资质的单位进行收集、贮存、利用、处置，不得随意丢弃。
义务与禁止
-/
def check_dd769864939c_14 : Branch := ⟨.db, "", "电动车所有人或者管理人", "将电动车废旧蓄电池交由具有相应危险废物经营资质的单位进行收集、贮存、利用、处置", "随意丢弃"⟩
theorem rule_dd769864939c_14 (e) :
    evaluate check_dd769864939c_14 e = .opposed ↔ Violated check_dd769864939c_14 e :=
  conflict_iff _ _
example : tests check_dd769864939c_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第十六条（节选）　对申请材料不齐全的，应当一次性书面或者电子告知需要补充的材料；
分句条件义务
-/
def check_dd769864939c_16 : Branch := ⟨.d, "对申请材料不齐全的", "", "一次性书面或者电子告知需要补充的材料", ""⟩
theorem rule_dd769864939c_16 (e) :
    evaluate check_dd769864939c_16 e = .opposed ↔ Violated check_dd769864939c_16 e :=
  conflict_iff _ _
example : tests check_dd769864939c_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第二十八条（节选）　遇有交通警察及其辅助人员现场指挥时，应当服从交通警察及其辅助人员的指挥；
分句条件义务
-/
def check_dd769864939c_28 : Branch := ⟨.d, "遇有交通警察及其辅助人员现场指挥时", "", "服从交通警察及其辅助人员的指挥", ""⟩
theorem rule_dd769864939c_28 (e) :
    evaluate check_dd769864939c_28 e = .opposed ↔ Violated check_dd769864939c_28 e :=
  conflict_iff _ _
example : tests check_dd769864939c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第三十七条（节选）　对不听劝阻、制止的，应当及时向消防救援机构或者公安机关举报。
分句条件义务
-/
def check_dd769864939c_37 : Branch := ⟨.d, "对不听劝阻、制止的", "", "及时向消防救援机构或者公安机关举报", ""⟩
theorem rule_dd769864939c_37 (e) :
    evaluate check_dd769864939c_37 e = .opposed ↔ Violated check_dd769864939c_37 e :=
  conflict_iff _ _
example : tests check_dd769864939c_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第四十一条（节选）　任何单位和个人不得擅自改变电动车停放场地使用性质，不得擅自撤除电动车停放场地。
两项禁止
-/
def check_dd769864939c_41 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变电动车停放场地使用性质", "擅自撤除电动车停放场地"⟩
theorem rule_dd769864939c_41 (e) :
    evaluate check_dd769864939c_41 e = .opposed ↔ Violated check_dd769864939c_41 e :=
  conflict_iff _ _
example : tests check_dd769864939c_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第二十条（节选）　需留作科研标本的，应当报甘肃省文物行政部门批准。
分句条件义务
-/
def check_a9636c9b0856_20 : Branch := ⟨.d, "需留作科研标本的", "", "报甘肃省文物行政部门批准", ""⟩
theorem rule_a9636c9b0856_20 (e) :
    evaluate check_a9636c9b0856_20 e = .opposed ↔ Violated check_a9636c9b0856_20 e :=
  conflict_iff _ _
example : tests check_a9636c9b0856_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第十八条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_0d34ae0a35ec_18 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_0d34ae0a35ec_18 (e) :
    evaluate check_0d34ae0a35ec_18 e = .opposed ↔ Violated check_0d34ae0a35ec_18 e :=
  conflict_iff _ _
example : tests check_0d34ae0a35ec_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
