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

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第二十条（节选）　携犬乘坐出租车的，应当征得驾驶员的同意；
分句条件义务
-/
def check_9526c430861e_20 : Branch := ⟨.d, "携犬乘坐出租车的", "", "征得驾驶员的同意", ""⟩
theorem rule_9526c430861e_20 (e) :
    evaluate check_9526c430861e_20 e = .opposed ↔ Violated check_9526c430861e_20 e :=
  conflict_iff _ _
example : tests check_9526c430861e_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第二十六条（节选）　法规案经主任会议决定列入常务委员会会议议程的，有关的专门委员会应当将报告或者审议意见印发常务委员会会议；
分句条件义务
-/
def check_4fb05441b184_26 : Branch := ⟨.d, "法规案经主任会议决定列入常务委员会会议议程的", "有关的专门委员会", "将报告或者审议意见印发常务委员会会议", ""⟩
theorem rule_4fb05441b184_26 (e) :
    evaluate check_4fb05441b184_26 e = .opposed ↔ Violated check_4fb05441b184_26 e :=
  conflict_iff _ _
example : tests check_4fb05441b184_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第十二条（节选）　因城市基础设施建设确需移动、改建管廊设施的，建设单位应当进行评估，并依法办理相关手续。
条件下的两项义务
-/
def check_34e5a026d9a4_12 : Branch := ⟨.dd, "因城市基础设施建设确需移动、改建管廊设施的", "建设单位", "进行评估", "依法办理相关手续"⟩
theorem rule_34e5a026d9a4_12 (e) :
    evaluate check_34e5a026d9a4_12 e = .opposed ↔ Violated check_34e5a026d9a4_12 e :=
  conflict_iff _ _
example : tests check_34e5a026d9a4_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第二十五条（节选）　影响管廊安全运行的，施工单位应当制定管廊安全保护方案，并与管廊运营单位签订安全协议。
条件下的两项义务
-/
def check_34e5a026d9a4_25 : Branch := ⟨.dd, "影响管廊安全运行的", "施工单位", "制定管廊安全保护方案", "与管廊运营单位签订安全协议"⟩
theorem rule_34e5a026d9a4_25 (e) :
    evaluate check_34e5a026d9a4_25 e = .opposed ↔ Violated check_34e5a026d9a4_25 e :=
  conflict_iff _ _
example : tests check_34e5a026d9a4_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第二十八条（节选）　管廊发生事故时，管廊运营单位和管线单位应当按照管廊应急预案开展应急抢险、抢修工作，并及时向市城市管理主管部门及相关部门报告。
条件下的两项义务
-/
def check_34e5a026d9a4_28 : Branch := ⟨.dd, "管廊发生事故时", "管廊运营单位和管线单位", "按照管廊应急预案开展应急抢险、抢修工作", "及时向市城市管理主管部门及相关部门报告"⟩
theorem rule_34e5a026d9a4_28 (e) :
    evaluate check_34e5a026d9a4_28 e = .opposed ↔ Violated check_34e5a026d9a4_28 e :=
  conflict_iff _ _
example : tests check_34e5a026d9a4_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第十七条（节选）　修改城市总体规划、镇总体规划前，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告；
条件下的两项义务
-/
def check_4c38efe96492_17 : Branch := ⟨.dd, "修改城市总体规划、镇总体规划前", "组织编制机关", "对原规划的实施情况进行总结", "向原审批机关报告"⟩
theorem rule_4c38efe96492_17 (e) :
    evaluate check_4c38efe96492_17 e = .opposed ↔ Violated check_4c38efe96492_17 e :=
  conflict_iff _ _
example : tests check_4c38efe96492_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第三十九条（节选）　城乡规划主管部门应当按照国家和自治区有关规定对建设工程的布局、造型、使用性质、配套设施、环境建设等是否符合建设用地规划许可和建设工程规划许可，应当拆除的房屋和临时建筑是否已经拆除进行核实。
两项明确义务
-/
def check_4c38efe96492_39 : Branch := ⟨.dd, "", "城乡规划主管部门", "按照国家和自治区有关规定对建设工程的布局、造型、使用性质、配套设施、环境建设等是否符合建设用地规划许可和建设工程规划许可", "拆除的房屋和临时建筑是否已经拆除进行核实"⟩
theorem rule_4c38efe96492_39 (e) :
    evaluate check_4c38efe96492_39 e = .opposed ↔ Violated check_4c38efe96492_39 e :=
  conflict_iff _ _
example : tests check_4c38efe96492_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第四十三条（节选）　被监督检查的单位或者个人应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_4c38efe96492_43 : Branch := ⟨.db, "", "被监督检查的单位或者个人", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_4c38efe96492_43 (e) :
    evaluate check_4c38efe96492_43 e = .opposed ↔ Violated check_4c38efe96492_43 e :=
  conflict_iff _ _
example : tests check_4c38efe96492_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第十二条（节选）　城市热力管道按照城市热力专项规划需要穿越单位、厂区或宅院时，相关单位和个人应当予以配合；
分句条件义务
-/
def check_b5316fb27c78_12 : Branch := ⟨.d, "城市热力管道按照城市热力专项规划需要穿越单位、厂区或宅院时", "相关单位和个人", "予以配合", ""⟩
theorem rule_b5316fb27c78_12 (e) :
    evaluate check_b5316fb27c78_12 e = .opposed ↔ Violated check_b5316fb27c78_12 e :=
  conflict_iff _ _
example : tests check_b5316fb27c78_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第十七条（节选）　进行可能影响城市热力设施安全的施工或其他活动的，应当事先征得城市热力行政主管部门和产权所有者同意，并按要求采取安全保护措施。
条件下的两项义务
-/
def check_b5316fb27c78_17 : Branch := ⟨.dd, "进行可能影响城市热力设施安全的施工或其他活动的", "", "事先征得城市热力行政主管部门和产权所有者同意", "按要求采取安全保护措施"⟩
theorem rule_b5316fb27c78_17 (e) :
    evaluate check_b5316fb27c78_17 e = .opposed ↔ Violated check_b5316fb27c78_17 e :=
  conflict_iff _ _
example : tests check_b5316fb27c78_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第九条（节选）　当事人拒绝签名、盖章或者不在现场的，应当由无利害关系的见证人签名或者盖章；
分句条件义务
-/
def check_bc659efdb77f_9 : Branch := ⟨.d, "当事人拒绝签名、盖章或者不在现场的", "", "由无利害关系的见证人签名或者盖章", ""⟩
theorem rule_bc659efdb77f_9 (e) :
    evaluate check_bc659efdb77f_9 e = .opposed ↔ Violated check_bc659efdb77f_9 e :=
  conflict_iff _ _
example : tests check_bc659efdb77f_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第十八条（节选）　因公共利益确需利用的，应当符合国家、自治区、本市有关标准和规范，不得影响树木正常生长和绿地功能使用。
条件下的义务与禁止
-/
def check_ac4ce39fa7fc_18 : Branch := ⟨.db, "因公共利益确需利用的", "", "符合国家、自治区、本市有关标准和规范", "影响树木正常生长和绿地功能使用"⟩
theorem rule_ac4ce39fa7fc_18 (e) :
    evaluate check_ac4ce39fa7fc_18 e = .opposed ↔ Violated check_ac4ce39fa7fc_18 e :=
  conflict_iff _ _
example : tests check_ac4ce39fa7fc_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第十七条（节选）　未按规定设计中水设施的，建设行政主管部门不得颁发建设工程许可证；
分句条件禁止
-/
def check_e2be91c522d3_17 : Branch := ⟨.b, "未按规定设计中水设施的", "建设行政主管部门", "颁发建设工程许可证", ""⟩
theorem rule_e2be91c522d3_17 (e) :
    evaluate check_e2be91c522d3_17 e = .opposed ↔ Violated check_e2be91c522d3_17 e :=
  conflict_iff _ _
example : tests check_e2be91c522d3_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第十八条（节选）　未予安装的，不得交付使用。
分句条件禁止
-/
def check_e2be91c522d3_18 : Branch := ⟨.b, "未予安装的", "", "交付使用", ""⟩
theorem rule_e2be91c522d3_18 (e) :
    evaluate check_e2be91c522d3_18 e = .opposed ↔ Violated check_e2be91c522d3_18 e :=
  conflict_iff _ _
example : tests check_e2be91c522d3_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第十四条（节选）　客运出租汽车经营者经营期届满需继续从事经营的，应当在经营期限届满六十日前，向原许可机关提出延续申请。
分句条件义务
-/
def check_1593c14a785c_14 : Branch := ⟨.d, "客运出租汽车经营者经营期届满需继续从事经营的", "", "在经营期限届满六十日前，向原许可机关提出延续申请", ""⟩
theorem rule_1593c14a785c_14 (e) :
    evaluate check_1593c14a785c_14 e = .opposed ↔ Violated check_1593c14a785c_14 e :=
  conflict_iff _ _
example : tests check_1593c14a785c_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第十三条（节选）　老旧小区没有养老设施或者现有设施未达到配建指标的，所在区（县）人民政府应当通过购置、置换、租赁等方式配置；
分句条件义务
-/
def check_8bd8b17d80c3_13 : Branch := ⟨.d, "老旧小区没有养老设施或者现有设施未达到配建指标的", "所在区（县）人民政府", "通过购置、置换、租赁等方式配置", ""⟩
theorem rule_8bd8b17d80c3_13 (e) :
    evaluate check_8bd8b17d80c3_13 e = .opposed ↔ Violated check_8bd8b17d80c3_13 e :=
  conflict_iff _ _
example : tests check_8bd8b17d80c3_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第十一条（节选）　经审查不符合民用建筑节能强制性标准的，市建设行政主管部门不得颁发施工许可证。
分句条件禁止
-/
def check_fcff33f0bec0_11 : Branch := ⟨.b, "经审查不符合民用建筑节能强制性标准的", "市建设行政主管部门", "颁发施工许可证", ""⟩
theorem rule_fcff33f0bec0_11 (e) :
    evaluate check_fcff33f0bec0_11 e = .opposed ↔ Violated check_fcff33f0bec0_11 e :=
  conflict_iff _ _
example : tests check_fcff33f0bec0_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第十三条（节选）　对不符合民用建筑节能强制性标准的，不得出具竣工验收合格报告。
分句条件禁止
-/
def check_fcff33f0bec0_13 : Branch := ⟨.b, "对不符合民用建筑节能强制性标准的", "", "出具竣工验收合格报告", ""⟩
theorem rule_fcff33f0bec0_13 (e) :
    evaluate check_fcff33f0bec0_13 e = .opposed ↔ Violated check_fcff33f0bec0_13 e :=
  conflict_iff _ _
example : tests check_fcff33f0bec0_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第十六条（节选）　保温工程在保修范围和保修期内发生质量问题的，施工单位应当履行保修义务，并对造成的损失依法承担赔偿责任。
条件下的两项义务
-/
def check_fcff33f0bec0_16 : Branch := ⟨.dd, "保温工程在保修范围和保修期内发生质量问题的", "施工单位", "履行保修义务", "对造成的损失依法承担赔偿责任"⟩
theorem rule_fcff33f0bec0_16 (e) :
    evaluate check_fcff33f0bec0_16 e = .opposed ↔ Violated check_fcff33f0bec0_16 e :=
  conflict_iff _ _
example : tests check_fcff33f0bec0_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第十九条（节选）　对不属本行政管理部门职权范围内的，应当告知咨询人向有关的行政管理部门咨询。
分句条件义务
-/
def check_55bb1cc815a9_19 : Branch := ⟨.d, "对不属本行政管理部门职权范围内的", "", "告知咨询人向有关的行政管理部门咨询", ""⟩
theorem rule_55bb1cc815a9_19 (e) :
    evaluate check_55bb1cc815a9_19 e = .opposed ↔ Violated check_55bb1cc815a9_19 e :=
  conflict_iff _ _
example : tests check_55bb1cc815a9_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第三十七条（节选）　行政事业性收费项目或者征收标准发生变化的，应当及时公布。
分句条件义务
-/
def check_55bb1cc815a9_37 : Branch := ⟨.d, "行政事业性收费项目或者征收标准发生变化的", "", "及时公布", ""⟩
theorem rule_55bb1cc815a9_37 (e) :
    evaluate check_55bb1cc815a9_37 e = .opposed ↔ Violated check_55bb1cc815a9_37 e :=
  conflict_iff _ _
example : tests check_55bb1cc815a9_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第四十三条（节选）　行政管理部门依法对企业财物采取查封、扣押、冻结、没收等强制措施的，应当依照法定程序进行，并严格控制范围和时限。
条件下的两项义务
-/
def check_55bb1cc815a9_43 : Branch := ⟨.dd, "行政管理部门依法对企业财物采取查封、扣押、冻结、没收等强制措施的", "", "依照法定程序进行", "严格控制范围和时限"⟩
theorem rule_55bb1cc815a9_43 (e) :
    evaluate check_55bb1cc815a9_43 e = .opposed ↔ Violated check_55bb1cc815a9_43 e :=
  conflict_iff _ _
example : tests check_55bb1cc815a9_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第六十五条（节选）　需要报经批准、备案的，应当依法办理。
分句条件义务
-/
def check_55bb1cc815a9_65 : Branch := ⟨.d, "需要报经批准、备案的", "", "依法办理", ""⟩
theorem rule_55bb1cc815a9_65 (e) :
    evaluate check_55bb1cc815a9_65 e = .opposed ↔ Violated check_55bb1cc815a9_65 e :=
  conflict_iff _ _
example : tests check_55bb1cc815a9_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第九条（节选）　新建、改建、扩建建筑物的，应当按照机动车停车场配建标准和设计规范，配建、补建机动车停车场。
分句条件义务
-/
def check_3d742c8d7643_9 : Branch := ⟨.d, "新建、改建、扩建建筑物的", "", "按照机动车停车场配建标准和设计规范，配建、补建机动车停车场", ""⟩
theorem rule_3d742c8d7643_9 (e) :
    evaluate check_3d742c8d7643_9 e = .opposed ↔ Violated check_3d742c8d7643_9 e :=
  conflict_iff _ _
example : tests check_3d742c8d7643_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第十三条（节选）　已配建的机动车停车场达不到改变功能后的配建停车泊位标准的，应当按改变功能后的标准配建机动车停车场或者停车泊位。
分句条件义务
-/
def check_3d742c8d7643_13 : Branch := ⟨.d, "已配建的机动车停车场达不到改变功能后的配建停车泊位标准的", "", "按改变功能后的标准配建机动车停车场或者停车泊位", ""⟩
theorem rule_3d742c8d7643_13 (e) :
    evaluate check_3d742c8d7643_13 e = .opposed ↔ Violated check_3d742c8d7643_13 e :=
  conflict_iff _ _
example : tests check_3d742c8d7643_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第二十六条（节选）　居住区内的专用停车场向社会公众提供有偿服务的，应当遵守物业管理法律、法规的规定；
分句条件义务
-/
def check_3d742c8d7643_26 : Branch := ⟨.d, "居住区内的专用停车场向社会公众提供有偿服务的", "", "遵守物业管理法律、法规的规定", ""⟩
theorem rule_3d742c8d7643_26 (e) :
    evaluate check_3d742c8d7643_26 e = .opposed ↔ Violated check_3d742c8d7643_26 e :=
  conflict_iff _ _
example : tests check_3d742c8d7643_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第十八条（节选）　未委托物业服务企业管理或者业主自行管理的，村（居）民委员会应当依法组织业主制定防火安全公约，进行防火安全检查。
分句条件义务
-/
def check_1750f1c76530_18 : Branch := ⟨.d, "未委托物业服务企业管理或者业主自行管理的", "村（居）民委员会", "依法组织业主制定防火安全公约，进行防火安全检查", ""⟩
theorem rule_1750f1c76530_18 (e) :
    evaluate check_1750f1c76530_18 e = .opposed ↔ Violated check_1750f1c76530_18 e :=
  conflict_iff _ _
example : tests check_1750f1c76530_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第二十八条（节选）　任何单位和个人不得扰乱火灾现场秩序，不得妨碍火灾原因调查；
两项禁止
-/
def check_1750f1c76530_28 : Branch := ⟨.bb, "", "任何单位和个人", "扰乱火灾现场秩序", "妨碍火灾原因调查"⟩
theorem rule_1750f1c76530_28 (e) :
    evaluate check_1750f1c76530_28 e = .opposed ↔ Violated check_1750f1c76530_28 e :=
  conflict_iff _ _
example : tests check_1750f1c76530_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第十九条（节选）　换届选举结束后，业主委员会应当及时将业主委员会印章、档案资料以及属于全体业主的财物等移交给新一届业主委员会；
分句条件义务
-/
def check_5a700e25ed78_19 : Branch := ⟨.d, "换届选举结束后", "业主委员会", "及时将业主委员会印章、档案资料以及属于全体业主的财物等移交给新一届业主委员会", ""⟩
theorem rule_5a700e25ed78_19 (e) :
    evaluate check_5a700e25ed78_19 e = .opposed ↔ Violated check_5a700e25ed78_19 e :=
  conflict_iff _ _
example : tests check_5a700e25ed78_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第二十四条（节选）　新建物业出售前，开发建设单位应当委托物业服务企业进行前期物业管理，并签订前期物业服务合同。
条件下的两项义务
-/
def check_5a700e25ed78_24 : Branch := ⟨.dd, "新建物业出售前", "开发建设单位", "委托物业服务企业进行前期物业管理", "签订前期物业服务合同"⟩
theorem rule_5a700e25ed78_24 (e) :
    evaluate check_5a700e25ed78_24 e = .opposed ↔ Violated check_5a700e25ed78_24 e :=
  conflict_iff _ _
example : tests check_5a700e25ed78_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第二十五条（节选）　购房人在购买新建房屋时，应当对前期物业服务合同和临时管理规约予以书面确认，并受其约束。
条件下的两项义务
-/
def check_5a700e25ed78_25 : Branch := ⟨.dd, "购房人在购买新建房屋时", "", "对前期物业服务合同和临时管理规约予以书面确认", "受其约束"⟩
theorem rule_5a700e25ed78_25 (e) :
    evaluate check_5a700e25ed78_25 e = .opposed ↔ Violated check_5a700e25ed78_25 e :=
  conflict_iff _ _
example : tests check_5a700e25ed78_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第三十七条（节选）　业主、业主大会、业主委员会、物业服务企业、专业经营单位、建设单位之间因物业管理发生争议的，应当自行协商解决；
分句条件义务
-/
def check_5a700e25ed78_37 : Branch := ⟨.d, "业主、业主大会、业主委员会、物业服务企业、专业经营单位、建设单位之间因物业管理发生争议的", "", "自行协商解决", ""⟩
theorem rule_5a700e25ed78_37 (e) :
    evaluate check_5a700e25ed78_37 e = .opposed ↔ Violated check_5a700e25ed78_37 e :=
  conflict_iff _ _
example : tests check_5a700e25ed78_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第四十一条（节选）　业主依法确需改变公共建筑和共用设施用途的，应当在依法办理有关手续后告知物业服务企业；
分句条件义务
-/
def check_5a700e25ed78_41 : Branch := ⟨.d, "业主依法确需改变公共建筑和共用设施用途的", "", "在依法办理有关手续后告知物业服务企业", ""⟩
theorem rule_5a700e25ed78_41 (e) :
    evaluate check_5a700e25ed78_41 e = .opposed ↔ Violated check_5a700e25ed78_41 e :=
  conflict_iff _ _
example : tests check_5a700e25ed78_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第十九条（节选）　当产品结构或者生产、用水工艺发生变化时，应当在半年内进行复测；
分句条件义务
-/
def check_6ecc7719b904_19 : Branch := ⟨.d, "当产品结构或者生产、用水工艺发生变化时", "", "在半年内进行复测", ""⟩
theorem rule_6ecc7719b904_19 (e) :
    evaluate check_6ecc7719b904_19 e = .opposed ↔ Violated check_6ecc7719b904_19 e :=
  conflict_iff _ _
example : tests check_6ecc7719b904_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第二十八条（节选）　遇到自然灾害等情形时，应当增加巡查、检查频次。
分句条件义务
-/
def check_5c8ff840c3c6_28 : Branch := ⟨.d, "遇到自然灾害等情形时", "", "增加巡查、检查频次", ""⟩
theorem rule_5c8ff840c3c6_28 (e) :
    evaluate check_5c8ff840c3c6_28 e = .opposed ↔ Violated check_5c8ff840c3c6_28 e :=
  conflict_iff _ _
example : tests check_5c8ff840c3c6_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第三十二条（节选）　因节假日、大型群众性活动等原因可能发生大客流时，城市轨道交通经营单位应当按照预案要求及时增加运力进行疏导；
分句条件义务
-/
def check_5c8ff840c3c6_32 : Branch := ⟨.d, "因节假日、大型群众性活动等原因可能发生大客流时", "城市轨道交通经营单位", "按照预案要求及时增加运力进行疏导", ""⟩
theorem rule_5c8ff840c3c6_32 (e) :
    evaluate check_5c8ff840c3c6_32 e = .opposed ↔ Violated check_5c8ff840c3c6_32 e :=
  conflict_iff _ _
example : tests check_5c8ff840c3c6_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文节选
第七条（节选）　公安机关交通管理部门及其交通警察执行职务时，应当加强道路交通安全法律、法规的宣传，并模范遵守道路交通安全法律、法规。
条件下的两项义务
-/
def check_3be8499e9693_7 : Branch := ⟨.dd, "公安机关交通管理部门及其交通警察执行职务时", "", "加强道路交通安全法律、法规的宣传", "模范遵守道路交通安全法律、法规"⟩
theorem rule_3be8499e9693_7 (e) :
    evaluate check_3be8499e9693_7 e = .opposed ↔ Violated check_3be8499e9693_7 e :=
  conflict_iff _ _
example : tests check_3be8499e9693_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第十五条（节选）　邮政企业、快递企业应当按照相关服务标准分拣邮件、快件，不得抛扔、踩踏或者以其他方式造成快件损毁。
义务与禁止
-/
def check_eb4dafc7cff9_15 : Branch := ⟨.db, "", "邮政企业、快递企业", "按照相关服务标准分拣邮件、快件", "抛扔、踩踏或者以其他方式造成快件损毁"⟩
theorem rule_eb4dafc7cff9_15 (e) :
    evaluate check_eb4dafc7cff9_15 e = .opposed ↔ Violated check_eb4dafc7cff9_15 e :=
  conflict_iff _ _
example : tests check_eb4dafc7cff9_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第十条（节选）　任何组织和个人不得侵占、损毁或擅自移动雷电监测和预警设施，不得危害雷电监测探测环境。
两项禁止
-/
def check_4dbf274a3075_10 : Branch := ⟨.bb, "", "任何组织和个人", "侵占、损毁或擅自移动雷电监测和预警设施", "危害雷电监测探测环境"⟩
theorem rule_4dbf274a3075_10 (e) :
    evaluate check_4dbf274a3075_10 e = .opposed ↔ Violated check_4dbf274a3075_10 e :=
  conflict_iff _ _
example : tests check_4dbf274a3075_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
