import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第二十一条（节选）　开发区内的企业歇业，应当按照法定程序清算企业的资产和债权债务，并办理有关歇业手续和注销登记手续；
并列行为核对
-/
def check_aaf19dfc6b17_21 : Rule := ⟨"开发区内的企业歇业，", "按照法定程序清算企业的资产和债权债务", .none, "办理有关歇业手续和注销登记手续"⟩
theorem rule_aaf19dfc6b17_21 (e : Evidence) :
    review check_aaf19dfc6b17_21 e = .met ↔ fulfilled check_aaf19dfc6b17_21 e :=
  met_iff check_aaf19dfc6b17_21 e
example : tests check_aaf19dfc6b17_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第六条（节选）　市和有关区（县、市）人民政府应当坚持预防为主、防治结合、综合治理的原则，制定余姚江水环境保护目标和年度实施计划，并组织实施。
并列行为核对
-/
def check_9ffaadf3ac04_6 : Rule := ⟨"市和有关区（县、市）人民政府", "坚持预防为主、防治结合、综合治理的原则，制定余姚江水环境保护目标和年度实施计划", .none, "组织实施"⟩
theorem rule_9ffaadf3ac04_6 (e : Evidence) :
    review check_9ffaadf3ac04_6 e = .met ↔ fulfilled check_9ffaadf3ac04_6 e :=
  met_iff check_9ffaadf3ac04_6 e
example : tests check_9ffaadf3ac04_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第十三条（节选）　市和有关区（县、市）人民政府应当依法编制城镇污水处理设施建设专项规划和农村生活污水治理专项规划并组织实施。
并列行为核对
-/
def check_9ffaadf3ac04_13 : Rule := ⟨"市和有关区（县、市）人民政府", "依法编制城镇污水处理设施建设专项规划和农村生活污水治理专项规划", .none, "组织实施"⟩
theorem rule_9ffaadf3ac04_13 (e : Evidence) :
    review check_9ffaadf3ac04_13 e = .met ↔ fulfilled check_9ffaadf3ac04_13 e :=
  met_iff check_9ffaadf3ac04_13 e
example : tests check_9ffaadf3ac04_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第八条（节选）　新建、改建、扩建各类建筑物，应当按照有关设计规范和建设工程停车配建指标规定配建、增建停车场，并划定公共停车位与专用停车位的区域。
并列行为核对
-/
def check_26dac7a75827_8 : Rule := ⟨"新建、改建、扩建各类建筑物，", "按照有关设计规范和建设工程停车配建指标规定配建、增建停车场", .none, "划定公共停车位与专用停车位的区域"⟩
theorem rule_26dac7a75827_8 (e : Evidence) :
    review check_26dac7a75827_8 e = .met ↔ fulfilled check_26dac7a75827_8 e :=
  met_iff check_26dac7a75827_8 e
example : tests check_26dac7a75827_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第九条（节选）　市和区县（市）再生资源回收、利用主管部门应当会同发展和改革、自然资源和规划、生态环境保护、住房和城乡建设、市容环境卫生等主管部门，组织编制再生资源回收、利用行业发展规划，并报本级人民政府批准后公布实施。
并列行为核对
-/
def check_d560f8826a40_9 : Rule := ⟨"市和区县（市）再生资源回收、利用主管部门", "会同发展和改革、自然资源和规划、生态环境保护、住房和城乡建设、市容环境卫生等主管部门，组织编制再生资源回收、利用行业发展规划", .none, "报本级人民政府批准后公布实施"⟩
theorem rule_d560f8826a40_9 (e : Evidence) :
    review check_d560f8826a40_9 e = .met ↔ fulfilled check_d560f8826a40_9 e :=
  met_iff check_d560f8826a40_9 e
example : tests check_d560f8826a40_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第十条（节选）　绿化建设应当按照设计方案进行，并遵守绿化技术规程，
并列行为核对
-/
def check_c6b6ef9adba5_10 : Rule := ⟨"绿化建设", "按照设计方案进行", .none, "遵守绿化技术规程"⟩
theorem rule_c6b6ef9adba5_10 (e : Evidence) :
    review check_c6b6ef9adba5_10 e = .met ↔ fulfilled check_c6b6ef9adba5_10 e :=
  met_iff check_c6b6ef9adba5_10 e
example : tests check_c6b6ef9adba5_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第十一条（节选）　集镇和基本建设项目的绿化设计，应当经林业行政主管部门审查并签署意见。
并列行为核对
-/
def check_c6b6ef9adba5_11 : Rule := ⟨"集镇和基本建设项目的绿化设计，", "经林业行政主管部门审查", .none, "签署意见"⟩
theorem rule_c6b6ef9adba5_11 (e : Evidence) :
    review check_c6b6ef9adba5_11 e = .met ↔ fulfilled check_c6b6ef9adba5_11 e :=
  met_iff check_c6b6ef9adba5_11 e
example : tests check_c6b6ef9adba5_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第十八条（节选）　承担绿化责任和任务的部门、单位，应当安排必要的绿化建设及养护资金，并保证绿化建设及养护资金专款专用。
并列行为核对
-/
def check_c6b6ef9adba5_18 : Rule := ⟨"承担绿化责任和任务的部门、单位，", "安排必要的绿化建设及养护资金", .none, "保证绿化建设及养护资金专款专用"⟩
theorem rule_c6b6ef9adba5_18 (e : Evidence) :
    review check_c6b6ef9adba5_18 e = .met ↔ fulfilled check_c6b6ef9adba5_18 e :=
  met_iff check_c6b6ef9adba5_18 e
example : tests check_c6b6ef9adba5_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第二十六条（节选）　单位承租住房作为集体宿舍供本单位职工居住的，应当履行与出租人相同的安全管理职责，并建立安全管理制度，
并列行为核对
-/
def check_51ede8742c23_26 : Rule := ⟨"单位承租住房作为集体宿舍供本单位职工居住的，", "履行与出租人相同的安全管理职责", .none, "建立安全管理制度"⟩
theorem rule_51ede8742c23_26 (e : Evidence) :
    review check_51ede8742c23_26 e = .met ↔ fulfilled check_51ede8742c23_26 e :=
  met_iff check_51ede8742c23_26 e
example : tests check_51ede8742c23_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第十五条（节选）　地方性法规草案中的执法主体、职责划分、经费保障等重要内容存在较大分歧意见的，提案人应当在提请审议前进行协调处理并作出明确规定。
并列行为核对
-/
def check_ff1c158752a9_15 : Rule := ⟨"地方性法规草案中的执法主体、职责划分、经费保障等重要内容存在较大分歧意见的，提案人", "在提请审议前进行协调处理", .none, "作出明确规定"⟩
theorem rule_ff1c158752a9_15 (e : Evidence) :
    review check_ff1c158752a9_15 e = .met ↔ fulfilled check_ff1c158752a9_15 e :=
  met_iff check_ff1c158752a9_15 e
example : tests check_ff1c158752a9_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第十九条（节选）　历史文化名城、街区、名镇、名村保护规划实施过程中，保护规划确需修改的，住房和城乡建设主管部门应当开展专家论证，并按照原审批程序报送审批和公布。
并列行为核对
-/
def check_584f3ba643b1_19 : Rule := ⟨"历史文化名城、街区、名镇、名村保护规划实施过程中，保护规划确需修改的，住房和城乡建设主管部门", "开展专家论证", .none, "按照原审批程序报送审批和公布"⟩
theorem rule_584f3ba643b1_19 (e : Evidence) :
    review check_584f3ba643b1_19 e = .met ↔ fulfilled check_584f3ba643b1_19 e :=
  met_iff check_584f3ba643b1_19 e
example : tests check_584f3ba643b1_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第二十一条（节选）　养护责任人应当按照养护协议和技术规范开展日常养护，防范和制止损害古树名木的行为，及时向古树名木主管部门报告古树名木遭受损害、生长异常、疑似死亡等情况，并接受古树名木主管部门的监督指导。
并列行为核对
-/
def check_e3bf2e6c2ac3_21 : Rule := ⟨"养护责任人", "按照养护协议和技术规范开展日常养护，防范和制止损害古树名木的行为，及时向古树名木主管部门报告古树名木遭受损害、生长异常、疑似死亡等情况", .none, "接受古树名木主管部门的监督指导"⟩
theorem rule_e3bf2e6c2ac3_21 (e : Evidence) :
    review check_e3bf2e6c2ac3_21 e = .met ↔ fulfilled check_e3bf2e6c2ac3_21 e :=
  met_iff check_e3bf2e6c2ac3_21 e
example : tests check_e3bf2e6c2ac3_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第十一条（节选）　市和区（县、市）网格化主管单位应当会同有关部门，在网格化服务管理事项范围内编制、调整网格化服务管理事项清单（以下简称清单），并向社会公布。
并列公开核对
-/
def check_17b46ae77474_11 : Rule := ⟨"市和区（县、市）网格化主管单位", "会同有关部门，在网格化服务管理事项范围内编制、调整网格化服务管理事项清单（以下简称清单）", .audience "向社会", "公布"⟩
theorem rule_17b46ae77474_11 (e : Evidence) :
    review check_17b46ae77474_11 e = .met ↔ fulfilled check_17b46ae77474_11 e :=
  met_iff check_17b46ae77474_11 e
example : tests check_17b46ae77474_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第十二条（节选）　排水管道雨水口应当具备符合相关规定的垃圾拦截功能，并在满足防汛要求的前提下，
并列行为核对
-/
def check_6ce645655e0c_12 : Rule := ⟨"排水管道雨水口", "具备符合相关规定的垃圾拦截功能", .none, "在满足防汛要求的前提下"⟩
theorem rule_6ce645655e0c_12 (e : Evidence) :
    review check_6ce645655e0c_12 e = .met ↔ fulfilled check_6ce645655e0c_12 e :=
  met_iff check_6ce645655e0c_12 e
example : tests check_6ce645655e0c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第二十六条（节选）　城市更新中应当同步对市政基础、公共安全、公共服务等设施开展智能化改造，通过安装智能感知设备、完善智能监控系统等途径，实现智慧运行，并运用物联网、云计算、大数据、空间地理信息集成等智能计算技术，
并列行为核对
-/
def check_f29068d5e79f_26 : Rule := ⟨"城市更新中", "同步对市政基础、公共安全、公共服务等设施开展智能化改造，通过安装智能感知设备、完善智能监控系统等途径，实现智慧运行", .none, "运用物联网、云计算、大数据、空间地理信息集成等智能计算技术"⟩
theorem rule_f29068d5e79f_26 (e : Evidence) :
    review check_f29068d5e79f_26 e = .met ↔ fulfilled check_f29068d5e79f_26 e :=
  met_iff check_f29068d5e79f_26 e
example : tests check_f29068d5e79f_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第五十二条（节选）　市和区（县、市）人民政府及其有关部门在城市更新工作中，应当依法履行重大行政决策程序，听取各方意见建议，接受公众监督，并对城市更新规划和计划的落实等进行评估。
并列行为核对
-/
def check_f29068d5e79f_52 : Rule := ⟨"市和区（县、市）人民政府及其有关部门在城市更新工作中，", "依法履行重大行政决策程序，听取各方意见建议，接受公众监督", .none, "对城市更新规划和计划的落实等进行评估"⟩
theorem rule_f29068d5e79f_52 (e : Evidence) :
    review check_f29068d5e79f_52 e = .met ↔ fulfilled check_f29068d5e79f_52 e :=
  met_iff check_f29068d5e79f_52 e
example : tests check_f29068d5e79f_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第三十六条（节选）　街道社区卫生服务中心应当根据实际需求设置急诊科室，并在满足应对突发公共卫生事件和辖区内居民医疗救治需要的前提下，
并列行为核对
-/
def check_13ec7d6d111d_36 : Rule := ⟨"街道社区卫生服务中心", "根据实际需求设置急诊科室", .none, "在满足应对突发公共卫生事件和辖区内居民医疗救治需要的前提下"⟩
theorem rule_13ec7d6d111d_36 (e : Evidence) :
    review check_13ec7d6d111d_36 e = .met ↔ fulfilled check_13ec7d6d111d_36 e :=
  met_iff check_13ec7d6d111d_36 e
example : tests check_13ec7d6d111d_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第三十七条（节选）　市和县（市）区人民政府教育督导机构，应当对学前教育发展规划及其布局专项规划的制定与落实、经费的投入与使用、等级评定、卫生保健、保育教育质量、管理水平、从业人员待遇、安全保卫等事项进行督导，并纳入年度教育工作督导考核范围。
并列行为核对
-/
def check_7fec29b3729d_37 : Rule := ⟨"市和县（市）区人民政府教育督导机构，", "对学前教育发展规划及其布局专项规划的制定与落实、经费的投入与使用、等级评定、卫生保健、保育教育质量、管理水平、从业人员待遇、安全保卫等事项进行督导", .none, "纳入年度教育工作督导考核范围"⟩
theorem rule_7fec29b3729d_37 (e : Evidence) :
    review check_7fec29b3729d_37 e = .met ↔ fulfilled check_7fec29b3729d_37 e :=
  met_iff check_7fec29b3729d_37 e
example : tests check_7fec29b3729d_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第二十三条（节选）　用人单位制定涉及职工切身利益的规章制度或作出重大决策时，应当听取工会的意见，并对工会提出的建议和意见，
并列行为核对
-/
def check_832f856add25_23 : Rule := ⟨"用人单位制定涉及职工切身利益的规章制度或作出重大决策时，", "听取工会的意见", .none, "对工会提出的建议和意见"⟩
theorem rule_832f856add25_23 (e : Evidence) :
    review check_832f856add25_23 e = .met ↔ fulfilled check_832f856add25_23 e :=
  met_iff check_832f856add25_23 e
example : tests check_832f856add25_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第五十八条（节选）　城市道路的环境卫生责任人和公共场所的经营管理单位，应当按照规定的标准设置公共厕所、垃圾容器、废物箱及其他配套的公共环境卫生设施，并保持干净整洁和正常使用。
并列行为核对
-/
def check_df9634484fae_58 : Rule := ⟨"城市道路的环境卫生责任人和公共场所的经营管理单位，", "按照规定的标准设置公共厕所、垃圾容器、废物箱及其他配套的公共环境卫生设施", .none, "保持干净整洁和正常使用"⟩
theorem rule_df9634484fae_58 (e : Evidence) :
    review check_df9634484fae_58 e = .met ↔ fulfilled check_df9634484fae_58 e :=
  met_iff check_df9634484fae_58 e
example : tests check_df9634484fae_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第二十九条（节选）　2.船舶应当安装安全管理监控、电子信息装置等设施设备并保持正常规范使用；
并列行为核对
-/
def check_4308aac2db1e_29 : Rule := ⟨"2.船舶", "安装安全管理监控、电子信息装置等设施设备", .none, "保持正常规范使用"⟩
theorem rule_4308aac2db1e_29 (e : Evidence) :
    review check_4308aac2db1e_29 e = .met ↔ fulfilled check_4308aac2db1e_29 e :=
  met_iff check_4308aac2db1e_29 e
example : tests check_4308aac2db1e_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第十一条（节选）　慈善组织开展公开募捐，应当依法取得公开募捐资格，制定募捐方案，并在开展募捐活动前报办理其登记的民政部门备案；
并列行为核对
-/
def check_f432637d663b_11 : Rule := ⟨"慈善组织开展公开募捐，", "依法取得公开募捐资格，制定募捐方案", .none, "在开展募捐活动前报办理其登记的民政部门备案"⟩
theorem rule_f432637d663b_11 (e : Evidence) :
    review check_f432637d663b_11 e = .met ↔ fulfilled check_f432637d663b_11 e :=
  met_iff check_f432637d663b_11 e
example : tests check_f432637d663b_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第十六条（节选）　收取中介服务费应当出具市税务部门统一印制的发票，并依法纳税。
并列依据核对
-/
def check_985123821291_16 : Rule := ⟨"收取中介服务费", "出具市税务部门统一印制的发票", .legalBasis "依法", "纳税"⟩
theorem rule_985123821291_16 (e : Evidence) :
    review check_985123821291_16 e = .met ↔ fulfilled check_985123821291_16 e :=
  met_iff check_985123821291_16 e
example : tests check_985123821291_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第十二条（节选）　市和县（市）区人民政府对全国重点文物保护单位和其他规模较大的文物保护单位，应当组织文物、民族宗教、规划等有关部门，编制专门的保护规划，并公告施行。
并列行为核对
-/
def check_0620c51a80d2_12 : Rule := ⟨"市和县（市）区人民政府对全国重点文物保护单位和其他规模较大的文物保护单位，", "组织文物、民族宗教、规划等有关部门，编制专门的保护规划", .none, "公告施行"⟩
theorem rule_0620c51a80d2_12 (e : Evidence) :
    review check_0620c51a80d2_12 e = .met ↔ fulfilled check_0620c51a80d2_12 e :=
  met_iff check_0620c51a80d2_12 e
example : tests check_0620c51a80d2_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第二十四条（节选）　旅游景区质量等级标牌应当放置在主要入口最明显位置，并在对外宣传资料中正确标明其等级。
并列行为核对
-/
def check_3973bc4a6843_24 : Rule := ⟨"旅游景区质量等级标牌", "放置在主要入口最明显位置", .none, "在对外宣传资料中正确标明其等级"⟩
theorem rule_3973bc4a6843_24 (e : Evidence) :
    review check_3973bc4a6843_24 e = .met ↔ fulfilled check_3973bc4a6843_24 e :=
  met_iff check_3973bc4a6843_24 e
example : tests check_3973bc4a6843_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第二十七条（节选）　在旅游景区内从事商业经营活动的单位及个人，应当依法登记，按照核定的营业地点、经营范围开展经营活动，并接受有关部门的监督管理。
并列行为核对
-/
def check_3973bc4a6843_27 : Rule := ⟨"在旅游景区内从事商业经营活动的单位及个人，", "依法登记，按照核定的营业地点、经营范围开展经营活动", .none, "接受有关部门的监督管理"⟩
theorem rule_3973bc4a6843_27 (e : Evidence) :
    review check_3973bc4a6843_27 e = .met ↔ fulfilled check_3973bc4a6843_27 e :=
  met_iff check_3973bc4a6843_27 e
example : tests check_3973bc4a6843_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第十九条（节选）　公墓经营单位在市区设置销售处，应当向销售处设置地工商行政管理部门申领营业执照，并向设置地民政部门备案。
并列行为核对
-/
def check_75aea8d96bfc_19 : Rule := ⟨"公墓经营单位在市区设置销售处，", "向销售处设置地工商行政管理部门申领营业执照", .none, "向设置地民政部门备案"⟩
theorem rule_75aea8d96bfc_19 (e : Evidence) :
    review check_75aea8d96bfc_19 e = .met ↔ fulfilled check_75aea8d96bfc_19 e :=
  met_iff check_75aea8d96bfc_19 e
example : tests check_75aea8d96bfc_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第二十四条（节选）　禁坟区内迁移的坟墓，应当凭镇（乡）人民政府出具的证明，迁入就近的公墓或公益性墓地并按照规定的墓穴占地面积埋葬。
并列行为核对
-/
def check_75aea8d96bfc_24 : Rule := ⟨"禁坟区内迁移的坟墓，", "凭镇（乡）人民政府出具的证明，迁入就近的公墓或公益性墓地", .none, "按照规定的墓穴占地面积埋葬"⟩
theorem rule_75aea8d96bfc_24 (e : Evidence) :
    review check_75aea8d96bfc_24 e = .met ↔ fulfilled check_75aea8d96bfc_24 e :=
  met_iff check_75aea8d96bfc_24 e
example : tests check_75aea8d96bfc_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第十五条（节选）　民办学校发布的招生简章和招生广告，应当客观、真实、准确，载明学校名称、学校性质、培养目标、办学层次、专业设置、办学形式、办学地址、收费标准、证书发放等有关事项，并在发布前报审批机关备案。
并列行为核对
-/
def check_3ee3c60b51c1_15 : Rule := ⟨"民办学校发布的招生简章和招生广告，", "客观、真实、准确，载明学校名称、学校性质、培养目标、办学层次、专业设置、办学形式、办学地址、收费标准、证书发放等有关事项", .none, "在发布前报审批机关备案"⟩
theorem rule_3ee3c60b51c1_15 (e : Evidence) :
    review check_3ee3c60b51c1_15 e = .met ↔ fulfilled check_3ee3c60b51c1_15 e :=
  met_iff check_3ee3c60b51c1_15 e
example : tests check_3ee3c60b51c1_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第七条（节选）　开发利用水资源，应当服从防洪的总体安排,兼顾上下游、左右岸和地区之间的利益，充分发挥水资源的综合效益，并按照规定权限由县级以上水行政主管部门会同有关部门统一进行综合科学考察和评价。
并列行为核对
-/
def check_684860845023_7 : Rule := ⟨"开发利用水资源，", "服从防洪的总体安排,兼顾上下游、左右岸和地区之间的利益，充分发挥水资源的综合效益", .none, "按照规定权限由县级以上水行政主管部门会同有关部门统一进行综合科学考察和评价"⟩
theorem rule_684860845023_7 (e : Evidence) :
    review check_684860845023_7 e = .met ↔ fulfilled check_684860845023_7 e :=
  met_iff check_684860845023_7 e
example : tests check_684860845023_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第十三条（节选）　区县（市）人民政府应当组织有关部门开展各类排水口和污水处理设施的调查、检查，并将排水口和污水处理设施的类型、水质要求、管理单位、监管部门、受理电话等内容挂牌公示，
并列行为核对
-/
def check_4b613b7f200e_13 : Rule := ⟨"区县（市）人民政府", "组织有关部门开展各类排水口和污水处理设施的调查、检查", .none, "将排水口和污水处理设施的类型、水质要求、管理单位、监管部门、受理电话等内容挂牌公示"⟩
theorem rule_4b613b7f200e_13 (e : Evidence) :
    review check_4b613b7f200e_13 e = .met ↔ fulfilled check_4b613b7f200e_13 e :=
  met_iff check_4b613b7f200e_13 e
example : tests check_4b613b7f200e_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第十七条（节选）　建设项目投入生产运营后，生产经营项目发生变更后仍属于备案管理范围的，建设单位应当重新备案，并采取符合污染防治要求的环境保护措施。
并列行为核对
-/
def check_2acdb610d04e_17 : Rule := ⟨"建设项目投入生产运营后，生产经营项目发生变更后仍属于备案管理范围的，建设单位", "重新备案", .none, "采取符合污染防治要求的环境保护措施"⟩
theorem rule_2acdb610d04e_17 (e : Evidence) :
    review check_2acdb610d04e_17 e = .met ↔ fulfilled check_2acdb610d04e_17 e :=
  met_iff check_2acdb610d04e_17 e
example : tests check_2acdb610d04e_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第二十五条（节选）　受委托从事城市化管理区域内生活垃圾经营性收集、运输的单位，应当按照国家有关规定取得城市生活垃圾经营性收集、运输服务许可证，签订收集、运输经营协议，并遵守国家和省、市有关规定。
并列行为核对
-/
def check_1532cc55f251_25 : Rule := ⟨"受委托从事城市化管理区域内生活垃圾经营性收集、运输的单位，", "按照国家有关规定取得城市生活垃圾经营性收集、运输服务许可证，签订收集、运输经营协议", .none, "遵守国家和省、市有关规定"⟩
theorem rule_1532cc55f251_25 (e : Evidence) :
    review check_1532cc55f251_25 e = .met ↔ fulfilled check_1532cc55f251_25 e :=
  met_iff check_1532cc55f251_25 e
example : tests check_1532cc55f251_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第四十七条（节选）　市容环境卫生、农业农村主管部门应当逐步建立生活垃圾分类投放质量第三方评估机制，对生活垃圾源头减量、分类投放质量等进行评估，并公开评估结果。
并列行为核对
-/
def check_1532cc55f251_47 : Rule := ⟨"市容环境卫生、农业农村主管部门", "逐步建立生活垃圾分类投放质量第三方评估机制，对生活垃圾源头减量、分类投放质量等进行评估", .none, "公开评估结果"⟩
theorem rule_1532cc55f251_47 (e : Evidence) :
    review check_1532cc55f251_47 e = .met ↔ fulfilled check_1532cc55f251_47 e :=
  met_iff check_1532cc55f251_47 e
example : tests check_1532cc55f251_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第三十五条（节选）　司法行政部门应当会同有关部门，建立具有专业知识人员组成的矛盾纠纷化解指导队伍，并建立健全调解组织和调解员名册管理制度，
并列行为核对
-/
def check_0e4e72e7324c_35 : Rule := ⟨"司法行政部门", "会同有关部门，建立具有专业知识人员组成的矛盾纠纷化解指导队伍", .none, "建立健全调解组织和调解员名册管理制度"⟩
theorem rule_0e4e72e7324c_35 (e : Evidence) :
    review check_0e4e72e7324c_35 e = .met ↔ fulfilled check_0e4e72e7324c_35 e :=
  met_iff check_0e4e72e7324c_35 e
example : tests check_0e4e72e7324c_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第二十二条（节选）　市社会信用主管部门应当会同市社会信用体系建设联席会议其他成员单位，组织编制适用于本市的失信惩戒措施补充清单，报市人民政府批准后实施，并在信用宁波网站公开。
并列行为核对
-/
def check_ad1ef6f1b9bd_22 : Rule := ⟨"市社会信用主管部门", "会同市社会信用体系建设联席会议其他成员单位，组织编制适用于本市的失信惩戒措施补充清单，报市人民政府批准后实施", .none, "在信用宁波网站公开"⟩
theorem rule_ad1ef6f1b9bd_22 (e : Evidence) :
    review check_ad1ef6f1b9bd_22 e = .met ↔ fulfilled check_ad1ef6f1b9bd_22 e :=
  met_iff check_ad1ef6f1b9bd_22 e
example : tests check_ad1ef6f1b9bd_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第十一条（节选）　市和区（县、市）科技主管部门应当会同相关部门，对利用财政性资金设立的科技创新平台，建立健全建设目标评估、运行绩效综合评价等机制，并将评价结果作为平台设立、支持、调整、终止的依据。
并列行为核对
-/
def check_934c12544aa9_11 : Rule := ⟨"市和区（县、市）科技主管部门", "会同相关部门，对利用财政性资金设立的科技创新平台，建立健全建设目标评估、运行绩效综合评价等机制", .none, "将评价结果作为平台设立、支持、调整、终止的依据"⟩
theorem rule_934c12544aa9_11 (e : Evidence) :
    review check_934c12544aa9_11 e = .met ↔ fulfilled check_934c12544aa9_11 e :=
  met_iff check_934c12544aa9_11 e
example : tests check_934c12544aa9_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第二十三条（节选）　市和区（县、市）人民政府及其相关部门在编制实施国土空间规划和推进城市更新中，应当统筹保障科技创新类产业的用地需求，并完善土地混合利用制度，
并列行为核对
-/
def check_934c12544aa9_23 : Rule := ⟨"市和区（县、市）人民政府及其相关部门在编制实施国土空间规划和推进城市更新中，", "统筹保障科技创新类产业的用地需求", .none, "完善土地混合利用制度"⟩
theorem rule_934c12544aa9_23 (e : Evidence) :
    review check_934c12544aa9_23 e = .met ↔ fulfilled check_934c12544aa9_23 e :=
  met_iff check_934c12544aa9_23 e
example : tests check_934c12544aa9_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第二十四条（节选）　市和区（县、市）科技主管部门应当会同金融管理、经济和信息化等部门，为企业提供政策培训咨询、研发能力诊断、产学研合作对接等服务，并建立健全企业创新积分、企业研发能力评价等制度。
并列行为核对
-/
def check_934c12544aa9_24 : Rule := ⟨"市和区（县、市）科技主管部门", "会同金融管理、经济和信息化等部门，为企业提供政策培训咨询、研发能力诊断、产学研合作对接等服务", .none, "建立健全企业创新积分、企业研发能力评价等制度"⟩
theorem rule_934c12544aa9_24 (e : Evidence) :
    review check_934c12544aa9_24 e = .met ↔ fulfilled check_934c12544aa9_24 e :=
  met_iff check_934c12544aa9_24 e
example : tests check_934c12544aa9_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第六十条（节选）　高等学校、科研机构、企业和科学技术人员等在科技创新工作中存在科研失信行为的，科技主管部门以及其他相关部门应当在调查核实后，按照规定记入科研诚信档案，并向相关部门报告。
并列行为核对
-/
def check_934c12544aa9_60 : Rule := ⟨"高等学校、科研机构、企业和科学技术人员等在科技创新工作中存在科研失信行为的，科技主管部门以及其他相关部门", "在调查核实后，按照规定记入科研诚信档案", .none, "向相关部门报告"⟩
theorem rule_934c12544aa9_60 (e : Evidence) :
    review check_934c12544aa9_60 e = .met ↔ fulfilled check_934c12544aa9_60 e :=
  met_iff check_934c12544aa9_60 e
example : tests check_934c12544aa9_60 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第十四条（节选）　从事心理健康咨询服务的人员，应当符合国家规定的从业资质条件，并按照规定的执业规范开展心理健康咨询服务。
并列行为核对
-/
def check_37398e1d1bef_14 : Rule := ⟨"从事心理健康咨询服务的人员，", "符合国家规定的从业资质条件", .none, "按照规定的执业规范开展心理健康咨询服务"⟩
theorem rule_37398e1d1bef_14 (e : Evidence) :
    review check_37398e1d1bef_14 e = .met ↔ fulfilled check_37398e1d1bef_14 e :=
  met_iff check_37398e1d1bef_14 e
example : tests check_37398e1d1bef_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第十六条（节选）　人力社保部门应当会同有关部门，结合本区域国民经济和社会发展规划、重点产业集群建设需求，科学编制年度职业技能培训计划并组织实施。
并列行为核对
-/
def check_f6abd23a9fe9_16 : Rule := ⟨"人力社保部门", "会同有关部门，结合本区域国民经济和社会发展规划、重点产业集群建设需求，科学编制年度职业技能培训计划", .none, "组织实施"⟩
theorem rule_f6abd23a9fe9_16 (e : Evidence) :
    review check_f6abd23a9fe9_16 e = .met ↔ fulfilled check_f6abd23a9fe9_16 e :=
  met_iff check_f6abd23a9fe9_16 e
example : tests check_f6abd23a9fe9_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第二十条（节选）　举办者应当在菜市场办公场所公示营业执照及其他许可证，并在市场显著位置设置公示牌，
并列行为核对
-/
def check_e4bc445c2a98_20 : Rule := ⟨"举办者", "在菜市场办公场所公示营业执照及其他许可证", .none, "在市场显著位置设置公示牌"⟩
theorem rule_e4bc445c2a98_20 (e : Evidence) :
    review check_e4bc445c2a98_20 e = .met ↔ fulfilled check_e4bc445c2a98_20 e :=
  met_iff check_e4bc445c2a98_20 e
example : tests check_e4bc445c2a98_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第四十八条（节选）　造成象山港海洋环境损害的单位和个人，应当停止损害行为，排除危害，并向受损害方赔偿损失。
并列行为核对
-/
def check_28c97f0a803d_48 : Rule := ⟨"造成象山港海洋环境损害的单位和个人，", "停止损害行为，排除危害", .none, "向受损害方赔偿损失"⟩
theorem rule_28c97f0a803d_48 (e : Evidence) :
    review check_28c97f0a803d_48 e = .met ↔ fulfilled check_28c97f0a803d_48 e :=
  met_iff check_28c97f0a803d_48 e
example : tests check_28c97f0a803d_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第十八条（节选）　急救医师、护士应当依法取得相应的执业资格，并按照国家有关规定接受相关继续医学教育。
并列行为核对
-/
def check_459dbc8a5f25_18 : Rule := ⟨"急救医师、护士", "依法取得相应的执业资格", .none, "按照国家有关规定接受相关继续医学教育"⟩
theorem rule_459dbc8a5f25_18 (e : Evidence) :
    review check_459dbc8a5f25_18 e = .met ↔ fulfilled check_459dbc8a5f25_18 e :=
  met_iff check_459dbc8a5f25_18 e
example : tests check_459dbc8a5f25_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第十六条（节选）　依法注册登记的电动自行车、残疾人机动轮椅车、人力三轮车等非机动车上道路行驶，应当在车体的规定部位悬挂号牌，并保持号牌清晰、完整，
并列行为核对
-/
def check_019cb12078a6_16 : Rule := ⟨"依法注册登记的电动自行车、残疾人机动轮椅车、人力三轮车等非机动车上道路行驶，", "在车体的规定部位悬挂号牌", .none, "保持号牌清晰、完整"⟩
theorem rule_019cb12078a6_16 (e : Evidence) :
    review check_019cb12078a6_16 e = .met ↔ fulfilled check_019cb12078a6_16 e :=
  met_iff check_019cb12078a6_16 e
example : tests check_019cb12078a6_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第七条（节选）　市和区（县、市）人民政府应当将预防和制止家庭暴力法律、法规宣传纳入普法工作规划,并将家庭教育指导服务纳入城乡公共服务体系,组织开展预防和制止家庭暴力宣传教育,增强公民反家庭暴力意识。
并列行为核对
-/
def check_12ca3594e2e8_7 : Rule := ⟨"市和区（县、市）人民政府", "将预防和制止家庭暴力法律、法规宣传纳入普法工作规划,", .none, "将家庭教育指导服务纳入城乡公共服务体系,组织开展预防和制止家庭暴力宣传教育,增强公民反家庭暴力意识"⟩
theorem rule_12ca3594e2e8_7 (e : Evidence) :
    review check_12ca3594e2e8_7 e = .met ↔ fulfilled check_12ca3594e2e8_7 e :=
  met_iff check_12ca3594e2e8_7 e
example : tests check_12ca3594e2e8_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
