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

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第三十一条（节选）　对不属于本部门职责范围的，应当及时移送有关部门依法查处。
分句条件义务
-/
def check_a22f20a4fa58_31 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移送有关部门依法查处", ""⟩
theorem rule_a22f20a4fa58_31 (e) :
    evaluate check_a22f20a4fa58_31 e = .opposed ↔ Violated check_a22f20a4fa58_31 e :=
  conflict_iff _ _
example : tests check_a22f20a4fa58_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第三十一条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议；
分句条件义务
-/
def check_be098a8d2e5b_31 : Branch := ⟨.d, "常务委员会会议审议法规案时", "", "邀请有关的市人民代表大会代表列席会议", ""⟩
theorem rule_be098a8d2e5b_31 (e) :
    evaluate check_be098a8d2e5b_31 e = .opposed ↔ Violated check_be098a8d2e5b_31 e :=
  conflict_iff _ _
example : tests check_be098a8d2e5b_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第十条（节选）　新建、改建、扩建建筑物的，应当按照行业技术规范和配建标准配建、增建停车场，并划定适当区域供非汽车类机动车和非机动车停放；
条件下的两项义务
-/
def check_9fa9361329b2_10 : Branch := ⟨.dd, "新建、改建、扩建建筑物的", "", "按照行业技术规范和配建标准配建、增建停车场", "划定适当区域供非汽车类机动车和非机动车停放"⟩
theorem rule_9fa9361329b2_10 (e) :
    evaluate check_9fa9361329b2_10 e = .opposed ↔ Violated check_9fa9361329b2_10 e :=
  conflict_iff _ _
example : tests check_9fa9361329b2_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第二十二条（节选）　实行市场调节价的，应当参照类似地段政府定价收费标准合理浮动确定，并做好明码标价公示工作。
条件下的两项义务
-/
def check_9fa9361329b2_22 : Branch := ⟨.dd, "实行市场调节价的", "", "参照类似地段政府定价收费标准合理浮动确定", "做好明码标价公示工作"⟩
theorem rule_9fa9361329b2_22 (e) :
    evaluate check_9fa9361329b2_22 e = .opposed ↔ Violated check_9fa9361329b2_22 e :=
  conflict_iff _ _
example : tests check_9fa9361329b2_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第二十七条（节选）　施划路内停车泊位的，应当规范设置交通标志；
分句条件义务
-/
def check_9fa9361329b2_27 : Branch := ⟨.d, "施划路内停车泊位的", "", "规范设置交通标志", ""⟩
theorem rule_9fa9361329b2_27 (e) :
    evaluate check_9fa9361329b2_27 e = .opposed ↔ Violated check_9fa9361329b2_27 e :=
  conflict_iff _ _
example : tests check_9fa9361329b2_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第十六条（节选）　因公共利益需要临时占用或挖掘道路、绿地、桥梁、隧道、广场、地下通道以及其他公共场地的，应当按照有关规定报经城市管理主管部门批准；
分句条件义务
-/
def check_1afae8ff2aa6_16 : Branch := ⟨.d, "因公共利益需要临时占用或挖掘道路、绿地、桥梁、隧道、广场、地下通道以及其他公共场地的", "", "按照有关规定报经城市管理主管部门批准", ""⟩
theorem rule_1afae8ff2aa6_16 (e) :
    evaluate check_1afae8ff2aa6_16 e = .opposed ↔ Violated check_1afae8ff2aa6_16 e :=
  conflict_iff _ _
example : tests check_1afae8ff2aa6_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第二十三条（节选）　出现损坏的，管理者应当及时修复。
分句条件义务
-/
def check_1afae8ff2aa6_23 : Branch := ⟨.d, "出现损坏的", "管理者", "及时修复", ""⟩
theorem rule_1afae8ff2aa6_23 (e) :
    evaluate check_1afae8ff2aa6_23 e = .opposed ↔ Violated check_1afae8ff2aa6_23 e :=
  conflict_iff _ _
example : tests check_1afae8ff2aa6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第二十八条（节选）　确因城市建设和公共利益需要关闭、闲置或者拆除生活垃圾处理设施的，应当经城市管理主管部门商生态环境主管部门同意后核准，并采取防止污染环境的措施；
条件下的两项义务
-/
def check_1afae8ff2aa6_28 : Branch := ⟨.dd, "确因城市建设和公共利益需要关闭、闲置或者拆除生活垃圾处理设施的", "", "经城市管理主管部门商生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_1afae8ff2aa6_28 (e) :
    evaluate check_1afae8ff2aa6_28 e = .opposed ↔ Violated check_1afae8ff2aa6_28 e :=
  conflict_iff _ _
example : tests check_1afae8ff2aa6_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第三十三条（节选）　无法按规定运送、投放的，应当委托纳入建筑垃圾运输车辆管控平台企业名录的运输企业有偿清理运送。
分句条件义务
-/
def check_1afae8ff2aa6_33 : Branch := ⟨.d, "无法按规定运送、投放的", "", "委托纳入建筑垃圾运输车辆管控平台企业名录的运输企业有偿清理运送", ""⟩
theorem rule_1afae8ff2aa6_33 (e) :
    evaluate check_1afae8ff2aa6_33 e = .opposed ↔ Violated check_1afae8ff2aa6_33 e :=
  conflict_iff _ _
example : tests check_1afae8ff2aa6_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第十五条（节选）　市、县（区）人民政府在城市征迁、旧城改造时，应当根据幼儿园布局专项规划，同步做好幼儿园的扩建或者增容工作。
分句条件义务
-/
def check_aa29410bbfca_15 : Branch := ⟨.d, "市、县（区）人民政府在城市征迁、旧城改造时", "", "根据幼儿园布局专项规划，同步做好幼儿园的扩建或者增容工作", ""⟩
theorem rule_aa29410bbfca_15 (e) :
    evaluate check_aa29410bbfca_15 e = .opposed ↔ Violated check_aa29410bbfca_15 e :=
  conflict_iff _ _
example : tests check_aa29410bbfca_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第十五条（节选）　属于文物的，建设单位应当依法履行报批手续；
分句条件义务
-/
def check_1f7454a102f4_15 : Branch := ⟨.d, "属于文物的", "建设单位", "依法履行报批手续", ""⟩
theorem rule_1f7454a102f4_15 (e) :
    evaluate check_1f7454a102f4_15 e = .opposed ↔ Violated check_1f7454a102f4_15 e :=
  conflict_iff _ _
example : tests check_1f7454a102f4_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第十七条（节选）　工程设计、施工过程中，应当有木拱桥传统营造技艺代表性传承人任技术顾问，并做好详细测绘、信息记录和档案资料保存工作。
条件下的两项义务
-/
def check_1f7454a102f4_17 : Branch := ⟨.dd, "工程设计、施工过程中", "", "有木拱桥传统营造技艺代表性传承人任技术顾问", "做好详细测绘、信息记录和档案资料保存工作"⟩
theorem rule_1f7454a102f4_17 (e) :
    evaluate check_1f7454a102f4_17 e = .opposed ↔ Violated check_1f7454a102f4_17 e :=
  conflict_iff _ _
example : tests check_1f7454a102f4_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第十九条（节选）　因自然灾害或者其他因素致使木拱廊桥有损毁危险的，县（市、区）人民政府应当组织实施可逆性的抢险加固工程，并及时报告市文化和旅游主管部门。
条件下的两项义务
-/
def check_1f7454a102f4_19 : Branch := ⟨.dd, "因自然灾害或者其他因素致使木拱廊桥有损毁危险的", "县（市、区）人民政府", "组织实施可逆性的抢险加固工程", "及时报告市文化和旅游主管部门"⟩
theorem rule_1f7454a102f4_19 (e) :
    evaluate check_1f7454a102f4_19 e = .opposed ↔ Violated check_1f7454a102f4_19 e :=
  conflict_iff _ _
example : tests check_1f7454a102f4_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第十条（节选）　电动自行车所有人或者使用人应当将电动自行车废旧蓄电池送交电动自行车或者蓄电池的生产者、销售者、维修者处理，不得随意丢弃。
义务与禁止
-/
def check_1663955cf742_10 : Branch := ⟨.db, "", "电动自行车所有人或者使用人", "将电动自行车废旧蓄电池送交电动自行车或者蓄电池的生产者、销售者、维修者处理", "随意丢弃"⟩
theorem rule_1663955cf742_10 (e) :
    evaluate check_1663955cf742_10 e = .opposed ↔ Violated check_1663955cf742_10 e :=
  conflict_iff _ _
example : tests check_1663955cf742_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第十六条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_d7fa16089cf9_16 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_d7fa16089cf9_16 (e) :
    evaluate check_d7fa16089cf9_16 e = .opposed ↔ Violated check_d7fa16089cf9_16 e :=
  conflict_iff _ _
example : tests check_d7fa16089cf9_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第二十条（节选）　确实无法避开的，市、县（市、区）人民政府及其有关部门应当按照相关规定采取相应的安全防护措施。
分句条件义务
-/
def check_d7fa16089cf9_20 : Branch := ⟨.d, "确实无法避开的", "市、县（市、区）人民政府及其有关部门", "按照相关规定采取相应的安全防护措施", ""⟩
theorem rule_d7fa16089cf9_20 (e) :
    evaluate check_d7fa16089cf9_20 e = .opposed ↔ Violated check_d7fa16089cf9_20 e :=
  conflict_iff _ _
example : tests check_d7fa16089cf9_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
