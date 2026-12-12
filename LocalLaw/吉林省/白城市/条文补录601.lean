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

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第二十三条（节选）　存在安全隐患的，产权人或管理人应当及时加固或者拆除；
分句条件义务
-/
def check_b649b4c03e2e_23 : Branch := ⟨.d, "存在安全隐患的", "产权人或管理人", "及时加固或者拆除", ""⟩
theorem rule_b649b4c03e2e_23 (e) :
    evaluate check_b649b4c03e2e_23 e = .opposed ↔ Violated check_b649b4c03e2e_23 e :=
  conflict_iff _ _
example : tests check_b649b4c03e2e_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第十五条（节选）　因自然灾害或者其他突发事件造成农村公路中断的，县（市、区）人民政府应当组织交通运输等有关部门及时进行抢通；
分句条件义务
-/
def check_909a72c6ec99_15 : Branch := ⟨.d, "因自然灾害或者其他突发事件造成农村公路中断的", "县（市、区）人民政府", "组织交通运输等有关部门及时进行抢通", ""⟩
theorem rule_909a72c6ec99_15 (e) :
    evaluate check_909a72c6ec99_15 e = .opposed ↔ Violated check_909a72c6ec99_15 e :=
  conflict_iff _ _
example : tests check_909a72c6ec99_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第十三条（节选）　教育机构选择委托经营或者校外供餐单位的，应当将反餐饮浪费作为重要评价指标，建立健全引进和退出机制。
分句条件义务
-/
def check_771c1fab33d0_13 : Branch := ⟨.d, "教育机构选择委托经营或者校外供餐单位的", "", "将反餐饮浪费作为重要评价指标，建立健全引进和退出机制", ""⟩
theorem rule_771c1fab33d0_13 (e) :
    evaluate check_771c1fab33d0_13 e = .opposed ↔ Violated check_771c1fab33d0_13 e :=
  conflict_iff _ _
example : tests check_771c1fab33d0_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第十五条（节选）　网络音视频服务提供者发现用户制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品音视频信息的，应当立即停止传输相关信息；
分句条件义务
-/
def check_771c1fab33d0_15 : Branch := ⟨.d, "网络音视频服务提供者发现用户制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品音视频信息的", "", "立即停止传输相关信息", ""⟩
theorem rule_771c1fab33d0_15 (e) :
    evaluate check_771c1fab33d0_15 e = .opposed ↔ Violated check_771c1fab33d0_15 e :=
  conflict_iff _ _
example : tests check_771c1fab33d0_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第十一条（节选）　既有城市公园不符合无障碍设施工程建设标准的，应当组织实施改造；
分句条件义务
-/
def check_44e3bef40776_11 : Branch := ⟨.d, "既有城市公园不符合无障碍设施工程建设标准的", "", "组织实施改造", ""⟩
theorem rule_44e3bef40776_11 (e) :
    evaluate check_44e3bef40776_11 e = .opposed ↔ Violated check_44e3bef40776_11 e :=
  conflict_iff _ _
example : tests check_44e3bef40776_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第十六条（节选）　在城市公园内开展健身、娱乐等活动的，应当在指定的区域和时间内进行，并遵守噪声污染防治和安全管理等规定。
条件下的两项义务
-/
def check_44e3bef40776_16 : Branch := ⟨.dd, "在城市公园内开展健身、娱乐等活动的", "", "在指定的区域和时间内进行", "遵守噪声污染防治和安全管理等规定"⟩
theorem rule_44e3bef40776_16 (e) :
    evaluate check_44e3bef40776_16 e = .opposed ↔ Violated check_44e3bef40776_16 e :=
  conflict_iff _ _
example : tests check_44e3bef40776_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第二十一条（节选）　市政、交通、电力、通讯、供热、供水、供气等工程项目影响绿化的，施工单位应当按照有关规定采取保护绿地和树木的措施，并在施工前告知绿化管理责任单位。
条件下的两项义务
-/
def check_4759872cec30_21 : Branch := ⟨.dd, "市政、交通、电力、通讯、供热、供水、供气等工程项目影响绿化的", "施工单位", "按照有关规定采取保护绿地和树木的措施", "在施工前告知绿化管理责任单位"⟩
theorem rule_4759872cec30_21 (e) :
    evaluate check_4759872cec30_21 e = .opposed ↔ Violated check_4759872cec30_21 e :=
  conflict_iff _ _
example : tests check_4759872cec30_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第十一条（节选）　建设、维修等活动结束后，应当及时清理场地，并恢复环境原貌。
条件下的两项义务
-/
def check_84e558ed9ea2_11 : Branch := ⟨.dd, "建设、维修等活动结束后", "", "及时清理场地", "恢复环境原貌"⟩
theorem rule_84e558ed9ea2_11 (e) :
    evaluate check_84e558ed9ea2_11 e = .opposed ↔ Violated check_84e558ed9ea2_11 e :=
  conflict_iff _ _
example : tests check_84e558ed9ea2_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第十四条（节选）　调整属于国有资产的公共服务设施或者城乡社区公共资源用途的，应当按照有关规定优先用于居家养老设施等养老服务设施。
分句条件义务
-/
def check_9cdedb8abc3d_14 : Branch := ⟨.d, "调整属于国有资产的公共服务设施或者城乡社区公共资源用途的", "", "按照有关规定优先用于居家养老设施等养老服务设施", ""⟩
theorem rule_9cdedb8abc3d_14 (e) :
    evaluate check_9cdedb8abc3d_14 e = .opposed ↔ Violated check_9cdedb8abc3d_14 e :=
  conflict_iff _ _
example : tests check_9cdedb8abc3d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第十五条（节选）　尚未制定规划的，应当符合市容和环境卫生主管部门规定的位置、体量、数量等要求。
分句条件义务
-/
def check_0a0afbdea6a5_15 : Branch := ⟨.d, "尚未制定规划的", "", "符合市容和环境卫生主管部门规定的位置、体量、数量等要求", ""⟩
theorem rule_0a0afbdea6a5_15 (e) :
    evaluate check_0a0afbdea6a5_15 e = .opposed ↔ Violated check_0a0afbdea6a5_15 e :=
  conflict_iff _ _
example : tests check_0a0afbdea6a5_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第十三条（节选）　经批准临时占用城市道路的，不得损坏城市道路；
分句条件禁止
-/
def check_6e6f0c4a01d3_13 : Branch := ⟨.b, "经批准临时占用城市道路的", "", "损坏城市道路", ""⟩
theorem rule_6e6f0c4a01d3_13 (e) :
    evaluate check_6e6f0c4a01d3_13 e = .opposed ↔ Violated check_6e6f0c4a01d3_13 e :=
  conflict_iff _ _
example : tests check_6e6f0c4a01d3_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第二十二条（节选）　需要临时封闭交通的，公安机关交通管理部门应当依法采取相应措施，并向社会公告。
条件下的两项义务
-/
def check_6e6f0c4a01d3_22 : Branch := ⟨.dd, "需要临时封闭交通的", "公安机关交通管理部门", "依法采取相应措施", "向社会公告"⟩
theorem rule_6e6f0c4a01d3_22 (e) :
    evaluate check_6e6f0c4a01d3_22 e = .opposed ↔ Violated check_6e6f0c4a01d3_22 e :=
  conflict_iff _ _
example : tests check_6e6f0c4a01d3_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第十二条（节选）　使用草原的单位和个人应当合理利用草原，不得超过县（市、区）人民政府草原主管部门核定的载畜量比例放牧。
义务与禁止
-/
def check_d2b66277f2e8_12 : Branch := ⟨.db, "", "使用草原的单位和个人", "合理利用草原", "超过县（市、区）人民政府草原主管部门核定的载畜量比例放牧"⟩
theorem rule_d2b66277f2e8_12 (e) :
    evaluate check_d2b66277f2e8_12 e = .opposed ↔ Violated check_d2b66277f2e8_12 e :=
  conflict_iff _ _
example : tests check_d2b66277f2e8_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
