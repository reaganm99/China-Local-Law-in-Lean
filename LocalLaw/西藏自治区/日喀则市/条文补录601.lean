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

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第五十条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_64f67de40245_50 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_64f67de40245_50 (e) :
    evaluate check_64f67de40245_50 e = .opposed ↔ Violated check_64f67de40245_50 e :=
  conflict_iff _ _
example : tests check_64f67de40245_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第四十五条（节选）　因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
分句条件义务
-/
def check_0ad143170747_45 : Branch := ⟨.d, "因修改给利害关系人合法权益造成损失的", "", "依法给予补偿", ""⟩
theorem rule_0ad143170747_45 (e) :
    evaluate check_0ad143170747_45 e = .opposed ↔ Violated check_0ad143170747_45 e :=
  conflict_iff _ _
example : tests check_0ad143170747_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第十三条（节选）　驾乘人员在城市公园留宿的，应当遵守法律法规及城市公园管理相关规定。
分句条件义务
-/
def check_59fb2faa2dd2_13 : Branch := ⟨.d, "驾乘人员在城市公园留宿的", "", "遵守法律法规及城市公园管理相关规定", ""⟩
theorem rule_59fb2faa2dd2_13 (e) :
    evaluate check_59fb2faa2dd2_13 e = .opposed ↔ Violated check_59fb2faa2dd2_13 e :=
  conflict_iff _ _
example : tests check_59fb2faa2dd2_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第二十六条（节选）　经批准临时占用城市道路、广场等公共场所举办活动的，应当按照批准的时间、区域范围、要求实施。
分句条件义务
-/
def check_1dd3474418d0_26 : Branch := ⟨.d, "经批准临时占用城市道路、广场等公共场所举办活动的", "", "按照批准的时间、区域范围、要求实施", ""⟩
theorem rule_1dd3474418d0_26 (e) :
    evaluate check_1dd3474418d0_26 e = .opposed ↔ Violated check_1dd3474418d0_26 e :=
  conflict_iff _ _
example : tests check_1dd3474418d0_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第二十八条（节选）　经批准挖掘城市道路的，应当按照技术规范要求施工，并依法向城市管理主管部门缴纳城市道路挖掘修复费；
条件下的两项义务
-/
def check_1dd3474418d0_28 : Branch := ⟨.dd, "经批准挖掘城市道路的", "", "按照技术规范要求施工", "依法向城市管理主管部门缴纳城市道路挖掘修复费"⟩
theorem rule_1dd3474418d0_28 (e) :
    evaluate check_1dd3474418d0_28 e = .opposed ↔ Violated check_1dd3474418d0_28 e :=
  conflict_iff _ _
example : tests check_1dd3474418d0_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第二十九条（节选）　在场地内堆存的，应当采用密闭式防尘网遮盖；
分句条件义务
-/
def check_1dd3474418d0_29 : Branch := ⟨.d, "在场地内堆存的", "", "采用密闭式防尘网遮盖", ""⟩
theorem rule_1dd3474418d0_29 (e) :
    evaluate check_1dd3474418d0_29 e = .opposed ↔ Violated check_1dd3474418d0_29 e :=
  conflict_iff _ _
example : tests check_1dd3474418d0_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第四十七条（节选）　城市管理主管部门查处违法行为需要有关部门提供检验结论、认定意见的，应当出具协助通知书；
分句条件义务
-/
def check_1dd3474418d0_47 : Branch := ⟨.d, "城市管理主管部门查处违法行为需要有关部门提供检验结论、认定意见的", "", "出具协助通知书", ""⟩
theorem rule_1dd3474418d0_47 (e) :
    evaluate check_1dd3474418d0_47 e = .opposed ↔ Violated check_1dd3474418d0_47 e :=
  conflict_iff _ _
example : tests check_1dd3474418d0_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第十三条（节选）　因工程建设确需改装、拆除或者迁移城镇公共供水设施的，建设单位应当报经市、县（区）人民政府城乡规划主管部门和供水主管部门批准，并采取相应的补救措施。
条件下的两项义务
-/
def check_ce05725505c1_13 : Branch := ⟨.dd, "因工程建设确需改装、拆除或者迁移城镇公共供水设施的", "建设单位", "报经市、县（区）人民政府城乡规划主管部门和供水主管部门批准", "采取相应的补救措施"⟩
theorem rule_ce05725505c1_13 (e) :
    evaluate check_ce05725505c1_13 e = .opposed ↔ Violated check_ce05725505c1_13 e :=
  conflict_iff _ _
example : tests check_ce05725505c1_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第三十条（节选）　用户需要更名、过户、销户、移表或者改变用水性质、扩大用水范围的，应当向城镇供水企业办理变更手续，结清所用水费；
分句条件义务
-/
def check_ce05725505c1_30 : Branch := ⟨.d, "用户需要更名、过户、销户、移表或者改变用水性质、扩大用水范围的", "", "向城镇供水企业办理变更手续，结清所用水费", ""⟩
theorem rule_ce05725505c1_30 (e) :
    evaluate check_ce05725505c1_30 e = .opposed ↔ Violated check_ce05725505c1_30 e :=
  conflict_iff _ _
example : tests check_ce05725505c1_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第十二条（节选）　新建、改建、扩建项目需要配套建设自建排水与污水处理设施的，应当与建设项目同步设计、同步施工、同步验收，并同步投入使用。
条件下的两项义务
-/
def check_923ae85274b8_12 : Branch := ⟨.dd, "新建、改建、扩建项目需要配套建设自建排水与污水处理设施的", "", "与建设项目同步设计、同步施工、同步验收", "同步投入使用"⟩
theorem rule_923ae85274b8_12 (e) :
    evaluate check_923ae85274b8_12 e = .opposed ↔ Violated check_923ae85274b8_12 e :=
  conflict_iff _ _
example : tests check_923ae85274b8_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文节选
第十六条（节选）　公安机关在办理流动人口居住登记时，应当查验住房城乡建设部门出具的住房租赁登记备案证明；
分句条件义务
-/
def check_9213a3460b02_16 : Branch := ⟨.d, "公安机关在办理流动人口居住登记时", "", "查验住房城乡建设部门出具的住房租赁登记备案证明", ""⟩
theorem rule_9213a3460b02_16 (e) :
    evaluate check_9213a3460b02_16 e = .opposed ↔ Violated check_9213a3460b02_16 e :=
  conflict_iff _ _
example : tests check_9213a3460b02_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文节选
第十七条（节选）　有关部门和单位接到投诉、举报后，应当依法及时处理，并反馈处理情况。
条件下的两项义务
-/
def check_9213a3460b02_17 : Branch := ⟨.dd, "有关部门和单位接到投诉、举报后", "", "依法及时处理", "反馈处理情况"⟩
theorem rule_9213a3460b02_17 (e) :
    evaluate check_9213a3460b02_17 e = .opposed ↔ Violated check_9213a3460b02_17 e :=
  conflict_iff _ _
example : tests check_9213a3460b02_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第三十条（节选）　发现保护规划未能有效实施或者保护工作不力的，应当及时纠正、处理。
分句条件义务
-/
def check_42c965811658_30 : Branch := ⟨.d, "发现保护规划未能有效实施或者保护工作不力的", "", "及时纠正、处理", ""⟩
theorem rule_42c965811658_30 (e) :
    evaluate check_42c965811658_30 e = .opposed ↔ Violated check_42c965811658_30 e :=
  conflict_iff _ _
example : tests check_42c965811658_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
