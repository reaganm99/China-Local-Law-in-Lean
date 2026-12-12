import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第二十八条（节选）　市人大常委会在组织代表评议市人民政府及其部门和市中级人民法院、市人民检察院工作时，应当把代表建议、批评和意见办理工作情况作为评议的内容。
阶段义务
-/
def check_a35e949f4005_28 : Clause := .duty "市人大常委会在组织代表评议市人民政府及其部门和市中级人民法院、市人民检察院工作时" "" "把代表建议、批评和意见办理工作情况作为评议的内容"
theorem rule_a35e949f4005_28 (f : Key → Fact) :
    evaluate check_a35e949f4005_28 f = .opposed ↔ Opposed check_a35e949f4005_28 f :=
  opposed_iff _ _
example : probes check_a35e949f4005_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第二十五条（节选）　任免议案或者任免报告通过后，市人大常委会应当书面通知提名机关。
阶段义务
-/
def check_06b594e3f5ab_25 : Clause := .duty "任免议案或者任免报告通过后" "市人大常委会" "书面通知提名机关"
theorem rule_06b594e3f5ab_25 (f : Key → Fact) :
    evaluate check_06b594e3f5ab_25 f = .opposed ↔ Opposed check_06b594e3f5ab_25 f :=
  opposed_iff _ _
example : probes check_06b594e3f5ab_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第二十二条（节选）　市人民代表大会举行会议时，市人民代表大会代表应当出席。
阶段义务
-/
def check_89354d4785b3_22 : Clause := .duty "市人民代表大会举行会议时" "市人民代表大会代表" "出席"
theorem rule_89354d4785b3_22 (f : Key → Fact) :
    evaluate check_89354d4785b3_22 f = .opposed ↔ Opposed check_89354d4785b3_22 f :=
  opposed_iff _ _
example : probes check_89354d4785b3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第三十七条（节选）　财政经济委员会进行初步审查时，应当邀请市人民代表大会代表参加。
阶段义务
-/
def check_89354d4785b3_37 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请市人民代表大会代表参加"
theorem rule_89354d4785b3_37 (f : Key → Fact) :
    evaluate check_89354d4785b3_37 f = .opposed ↔ Opposed check_89354d4785b3_37 f :=
  opposed_iff _ _
example : probes check_89354d4785b3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市人民防空警报设施管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356
原文节选
第八条（节选）　警报设施建成后，市、县（市、区）人民防空主管部门应当及时向规划、公安、无线电管理、通信、供电等部门提供警报设施有关资料。
阶段义务
-/
def check_1e290012bfb2_8 : Clause := .duty "警报设施建成后" "市、县（市、区）人民防空主管部门" "及时向规划、公安、无线电管理、通信、供电等部门提供警报设施有关资料"
theorem rule_1e290012bfb2_8 (f : Key → Fact) :
    evaluate check_1e290012bfb2_8 f = .opposed ↔ Opposed check_1e290012bfb2_8 f :=
  opposed_iff _ _
example : probes check_1e290012bfb2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第十五条（节选）　业主大会依法作出决定后，业主委员会应当将业主大会的决定书面告知所在地的乡（镇）人民政府或者街道办事处。
阶段义务
-/
def check_a7b399073dfb_15 : Clause := .duty "业主大会依法作出决定后" "业主委员会" "将业主大会的决定书面告知所在地的乡（镇）人民政府或者街道办事处"
theorem rule_a7b399073dfb_15 (f : Key → Fact) :
    evaluate check_a7b399073dfb_15 f = .opposed ↔ Opposed check_a7b399073dfb_15 f :=
  opposed_iff _ _
example : probes check_a7b399073dfb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第八条（节选）　市人民政府组织编制城市总体规划时，应当安排与城市性质、规模和发展需要相适应的园林绿地面积。
阶段义务
-/
def check_29311054c9b5_8 : Clause := .duty "市人民政府组织编制城市总体规划时" "" "安排与城市性质、规模和发展需要相适应的园林绿地面积"
theorem rule_29311054c9b5_8 (f : Key → Fact) :
    evaluate check_29311054c9b5_8 f = .opposed ↔ Opposed check_29311054c9b5_8 f :=
  opposed_iff _ _
example : probes check_29311054c9b5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第十四条（节选）　在钻凿施工时，必须接受市温泉主管部门和有关部门的施工监督。
阶段义务
-/
def check_dd06532b5e90_14 : Clause := .duty "在钻凿施工时" "" "接受市温泉主管部门和有关部门的施工监督"
theorem rule_dd06532b5e90_14 (f : Key → Fact) :
    evaluate check_dd06532b5e90_14 f = .opposed ↔ Opposed check_dd06532b5e90_14 f :=
  opposed_iff _ _
example : probes check_dd06532b5e90_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第十三条（节选）　城市总体规划在报送审批前，应当先经同级人民代表大会常务委员会审议。
阶段义务
-/
def check_563a7d952d40_13 : Clause := .duty "城市总体规划在报送审批前" "" "先经同级人民代表大会常务委员会审议"
theorem rule_563a7d952d40_13 (f : Key → Fact) :
    evaluate check_563a7d952d40_13 f = .opposed ↔ Opposed check_563a7d952d40_13 f :=
  opposed_iff _ _
example : probes check_563a7d952d40_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第二十九条（节选）　建设单位或者个人在取得建设用地规划许可证后，应当在有效期内向国土资源主管部门申请办理用地手续。
阶段义务
-/
def check_563a7d952d40_29 : Clause := .duty "建设单位或者个人在取得建设用地规划许可证后" "" "在有效期内向国土资源主管部门申请办理用地手续"
theorem rule_563a7d952d40_29 (f : Key → Fact) :
    evaluate check_563a7d952d40_29 f = .opposed ↔ Opposed check_563a7d952d40_29 f :=
  opposed_iff _ _
example : probes check_563a7d952d40_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第三十六条（节选）　建设单位或者个人在组织建设工程竣工验收前，应当向城乡规划主管部门申请建设工程规划条件核实。
阶段义务
-/
def check_563a7d952d40_36 : Clause := .duty "建设单位或者个人在组织建设工程竣工验收前" "" "向城乡规划主管部门申请建设工程规划条件核实"
theorem rule_563a7d952d40_36 (f : Key → Fact) :
    evaluate check_563a7d952d40_36 f = .opposed ↔ Opposed check_563a7d952d40_36 f :=
  opposed_iff _ _
example : probes check_563a7d952d40_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第四十条（节选）　司法机关在拍卖规划区内土地使用权前，应当查明该地块的规划条件。
阶段义务
-/
def check_563a7d952d40_40 : Clause := .duty "司法机关在拍卖规划区内土地使用权前" "" "查明该地块的规划条件"
theorem rule_563a7d952d40_40 (f : Key → Fact) :
    evaluate check_563a7d952d40_40 f = .opposed ↔ Opposed check_563a7d952d40_40 f :=
  opposed_iff _ _
example : probes check_563a7d952d40_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第三十四条（节选）　可能影响城市公共供水设施安全的建设工程开工前，建设单位应当向供水企业查明地下供水管网情况。
阶段义务
-/
def check_d57f67a8d2c5_34 : Clause := .duty "可能影响城市公共供水设施安全的建设工程开工前" "建设单位" "向供水企业查明地下供水管网情况"
theorem rule_d57f67a8d2c5_34 (f : Key → Fact) :
    evaluate check_d57f67a8d2c5_34 f = .opposed ↔ Opposed check_d57f67a8d2c5_34 f :=
  opposed_iff _ _
example : probes check_d57f67a8d2c5_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第十一条（节选）　未经法定程序批准，任何单位和个人不得改变城市总体规划确定的公园用地。
批准或同意等前提
-/
def check_db2744900f6b_11 : Clause := .ban "未经法定程序批准" "任何单位和个人" "改变城市总体规划确定的公园用地"
theorem rule_db2744900f6b_11 (f : Key → Fact) :
    evaluate check_db2744900f6b_11 f = .opposed ↔ Opposed check_db2744900f6b_11 f :=
  opposed_iff _ _
example : probes check_db2744900f6b_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第十一条（节选）　广播电视设施管理单位依法从事广播电视设施建设、维护或者向用户提供服务等活动时，相关单位和个人应当支持配合。
阶段义务
-/
def check_30e244866e2f_11 : Clause := .duty "广播电视设施管理单位依法从事广播电视设施建设、维护或者向用户提供服务等活动时" "相关单位和个人" "支持配合"
theorem rule_30e244866e2f_11 (f : Key → Fact) :
    evaluate check_30e244866e2f_11 f = .opposed ↔ Opposed check_30e244866e2f_11 f :=
  opposed_iff _ _
example : probes check_30e244866e2f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第十六条（节选）　回填建筑垃圾时，建设单位、施工单位和建筑垃圾运输企业应当指派管理人员进行现场监督。
阶段义务
-/
def check_f4ed72f05a64_16 : Clause := .duty "回填建筑垃圾时" "建设单位、施工单位和建筑垃圾运输企业" "指派管理人员进行现场监督"
theorem rule_f4ed72f05a64_16 (f : Key → Fact) :
    evaluate check_f4ed72f05a64_16 f = .opposed ↔ Opposed check_f4ed72f05a64_16 f :=
  opposed_iff _ _
example : probes check_f4ed72f05a64_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第二十二条（节选）　在开展志愿服务活动时，志愿服务组织应当使用统一的志愿服务标识。
阶段义务
-/
def check_7493a0f21be0_22 : Clause := .duty "在开展志愿服务活动时" "志愿服务组织" "使用统一的志愿服务标识"
theorem rule_7493a0f21be0_22 (f : Key → Fact) :
    evaluate check_7493a0f21be0_22 f = .opposed ↔ Opposed check_7493a0f21be0_22 f :=
  opposed_iff _ _
example : probes check_7493a0f21be0_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第二十四条（节选）　组织抢险、救灾等可能存在高风险的志愿服务活动时，志愿服务组织应当为参加志愿服务的志愿者办理相应的人身保险。
阶段义务
-/
def check_7493a0f21be0_24 : Clause := .duty "组织抢险、救灾等可能存在高风险的志愿服务活动时" "志愿服务组织" "为参加志愿服务的志愿者办理相应的人身保险"
theorem rule_7493a0f21be0_24 (f : Key → Fact) :
    evaluate check_7493a0f21be0_24 f = .opposed ↔ Opposed check_7493a0f21be0_24 f :=
  opposed_iff _ _
example : probes check_7493a0f21be0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第八条（节选）　海事管理机构接到举报后，应当及时进行核实、处理。
阶段义务
-/
def check_229fb5a4feb6_8 : Clause := .duty "海事管理机构接到举报后" "" "及时进行核实、处理"
theorem rule_229fb5a4feb6_8 (f : Key → Fact) :
    evaluate check_229fb5a4feb6_8 f = .opposed ↔ Opposed check_229fb5a4feb6_8 f :=
  opposed_iff _ _
example : probes check_229fb5a4feb6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第十九条（节选）　船舶在锚地过驳作业时，应当在相应的生产作业锚地内进行。
阶段义务
-/
def check_229fb5a4feb6_19 : Clause := .duty "船舶在锚地过驳作业时" "" "在相应的生产作业锚地内进行"
theorem rule_229fb5a4feb6_19 (f : Key → Fact) :
    evaluate check_229fb5a4feb6_19 f = .opposed ↔ Opposed check_229fb5a4feb6_19 f :=
  opposed_iff _ _
example : probes check_229fb5a4feb6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第二十一条（节选）　施工结束后，建设单位应当清除碍航物。
阶段义务
-/
def check_229fb5a4feb6_21 : Clause := .duty "施工结束后" "建设单位" "清除碍航物"
theorem rule_229fb5a4feb6_21 (f : Key → Fact) :
    evaluate check_229fb5a4feb6_21 f = .opposed ↔ Opposed check_229fb5a4feb6_21 f :=
  opposed_iff _ _
example : probes check_229fb5a4feb6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第三十七条（节选）　船舶、海上设施发生溢油或者危险化学品事故时，其所有人、经营人或者管理人应当立即向海上搜救中心报告。
阶段义务
-/
def check_229fb5a4feb6_37 : Clause := .duty "船舶、海上设施发生溢油或者危险化学品事故时" "其所有人、经营人或者管理人" "立即向海上搜救中心报告"
theorem rule_229fb5a4feb6_37 (f : Key → Fact) :
    evaluate check_229fb5a4feb6_37 f = .opposed ↔ Opposed check_229fb5a4feb6_37 f :=
  opposed_iff _ _
example : probes check_229fb5a4feb6_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第四十条（节选）　港口、海上设施投入使用前，建设单位应当向海事管理机构报备泊位吨级、水深扫测图等与船舶安全航行、靠离泊有关的技术参数。
阶段义务
-/
def check_229fb5a4feb6_40 : Clause := .duty "港口、海上设施投入使用前" "建设单位" "向海事管理机构报备泊位吨级、水深扫测图等与船舶安全航行、靠离泊有关的技术参数"
theorem rule_229fb5a4feb6_40 (f : Key → Fact) :
    evaluate check_229fb5a4feb6_40 f = .opposed ↔ Opposed check_229fb5a4feb6_40 f :=
  opposed_iff _ _
example : probes check_229fb5a4feb6_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第三十七条（节选）　物业服务企业对物业共有部分进行维修、管理时，相关业主和使用人应当给予配合。
阶段义务
-/
def check_e2cc5eec283e_37 : Clause := .duty "物业服务企业对物业共有部分进行维修、管理时" "相关业主和使用人" "给予配合"
theorem rule_e2cc5eec283e_37 (f : Key → Fact) :
    evaluate check_e2cc5eec283e_37 f = .opposed ↔ Opposed check_e2cc5eec283e_37 f :=
  opposed_iff _ _
example : probes check_e2cc5eec283e_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第七条（节选）　统计检查员调离统计检查监督岗位时，应当交回行政执法证件。
阶段义务
-/
def check_92a800910462_7 : Clause := .duty "统计检查员调离统计检查监督岗位时" "" "交回行政执法证件"
theorem rule_92a800910462_7 (f : Key → Fact) :
    evaluate check_92a800910462_7 f = .opposed ↔ Opposed check_92a800910462_7 f :=
  opposed_iff _ _
example : probes check_92a800910462_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第三十八条（节选）　对轨道交通沿线的设施进行技术防护和监测时，沿线相关单位和个人应当配合。
阶段义务
-/
def check_c1c8ed7b74ac_38 : Clause := .duty "对轨道交通沿线的设施进行技术防护和监测时" "沿线相关单位和个人" "配合"
theorem rule_c1c8ed7b74ac_38 (f : Key → Fact) :
    evaluate check_c1c8ed7b74ac_38 f = .opposed ↔ Opposed check_c1c8ed7b74ac_38 f :=
  opposed_iff _ _
example : probes check_c1c8ed7b74ac_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
