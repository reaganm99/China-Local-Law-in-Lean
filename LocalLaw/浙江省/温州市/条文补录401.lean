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

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第八条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经列入年度立法计划的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_e2036c93dbaf_8 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经列入年度立法计划的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_e2036c93dbaf_8 (f : Key → Fact) :
    evaluate check_e2036c93dbaf_8 f = .opposed ↔ Opposed check_e2036c93dbaf_8 f :=
  opposed_iff _ _
example : probes check_e2036c93dbaf_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第十二条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_e2036c93dbaf_12 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_e2036c93dbaf_12 (f : Key → Fact) :
    evaluate check_e2036c93dbaf_12 f = .opposed ↔ Opposed check_e2036c93dbaf_12 f :=
  opposed_iff _ _
example : probes check_e2036c93dbaf_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第二十五条（节选）　不列入会议议程的，应当向常务委员会报告或者向提案人说明。
条件义务
-/
def check_e2036c93dbaf_25 : Clause := .duty "不列入会议议程的" "" "向常务委员会报告或者向提案人说明"
theorem rule_e2036c93dbaf_25 (f : Key → Fact) :
    evaluate check_e2036c93dbaf_25 f = .opposed ↔ Opposed check_e2036c93dbaf_25 f :=
  opposed_iff _ _
example : probes check_e2036c93dbaf_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第三十七条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_e2036c93dbaf_37 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_e2036c93dbaf_37 (f : Key → Fact) :
    evaluate check_e2036c93dbaf_37 f = .opposed ↔ Opposed check_e2036c93dbaf_37 f :=
  opposed_iff _ _
example : probes check_e2036c93dbaf_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第五十二条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_e2036c93dbaf_52 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_e2036c93dbaf_52 (f : Key → Fact) :
    evaluate check_e2036c93dbaf_52 f = .opposed ↔ Opposed check_e2036c93dbaf_52 f :=
  opposed_iff _ _
example : probes check_e2036c93dbaf_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第八条（节选）　市、县（市）人民政府应当组织城乡规划、城市绿化等行政主管部门共同编制城市绿地系统规划，并纳入城市总体规划。
并列义务
-/
def check_ef31bf28e3d3_8 : Clause := .both "市、县（市）人民政府" "组织城乡规划、城市绿化等行政主管部门共同编制城市绿地系统规划" "纳入城市总体规划"
theorem rule_ef31bf28e3d3_8 (f : Key → Fact) :
    evaluate check_ef31bf28e3d3_8 f = .opposed ↔ Opposed check_ef31bf28e3d3_8 f :=
  opposed_iff _ _
example : probes check_ef31bf28e3d3_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第九条（节选）　因城市建设确需调整绿地控制线的，应当依法报原审批机关批准。
条件义务
-/
def check_ef31bf28e3d3_9 : Clause := .duty "因城市建设确需调整绿地控制线的" "" "依法报原审批机关批准"
theorem rule_ef31bf28e3d3_9 (f : Key → Fact) :
    evaluate check_ef31bf28e3d3_9 f = .opposed ↔ Opposed check_ef31bf28e3d3_9 f :=
  opposed_iff _ _
example : probes check_ef31bf28e3d3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第十五条（节选）　新种植行道树或者新建管线、设施的，应当保证树木与管线间的安全距离或者采取有效保护措施。
条件义务
-/
def check_ef31bf28e3d3_15 : Clause := .duty "新种植行道树或者新建管线、设施的" "" "保证树木与管线间的安全距离或者采取有效保护措施"
theorem rule_ef31bf28e3d3_15 (f : Key → Fact) :
    evaluate check_ef31bf28e3d3_15 f = .opposed ↔ Opposed check_ef31bf28e3d3_15 f :=
  opposed_iff _ _
example : probes check_ef31bf28e3d3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第十八条（节选）　绿化树木受损、死亡、缺株或者设施损坏的，应当及时补植、修复或者采取其他补救措施。
条件义务
-/
def check_ef31bf28e3d3_18 : Clause := .duty "绿化树木受损、死亡、缺株或者设施损坏的" "" "及时补植、修复或者采取其他补救措施"
theorem rule_ef31bf28e3d3_18 (f : Key → Fact) :
    evaluate check_ef31bf28e3d3_18 f = .opposed ↔ Opposed check_ef31bf28e3d3_18 f :=
  opposed_iff _ _
example : probes check_ef31bf28e3d3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第六条（节选）　公示的证照信息发生变更的，应当及时更新。
条件义务
-/
def check_a77f55251856_6 : Clause := .duty "公示的证照信息发生变更的" "" "及时更新"
theorem rule_a77f55251856_6 (f : Key → Fact) :
    evaluate check_a77f55251856_6 f = .opposed ↔ Opposed check_a77f55251856_6 f :=
  opposed_iff _ _
example : probes check_a77f55251856_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第十六条（节选）　相关部门应当按照国家、省、市有关规定保障信息安全，并对获取的商业秘密、个人信息予以保护。
并列义务
-/
def check_a77f55251856_16 : Clause := .both "相关部门" "按照国家、省、市有关规定保障信息安全" "对获取的商业秘密、个人信息予以保护"
theorem rule_a77f55251856_16 (f : Key → Fact) :
    evaluate check_a77f55251856_16 f = .opposed ↔ Opposed check_a77f55251856_16 f :=
  opposed_iff _ _
example : probes check_a77f55251856_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第十四条（节选）　新建项目涉及规划配套建设居家养老服务用房的，应当在国有建设用地使用权出让合同或者国有建设用地划拨决定书中明确建设要求。
条件义务
-/
def check_bbae76bc49ab_14 : Clause := .duty "新建项目涉及规划配套建设居家养老服务用房的" "" "在国有建设用地使用权出让合同或者国有建设用地划拨决定书中明确建设要求"
theorem rule_bbae76bc49ab_14 (f : Key → Fact) :
    evaluate check_bbae76bc49ab_14 f = .opposed ↔ Opposed check_bbae76bc49ab_14 f :=
  opposed_iff _ _
example : probes check_bbae76bc49ab_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第二十八条（节选）　居家养老服务机构应当配置自动体外除颤仪、急救箱（包）等应急救护器具设备，并定期做好维护工作。
并列义务
-/
def check_bbae76bc49ab_28 : Clause := .both "居家养老服务机构" "配置自动体外除颤仪、急救箱（包）等应急救护器具设备" "定期做好维护工作"
theorem rule_bbae76bc49ab_28 (f : Key → Fact) :
    evaluate check_bbae76bc49ab_28 f = .opposed ↔ Opposed check_bbae76bc49ab_28 f :=
  opposed_iff _ _
example : probes check_bbae76bc49ab_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第三十九条（节选）　县（市、区）人民政府、乡镇人民政府未依法履行居家养老服务工作职责的，上一级人民政府应当对其负责人进行约谈。
条件义务
-/
def check_bbae76bc49ab_39 : Clause := .duty "县（市、区）人民政府、乡镇人民政府未依法履行居家养老服务工作职责的" "上一级人民政府" "对其负责人进行约谈"
theorem rule_bbae76bc49ab_39 (f : Key → Fact) :
    evaluate check_bbae76bc49ab_39 f = .opposed ↔ Opposed check_bbae76bc49ab_39 f :=
  opposed_iff _ _
example : probes check_bbae76bc49ab_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第十四条（节选）　主要街道和重点区域的建筑物外立面进行装修的，建设单位或者个人应当向市、县（市）人民政府城乡规划主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_82ed56df4de1_14 : Clause := .duty "主要街道和重点区域的建筑物外立面进行装修的" "建设单位或者个人" "向市、县（市）人民政府城乡规划主管部门申请办理建设工程规划许可证"
theorem rule_82ed56df4de1_14 (f : Key → Fact) :
    evaluate check_82ed56df4de1_14 f = .opposed ↔ Opposed check_82ed56df4de1_14 f :=
  opposed_iff _ _
example : probes check_82ed56df4de1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第二十七条（节选）　户外设施出现外形污损、图文残缺、灯光显示不完整等影响市容以及存在安全隐患的，应当及时维修或者更换。
条件义务
-/
def check_82ed56df4de1_27 : Clause := .duty "户外设施出现外形污损、图文残缺、灯光显示不完整等影响市容以及存在安全隐患的" "" "及时维修或者更换"
theorem rule_82ed56df4de1_27 (f : Key → Fact) :
    evaluate check_82ed56df4de1_27 f = .opposed ↔ Opposed check_82ed56df4de1_27 f :=
  opposed_iff _ _
example : probes check_82ed56df4de1_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第七条（节选）　市、县（市）人民政府应当构建布局合理、设施配套、功能完备、安全高效的城镇道路体系，并在国土空间规划中明确道路等级、横断面、管位等内容。
并列义务
-/
def check_dc034aa30139_7 : Clause := .both "市、县（市）人民政府" "构建布局合理、设施配套、功能完备、安全高效的城镇道路体系" "在国土空间规划中明确道路等级、横断面、管位等内容"
theorem rule_dc034aa30139_7 (f : Key → Fact) :
    evaluate check_dc034aa30139_7 f = .opposed ↔ Opposed check_dc034aa30139_7 f :=
  opposed_iff _ _
example : probes check_dc034aa30139_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第十五条（节选）　市政设施养护、维修作业变动市政设施主体或者承重结构的，城乡建设主管部门应当依法开展建设工程质量和安全监督管理。
条件义务
-/
def check_dc034aa30139_15 : Clause := .duty "市政设施养护、维修作业变动市政设施主体或者承重结构的" "城乡建设主管部门" "依法开展建设工程质量和安全监督管理"
theorem rule_dc034aa30139_15 (f : Key → Fact) :
    evaluate check_dc034aa30139_15 f = .opposed ↔ Opposed check_dc034aa30139_15 f :=
  opposed_iff _ _
example : probes check_dc034aa30139_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第十七条（节选）　因埋设在城镇道路下的管线发生故障需要紧急抢修的，应急抢修单位应当及时告知城市管理部门或者市政设施养护维修单位。
条件义务
-/
def check_dc034aa30139_17 : Clause := .duty "因埋设在城镇道路下的管线发生故障需要紧急抢修的" "应急抢修单位" "及时告知城市管理部门或者市政设施养护维修单位"
theorem rule_dc034aa30139_17 (f : Key → Fact) :
    evaluate check_dc034aa30139_17 f = .opposed ↔ Opposed check_dc034aa30139_17 f :=
  opposed_iff _ _
example : probes check_dc034aa30139_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第十八条（节选）　依法依附城镇道路设置管线、杆线等设施的，设施产权人应当与城市管理部门签订协议明确设施拆除、迁移、改建责任承担等内容。
条件义务
-/
def check_dc034aa30139_18 : Clause := .duty "依法依附城镇道路设置管线、杆线等设施的" "设施产权人" "与城市管理部门签订协议明确设施拆除、迁移、改建责任承担等内容"
theorem rule_dc034aa30139_18 (f : Key → Fact) :
    evaluate check_dc034aa30139_18 f = .opposed ↔ Opposed check_dc034aa30139_18 f :=
  opposed_iff _ _
example : probes check_dc034aa30139_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第三十五条（节选）　公益性设施确需接用城镇照明设施电源的，应当征得城市管理部门或者其他管理单位同意并签订协议明确双方的权利和义务。
条件义务
-/
def check_dc034aa30139_35 : Clause := .duty "公益性设施确需接用城镇照明设施电源的" "" "征得城市管理部门或者其他管理单位同意并签订协议明确双方的权利和义务"
theorem rule_dc034aa30139_35 (f : Key → Fact) :
    evaluate check_dc034aa30139_35 f = .opposed ↔ Opposed check_dc034aa30139_35 f :=
  opposed_iff _ _
example : probes check_dc034aa30139_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第十一条（节选）　不符合水资源保护要求的，应当进行生态改造。
条件义务
-/
def check_081b90d7483a_11 : Clause := .duty "不符合水资源保护要求的" "" "进行生态改造"
theorem rule_081b90d7483a_11 (f : Key → Fact) :
    evaluate check_081b90d7483a_11 f = .opposed ↔ Opposed check_081b90d7483a_11 f :=
  opposed_iff _ _
example : probes check_081b90d7483a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第十条（节选）　市、县（市、区）发展改革、科技、水行政、农业农村等部门在行政监督管理过程中发现有关活动可能需要气象探测的，应当及时通报同级气象主管机构。
条件义务
-/
def check_a4f1dc7cdb2e_10 : Clause := .duty "市、县（市、区）发展改革、科技、水行政、农业农村等部门在行政监督管理过程中发现有关活动可能需要气象探测的" "" "及时通报同级气象主管机构"
theorem rule_a4f1dc7cdb2e_10 (f : Key → Fact) :
    evaluate check_a4f1dc7cdb2e_10 f = .opposed ↔ Opposed check_a4f1dc7cdb2e_10 f :=
  opposed_iff _ _
example : probes check_a4f1dc7cdb2e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第十四条（节选）　业主撤销对所推选的业主代表授权的，应当书面通知业主委员会。
条件义务
-/
def check_a02c5e47175c_14 : Clause := .duty "业主撤销对所推选的业主代表授权的" "" "书面通知业主委员会"
theorem rule_a02c5e47175c_14 (f : Key → Fact) :
    evaluate check_a02c5e47175c_14 f = .opposed ↔ Opposed check_a02c5e47175c_14 f :=
  opposed_iff _ _
example : probes check_a02c5e47175c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第四十三条（节选）　物业服务人将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的，应当告知业主委员会并向全体业主公示。
条件义务
-/
def check_a02c5e47175c_43 : Clause := .duty "物业服务人将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的" "" "告知业主委员会并向全体业主公示"
theorem rule_a02c5e47175c_43 (f : Key → Fact) :
    evaluate check_a02c5e47175c_43 f = .opposed ↔ Opposed check_a02c5e47175c_43 f :=
  opposed_iff _ _
example : probes check_a02c5e47175c_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第四十五条（节选）　业主对公布内容有异议的，物业服务人应当及时予以答复。
条件义务
-/
def check_a02c5e47175c_45 : Clause := .duty "业主对公布内容有异议的" "物业服务人" "及时予以答复"
theorem rule_a02c5e47175c_45 (f : Key → Fact) :
    evaluate check_a02c5e47175c_45 f = .opposed ↔ Opposed check_a02c5e47175c_45 f :=
  opposed_iff _ _
example : probes check_a02c5e47175c_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第四十七条（节选）　物业服务等级指引、成本信息和计价规则经评估需要调整的，应当及时调整、公布。
条件义务
-/
def check_a02c5e47175c_47 : Clause := .duty "物业服务等级指引、成本信息和计价规则经评估需要调整的" "" "及时调整、公布"
theorem rule_a02c5e47175c_47 (f : Key → Fact) :
    evaluate check_a02c5e47175c_47 f = .opposed ↔ Opposed check_a02c5e47175c_47 f :=
  opposed_iff _ _
example : probes check_a02c5e47175c_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第六十条（节选）　需要对业主委员会财务活动、物业专项维修资金、共用部位和共用设施设备经营收益等收支情况进行审计或者对离任的业主委员会成员进行经济责任审计的，应当由业主共同决定或者在业主大会议事规则、管理规约中规定。
条件义务
-/
def check_a02c5e47175c_60 : Clause := .duty "需要对业主委员会财务活动、物业专项维修资金、共用部位和共用设施设备经营收益等收支情况进行审计或者对离任的业主委员会成员进行经济责任审计的" "" "由业主共同决定或者在业主大会议事规则、管理规约中规定"
theorem rule_a02c5e47175c_60 (f : Key → Fact) :
    evaluate check_a02c5e47175c_60 f = .opposed ↔ Opposed check_a02c5e47175c_60 f :=
  opposed_iff _ _
example : probes check_a02c5e47175c_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第八条（节选）　重点保护区范围需要调整的，应当报相关县（市、区）人民政府批准并予以公布。
条件义务
-/
def check_0c1985eb45d7_8 : Clause := .duty "重点保护区范围需要调整的" "" "报相关县（市、区）人民政府批准并予以公布"
theorem rule_0c1985eb45d7_8 (f : Key → Fact) :
    evaluate check_0c1985eb45d7_8 f = .opposed ↔ Opposed check_0c1985eb45d7_8 f :=
  opposed_iff _ _
example : probes check_0c1985eb45d7_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文节选
第二十三条（节选）　既有住宅申请加装电梯的，应当满足建筑物结构安全、消防安全等要求。
条件义务
-/
def check_66a98cf0ce13_23 : Clause := .duty "既有住宅申请加装电梯的" "" "满足建筑物结构安全、消防安全等要求"
theorem rule_66a98cf0ce13_23 (f : Key → Fact) :
    evaluate check_66a98cf0ce13_23 f = .opposed ↔ Opposed check_66a98cf0ce13_23 f :=
  opposed_iff _ _
example : probes check_66a98cf0ce13_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第十一条（节选）　造成损失的，轨道交通建设单位或者运营单位应当依法赔偿。
条件义务
-/
def check_c206b574bfef_11 : Clause := .duty "造成损失的" "轨道交通建设单位或者运营单位" "依法赔偿"
theorem rule_c206b574bfef_11 (f : Key → Fact) :
    evaluate check_c206b574bfef_11 f = .opposed ↔ Opposed check_c206b574bfef_11 f :=
  opposed_iff _ _
example : probes check_c206b574bfef_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第十二条（节选）　轨道交通建设依法使用道路、其他市政设施的，产权人或者管理人应当提供必要的便利。
条件义务
-/
def check_c206b574bfef_12 : Clause := .duty "轨道交通建设依法使用道路、其他市政设施的" "产权人或者管理人" "提供必要的便利"
theorem rule_c206b574bfef_12 (f : Key → Fact) :
    evaluate check_c206b574bfef_12 f = .opposed ↔ Opposed check_c206b574bfef_12 f :=
  opposed_iff _ _
example : probes check_c206b574bfef_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第十三条（节选）　轨道交通建设需要查询市政设施、建（构）筑物以及管线等设施相关档案资料的，有关部门、产权单位应当依法提供。
条件义务
-/
def check_c206b574bfef_13 : Clause := .duty "轨道交通建设需要查询市政设施、建（构）筑物以及管线等设施相关档案资料的" "有关部门、产权单位" "依法提供"
theorem rule_c206b574bfef_13 (f : Key → Fact) :
    evaluate check_c206b574bfef_13 f = .opposed ↔ Opposed check_c206b574bfef_13 f :=
  opposed_iff _ _
example : probes check_c206b574bfef_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第二十条（节选）　市交通运输主管部门应当组织制定轨道交通运营服务规范，并向社会公布。
并列义务
-/
def check_c206b574bfef_20 : Clause := .both "市交通运输主管部门" "组织制定轨道交通运营服务规范" "向社会公布"
theorem rule_c206b574bfef_20 (f : Key → Fact) :
    evaluate check_c206b574bfef_20 f = .opposed ↔ Opposed check_c206b574bfef_20 f :=
  opposed_iff _ _
example : probes check_c206b574bfef_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第二十四条（节选）　乘客超程乘车的，应当补交超过部分的票款。
条件义务
-/
def check_c206b574bfef_24 : Clause := .duty "乘客超程乘车的" "" "补交超过部分的票款"
theorem rule_c206b574bfef_24 (f : Key → Fact) :
    evaluate check_c206b574bfef_24 f = .opposed ↔ Opposed check_c206b574bfef_24 f :=
  opposed_iff _ _
example : probes check_c206b574bfef_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第二十七条（节选）　市公安机关应当加强对轨道交通安全检查工作的指导、检查和监督，并依法处理安全检查中发现的违法行为。
并列义务
-/
def check_c206b574bfef_27 : Clause := .both "市公安机关" "加强对轨道交通安全检查工作的指导、检查和监督" "依法处理安全检查中发现的违法行为"
theorem rule_c206b574bfef_27 (f : Key → Fact) :
    evaluate check_c206b574bfef_27 f = .opposed ↔ Opposed check_c206b574bfef_27 f :=
  opposed_iff _ _
example : probes check_c206b574bfef_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第三十五条（节选）　轨道交通用地范围及其空间内设置广告、商业设施的，不得影响轨道交通的运营安全。
条件禁止
-/
def check_c206b574bfef_35 : Clause := .ban "轨道交通用地范围及其空间内设置广告、商业设施的" "" "影响轨道交通的运营安全"
theorem rule_c206b574bfef_35 (f : Key → Fact) :
    evaluate check_c206b574bfef_35 f = .opposed ↔ Opposed check_c206b574bfef_35 f :=
  opposed_iff _ _
example : probes check_c206b574bfef_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《龙港市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
原文节选
第九条（节选）　龙港市人民政府及其有关部门应当对委托社区自治组织、其他社会力量承担的事项进行业务指导和监督评估，并给予必要的保障。
并列义务
-/
def check_54ff592ae76a_9 : Clause := .both "龙港市人民政府及其有关部门" "对委托社区自治组织、其他社会力量承担的事项进行业务指导和监督评估" "给予必要的保障"
theorem rule_54ff592ae76a_9 (f : Key → Fact) :
    evaluate check_54ff592ae76a_9 f = .opposed ↔ Opposed check_54ff592ae76a_9 f :=
  opposed_iff _ _
example : probes check_54ff592ae76a_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
