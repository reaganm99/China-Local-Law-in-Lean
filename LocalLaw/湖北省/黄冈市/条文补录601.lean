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

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_8d26e9c8970b_31 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_8d26e9c8970b_31 (e) :
    evaluate check_8d26e9c8970b_31 e = .opposed ↔ Violated check_8d26e9c8970b_31 e :=
  conflict_iff _ _
example : tests check_8d26e9c8970b_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第十四条（节选）　业主代表参加业主代表大会会议前，应当事先征求其所代表的业主意见，并将征求的意见在业主代表大会会议上如实反映。
条件下的两项义务
-/
def check_f1658a0f6288_14 : Branch := ⟨.dd, "业主代表参加业主代表大会会议前", "", "事先征求其所代表的业主意见", "将征求的意见在业主代表大会会议上如实反映"⟩
theorem rule_f1658a0f6288_14 (e) :
    evaluate check_f1658a0f6288_14 e = .opposed ↔ Violated check_f1658a0f6288_14 e :=
  conflict_iff _ _
example : tests check_f1658a0f6288_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第十八条（节选）　逾期未完成的，街道办事处、乡镇人民政府应当组织召开业主大会会议完成换届选举。
分句条件义务
-/
def check_f1658a0f6288_18 : Branch := ⟨.d, "逾期未完成的", "街道办事处、乡镇人民政府", "组织召开业主大会会议完成换届选举", ""⟩
theorem rule_f1658a0f6288_18 (e) :
    evaluate check_f1658a0f6288_18 e = .opposed ↔ Violated check_f1658a0f6288_18 e :=
  conflict_iff _ _
example : tests check_f1658a0f6288_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第二十条（节选）　涉及已售公有住房住宅小区的，原售房单位应当派员参加。
分句条件义务
-/
def check_f1658a0f6288_20 : Branch := ⟨.d, "涉及已售公有住房住宅小区的", "原售房单位", "派员参加", ""⟩
theorem rule_f1658a0f6288_20 (e) :
    evaluate check_f1658a0f6288_20 e = .opposed ↔ Violated check_f1658a0f6288_20 e :=
  conflict_iff _ _
example : tests check_f1658a0f6288_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第二十四条（节选）　业主大会选聘新的物业服务人的，原物业服务人应当在约定期限或者合理期限内与业主委员会办理完全部交接手续，依法履行交接义务。
分句条件义务
-/
def check_f1658a0f6288_24 : Branch := ⟨.d, "业主大会选聘新的物业服务人的", "原物业服务人", "在约定期限或者合理期限内与业主委员会办理完全部交接手续，依法履行交接义务", ""⟩
theorem rule_f1658a0f6288_24 (e) :
    evaluate check_f1658a0f6288_24 e = .opposed ↔ Violated check_f1658a0f6288_24 e :=
  conflict_iff _ _
example : tests check_f1658a0f6288_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第三十五条（节选）　劝阻、制止无效的，应当及时向有关部门报告。
分句条件义务
-/
def check_f1658a0f6288_35 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向有关部门报告", ""⟩
theorem rule_f1658a0f6288_35 (e) :
    evaluate check_f1658a0f6288_35 e = .opposed ↔ Violated check_f1658a0f6288_35 e :=
  conflict_iff _ _
example : tests check_f1658a0f6288_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第十三条（节选）　任何组织和个人不得擅自改变养老服务设施建设用地用途或者养老服务设施使用性质，不得侵占、损坏或者擅自拆除养老服务设施。
两项禁止
-/
def check_2fd93f15a258_13 : Branch := ⟨.bb, "", "任何组织和个人", "擅自改变养老服务设施建设用地用途或者养老服务设施使用性质", "侵占、损坏或者擅自拆除养老服务设施"⟩
theorem rule_2fd93f15a258_13 (e) :
    evaluate check_2fd93f15a258_13 e = .opposed ↔ Violated check_2fd93f15a258_13 e :=
  conflict_iff _ _
example : tests check_2fd93f15a258_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第九条（节选）　对不属于本部门职责范围的，应当及时移交相关部门依法查处。
分句条件义务
-/
def check_0a9fe1ffa936_9 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交相关部门依法查处", ""⟩
theorem rule_0a9fe1ffa936_9 (e) :
    evaluate check_0a9fe1ffa936_9 e = .opposed ↔ Violated check_0a9fe1ffa936_9 e :=
  conflict_iff _ _
example : tests check_0a9fe1ffa936_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第十条（节选）　新建、改建或者扩建城市主干道时，应当配套建设港湾式停靠站等设施；
分句条件义务
-/
def check_828faf43a59b_10 : Branch := ⟨.d, "新建、改建或者扩建城市主干道时", "", "配套建设港湾式停靠站等设施", ""⟩
theorem rule_828faf43a59b_10 (e) :
    evaluate check_828faf43a59b_10 e = .opposed ↔ Violated check_828faf43a59b_10 e :=
  conflict_iff _ _
example : tests check_828faf43a59b_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第二十二条（节选）　利用公共汽车和城市公共交通设施发布广告的，不得覆盖站牌标识和车辆运营标识，不得妨碍车辆安全行驶、乘客上下车。
条件下的两项禁止
-/
def check_828faf43a59b_22 : Branch := ⟨.bb, "利用公共汽车和城市公共交通设施发布广告的", "", "覆盖站牌标识和车辆运营标识", "妨碍车辆安全行驶、乘客上下车"⟩
theorem rule_828faf43a59b_22 (e) :
    evaluate check_828faf43a59b_22 e = .opposed ↔ Violated check_828faf43a59b_22 e :=
  conflict_iff _ _
example : tests check_828faf43a59b_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第十条（节选）　任何单位和个人不得擅自占用城市道路、人行天桥、地下通道等公共场所从事设摊经营、兜售物品等生产经营活动，不得超出店铺门窗经营。
两项禁止
-/
def check_4a8c5ce4c918_10 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用城市道路、人行天桥、地下通道等公共场所从事设摊经营、兜售物品等生产经营活动", "超出店铺门窗经营"⟩
theorem rule_4a8c5ce4c918_10 (e) :
    evaluate check_4a8c5ce4c918_10 e = .opposed ↔ Violated check_4a8c5ce4c918_10 e :=
  conflict_iff _ _
example : tests check_4a8c5ce4c918_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第十八条（节选）　任何单位和个人不得侵占、损坏或者擅自拆除、封闭环境卫生设施，不得擅自改变环境卫生设施的用途。
两项禁止
-/
def check_4a8c5ce4c918_18 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏或者擅自拆除、封闭环境卫生设施", "擅自改变环境卫生设施的用途"⟩
theorem rule_4a8c5ce4c918_18 (e) :
    evaluate check_4a8c5ce4c918_18 e = .opposed ↔ Violated check_4a8c5ce4c918_18 e :=
  conflict_iff _ _
example : tests check_4a8c5ce4c918_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第二十二条（节选）　因教学、科研等特殊需要饲养的，应当实行圈养，并不得影响周围环境卫生。
条件下的义务与禁止
-/
def check_4a8c5ce4c918_22 : Branch := ⟨.db, "因教学、科研等特殊需要饲养的", "", "实行圈养", "影响周围环境卫生"⟩
theorem rule_4a8c5ce4c918_22 (e) :
    evaluate check_4a8c5ce4c918_22 e = .opposed ↔ Violated check_4a8c5ce4c918_22 e :=
  conflict_iff _ _
example : tests check_4a8c5ce4c918_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第二十四条（节选）　超过三个月不能开工建设的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_4a8c5ce4c918_24 : Branch := ⟨.d, "超过三个月不能开工建设的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_4a8c5ce4c918_24 (e) :
    evaluate check_4a8c5ce4c918_24 e = .opposed ↔ Violated check_4a8c5ce4c918_24 e :=
  conflict_iff _ _
example : tests check_4a8c5ce4c918_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第二十五条（节选）　单位和个人应当按照要求将生活垃圾自行运送至垃圾站（点），不得随意倾倒、抛洒或者堆放；
义务与禁止
-/
def check_4a8c5ce4c918_25 : Branch := ⟨.db, "", "单位和个人", "按照要求将生活垃圾自行运送至垃圾站（点）", "随意倾倒、抛洒或者堆放"⟩
theorem rule_4a8c5ce4c918_25 (e) :
    evaluate check_4a8c5ce4c918_25 e = .opposed ↔ Violated check_4a8c5ce4c918_25 e :=
  conflict_iff _ _
example : tests check_4a8c5ce4c918_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第三十条（节选）　责任区和责任人确定后，应当书面告知责任人。
分句条件义务
-/
def check_4a8c5ce4c918_30 : Branch := ⟨.d, "责任区和责任人确定后", "", "书面告知责任人", ""⟩
theorem rule_4a8c5ce4c918_30 (e) :
    evaluate check_4a8c5ce4c918_30 e = .opposed ↔ Violated check_4a8c5ce4c918_30 e :=
  conflict_iff _ _
example : tests check_4a8c5ce4c918_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第三十四条（节选）　不听劝阻或者制止无效的，应当及时报告有关行政执法部门。
分句条件义务
-/
def check_32969c8180e7_34 : Branch := ⟨.d, "不听劝阻或者制止无效的", "", "及时报告有关行政执法部门", ""⟩
theorem rule_32969c8180e7_34 (e) :
    evaluate check_32969c8180e7_34 e = .opposed ↔ Violated check_32969c8180e7_34 e :=
  conflict_iff _ _
example : tests check_32969c8180e7_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第八条（节选）　公民、法人和其他组织不得进行违法建设，不得利用违法建（构）筑物非法获利。
两项禁止
-/
def check_3d4d48a10e05_8 : Branch := ⟨.bb, "", "公民、法人和其他组织", "进行违法建设", "利用违法建（构）筑物非法获利"⟩
theorem rule_3d4d48a10e05_8 (e) :
    evaluate check_3d4d48a10e05_8 e = .opposed ↔ Violated check_3d4d48a10e05_8 e :=
  conflict_iff _ _
example : tests check_3d4d48a10e05_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第十八条（节选）　查处机关需要查阅、调取、复制与违法建设有关证据材料的，城乡规划、国土资源、房地产管理、住房和城乡建设等部门应当予以协助，并在三个工作日内提供。
条件下的两项义务
-/
def check_3d4d48a10e05_18 : Branch := ⟨.dd, "查处机关需要查阅、调取、复制与违法建设有关证据材料的", "城乡规划、国土资源、房地产管理、住房和城乡建设等部门", "予以协助", "在三个工作日内提供"⟩
theorem rule_3d4d48a10e05_18 (e) :
    evaluate check_3d4d48a10e05_18 e = .opposed ↔ Violated check_3d4d48a10e05_18 e :=
  conflict_iff _ _
example : tests check_3d4d48a10e05_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第二十五条（节选）　违法建设当事人拒不到场的，查处机关应当在无利害关系人的见证或者公证机构公证下实施强制拆除；
分句条件义务
-/
def check_3d4d48a10e05_25 : Branch := ⟨.d, "违法建设当事人拒不到场的", "查处机关", "在无利害关系人的见证或者公证机构公证下实施强制拆除", ""⟩
theorem rule_3d4d48a10e05_25 (e) :
    evaluate check_3d4d48a10e05_25 e = .opposed ↔ Violated check_3d4d48a10e05_25 e :=
  conflict_iff _ _
example : tests check_3d4d48a10e05_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
