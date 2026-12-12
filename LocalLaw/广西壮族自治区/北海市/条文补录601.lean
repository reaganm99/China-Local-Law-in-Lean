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

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第二十三条（节选）　任何单位和个人不得擅自占用公共区域设置停车场或者擅自施划、撤销停车泊位，不得阻碍停车泊位的正常使用。
两项禁止
-/
def check_1a2c3b94b74e_23 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用公共区域设置停车场或者擅自施划、撤销停车泊位", "阻碍停车泊位的正常使用"⟩
theorem rule_1a2c3b94b74e_23 (e) :
    evaluate check_1a2c3b94b74e_23 e = .opposed ↔ Violated check_1a2c3b94b74e_23 e :=
  conflict_iff _ _
example : tests check_1a2c3b94b74e_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第十四条（节选）　城市绿化工程和工程建设项目附属绿化工程竣工后，建设单位应当依法组织验收；
分句条件义务
-/
def check_5beb8b9688e2_14 : Branch := ⟨.d, "城市绿化工程和工程建设项目附属绿化工程竣工后", "建设单位", "依法组织验收", ""⟩
theorem rule_5beb8b9688e2_14 (e) :
    evaluate check_5beb8b9688e2_14 e = .opposed ↔ Violated check_5beb8b9688e2_14 e :=
  conflict_iff _ _
example : tests check_5beb8b9688e2_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第二十三条（节选）　竣工后，应当及时拆除临时设施、清理现场。
分句条件义务
-/
def check_5beb8b9688e2_23 : Branch := ⟨.d, "竣工后", "", "及时拆除临时设施、清理现场", ""⟩
theorem rule_5beb8b9688e2_23 (e) :
    evaluate check_5beb8b9688e2_23 e = .opposed ↔ Violated check_5beb8b9688e2_23 e :=
  conflict_iff _ _
example : tests check_5beb8b9688e2_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第二十四条（节选）　城市绿化施工单位和管理养护责任人应当及时处置因修剪、移植、砍伐等产生的绿化废弃物，不得随意倾倒。
义务与禁止
-/
def check_5beb8b9688e2_24 : Branch := ⟨.db, "", "城市绿化施工单位和管理养护责任人", "及时处置因修剪、移植、砍伐等产生的绿化废弃物", "随意倾倒"⟩
theorem rule_5beb8b9688e2_24 (e) :
    evaluate check_5beb8b9688e2_24 e = .opposed ↔ Violated check_5beb8b9688e2_24 e :=
  conflict_iff _ _
example : tests check_5beb8b9688e2_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第十一条（节选）　装修或者改建时，不得破坏建筑主体和承重结构，不得利用建筑物的地下室、半地下室以及违法违章建筑开办民宿。
条件下的两项禁止
-/
def check_81b656b923e3_11 : Branch := ⟨.bb, "装修或者改建时", "", "破坏建筑主体和承重结构", "利用建筑物的地下室、半地下室以及违法违章建筑开办民宿"⟩
theorem rule_81b656b923e3_11 (e) :
    evaluate check_81b656b923e3_11 e = .opposed ↔ Violated check_81b656b923e3_11 e :=
  conflict_iff _ _
example : tests check_81b656b923e3_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第十二条（节选）　民宿的消防安全技术措施不符合有关防火规范的，应当按照有关要求进行改造，完善消防安全技术措施。
分句条件义务
-/
def check_81b656b923e3_12 : Branch := ⟨.d, "民宿的消防安全技术措施不符合有关防火规范的", "", "按照有关要求进行改造，完善消防安全技术措施", ""⟩
theorem rule_81b656b923e3_12 (e) :
    evaluate check_81b656b923e3_12 e = .opposed ↔ Violated check_81b656b923e3_12 e :=
  conflict_iff _ _
example : tests check_81b656b923e3_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第十五条（节选）　通过网络信息服务平台进行交易服务的，应当如实反映民宿的真实情况，不得欺骗和误导消费者。
条件下的义务与禁止
-/
def check_81b656b923e3_15 : Branch := ⟨.db, "通过网络信息服务平台进行交易服务的", "", "如实反映民宿的真实情况", "欺骗和误导消费者"⟩
theorem rule_81b656b923e3_15 (e) :
    evaluate check_81b656b923e3_15 e = .opposed ↔ Violated check_81b656b923e3_15 e :=
  conflict_iff _ _
example : tests check_81b656b923e3_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第十二条（节选）　以露天方式开采矿资源的，应当采取措施防治扬尘污染。
分句条件义务
-/
def check_acc68d3d4573_12 : Branch := ⟨.d, "以露天方式开采矿资源的", "", "采取措施防治扬尘污染", ""⟩
theorem rule_acc68d3d4573_12 (e) :
    evaluate check_acc68d3d4573_12 e = .opposed ↔ Violated check_acc68d3d4573_12 e :=
  conflict_iff _ _
example : tests check_acc68d3d4573_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第十七条（节选）　土地复垦义务人不得拒绝、阻碍矿产资源行政主管部门监督检查，不得在接受检查时弄虚作假。
两项禁止
-/
def check_acc68d3d4573_17 : Branch := ⟨.bb, "", "土地复垦义务人", "拒绝、阻碍矿产资源行政主管部门监督检查", "在接受检查时弄虚作假"⟩
theorem rule_acc68d3d4573_17 (e) :
    evaluate check_acc68d3d4573_17 e = .opposed ↔ Violated check_acc68d3d4573_17 e :=
  conflict_iff _ _
example : tests check_acc68d3d4573_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第十八条（节选）　不能按期办结的，应当说明理由并报送阶段性工作情况。
分句条件义务
-/
def check_bd1c3c02e585_18 : Branch := ⟨.d, "不能按期办结的", "", "说明理由并报送阶段性工作情况", ""⟩
theorem rule_bd1c3c02e585_18 (e) :
    evaluate check_bd1c3c02e585_18 e = .opposed ↔ Violated check_bd1c3c02e585_18 e :=
  conflict_iff _ _
example : tests check_bd1c3c02e585_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第二十四条（节选）　对重点历史文化街区保护范围内的历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市、县人民政府城乡规划主管部门会同同级文物主管部门批准，并依照有关法律、法规办理相关手续。
条件下的两项义务
-/
def check_8ac48433caf4_24 : Branch := ⟨.dd, "对重点历史文化街区保护范围内的历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经市、县人民政府城乡规划主管部门会同同级文物主管部门批准", "依照有关法律、法规办理相关手续"⟩
theorem rule_8ac48433caf4_24 (e) :
    evaluate check_8ac48433caf4_24 e = .opposed ↔ Violated check_8ac48433caf4_24 e :=
  conflict_iff _ _
example : tests check_8ac48433caf4_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第十五条（节选）　涉及历史文化名城、名镇、名村、名宅、街区的，应当执行有关法律、法规的规定，并协调好物质文化遗产保护与非物质文化遗产保护的关系。
条件下的两项义务
-/
def check_167d3175d0d2_15 : Branch := ⟨.dd, "涉及历史文化名城、名镇、名村、名宅、街区的", "", "执行有关法律、法规的规定", "协调好物质文化遗产保护与非物质文化遗产保护的关系"⟩
theorem rule_167d3175d0d2_15 (e) :
    evaluate check_167d3175d0d2_15 e = .opposed ↔ Violated check_167d3175d0d2_15 e :=
  conflict_iff _ _
example : tests check_167d3175d0d2_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
