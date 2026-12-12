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

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第九条（节选）　省外企业在本省从事建筑活动的，应当按照国家规定向省人民政府建设行政主管部门报送企业基本信息；
分句条件义务
-/
def check_6f4ef5f0be3e_9 : Branch := ⟨.d, "省外企业在本省从事建筑活动的", "", "按照国家规定向省人民政府建设行政主管部门报送企业基本信息", ""⟩
theorem rule_6f4ef5f0be3e_9 (e) :
    evaluate check_6f4ef5f0be3e_9 e = .opposed ↔ Violated check_6f4ef5f0be3e_9 e :=
  conflict_iff _ _
example : tests check_6f4ef5f0be3e_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第二十四条（节选）　投标人不得以低于成本的报价竞标，不得相互串通投标报价。
两项禁止
-/
def check_6f4ef5f0be3e_24 : Branch := ⟨.bb, "", "投标人", "以低于成本的报价竞标", "相互串通投标报价"⟩
theorem rule_6f4ef5f0be3e_24 (e) :
    evaluate check_6f4ef5f0be3e_24 e = .opposed ↔ Violated check_6f4ef5f0be3e_24 e :=
  conflict_iff _ _
example : tests check_6f4ef5f0be3e_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第二十九条（节选）　建设工程竣工后，承包单位应当按照合同约定，向发包单位提交完整的竣工结算文件；
分句条件义务
-/
def check_6f4ef5f0be3e_29 : Branch := ⟨.d, "建设工程竣工后", "承包单位", "按照合同约定，向发包单位提交完整的竣工结算文件", ""⟩
theorem rule_6f4ef5f0be3e_29 (e) :
    evaluate check_6f4ef5f0be3e_29 e = .opposed ↔ Violated check_6f4ef5f0be3e_29 e :=
  conflict_iff _ _
example : tests check_6f4ef5f0be3e_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第三十一条（节选）　发包单位应当按照合同约定支付工程款，不得拖延付款。
义务与禁止
-/
def check_6f4ef5f0be3e_31 : Branch := ⟨.db, "", "发包单位", "按照合同约定支付工程款", "拖延付款"⟩
theorem rule_6f4ef5f0be3e_31 (e) :
    evaluate check_6f4ef5f0be3e_31 e = .opposed ↔ Violated check_6f4ef5f0be3e_31 e :=
  conflict_iff _ _
example : tests check_6f4ef5f0be3e_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第三十八条（节选）　施工单位必须严格按图按质施工，不得擅自修改设计或者偷工减料。
义务与禁止
-/
def check_6f4ef5f0be3e_38 : Branch := ⟨.db, "", "施工单位", "严格按图按质施工", "擅自修改设计或者偷工减料"⟩
theorem rule_6f4ef5f0be3e_38 (e) :
    evaluate check_6f4ef5f0be3e_38 e = .opposed ↔ Violated check_6f4ef5f0be3e_38 e :=
  conflict_iff _ _
example : tests check_6f4ef5f0be3e_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第四十条（节选）　施工单位拒不整改或者不停止施工的，应当向有关行政主管部门报告。
分句条件义务
-/
def check_6f4ef5f0be3e_40 : Branch := ⟨.d, "施工单位拒不整改或者不停止施工的", "", "向有关行政主管部门报告", ""⟩
theorem rule_6f4ef5f0be3e_40 (e) :
    evaluate check_6f4ef5f0be3e_40 e = .opposed ↔ Violated check_6f4ef5f0be3e_40 e :=
  conflict_iff _ _
example : tests check_6f4ef5f0be3e_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第四十一条（节选）　没有标准的，建设单位应当组织专题技术论证。
分句条件义务
-/
def check_6f4ef5f0be3e_41 : Branch := ⟨.d, "没有标准的", "建设单位", "组织专题技术论证", ""⟩
theorem rule_6f4ef5f0be3e_41 (e) :
    evaluate check_6f4ef5f0be3e_41 e = .opposed ↔ Violated check_6f4ef5f0be3e_41 e :=
  conflict_iff _ _
example : tests check_6f4ef5f0be3e_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第二十六条（节选）　抽查发现不合格人数比例较高的，应当全部进行复查。
分句条件义务
-/
def check_968c326561c4_26 : Branch := ⟨.d, "抽查发现不合格人数比例较高的", "", "全部进行复查", ""⟩
theorem rule_968c326561c4_26 (e) :
    evaluate check_968c326561c4_26 e = .opposed ↔ Violated check_968c326561c4_26 e :=
  conflict_iff _ _
example : tests check_968c326561c4_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第二十七条（节选）　任何组织和个人不得强行指派志愿者或者志愿服务组织提供志愿服务，不得利用志愿服务的名义从事违法活动或者营利性活动。
两项禁止
-/
def check_2ea001829bc1_27 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿者或者志愿服务组织提供志愿服务", "利用志愿服务的名义从事违法活动或者营利性活动"⟩
theorem rule_2ea001829bc1_27 (e) :
    evaluate check_2ea001829bc1_27 e = .opposed ↔ Violated check_2ea001829bc1_27 e :=
  conflict_iff _ _
example : tests check_2ea001829bc1_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第四十七条（节选）　民政部门、其他有关部门或者慈善行业组织接到投诉、举报后，应当及时调查处理，并将调查处理结果告知投诉人、举报人。
条件下的两项义务
-/
def check_43035e93b678_47 : Branch := ⟨.dd, "民政部门、其他有关部门或者慈善行业组织接到投诉、举报后", "", "及时调查处理", "将调查处理结果告知投诉人、举报人"⟩
theorem rule_43035e93b678_47 (e) :
    evaluate check_43035e93b678_47 e = .opposed ↔ Violated check_43035e93b678_47 e :=
  conflict_iff _ _
example : tests check_43035e93b678_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第十一条（节选）　跨行政区域调水、截水的，应当报经共同的上一级水行政主管部门批准；
分句条件义务
-/
def check_1adf542f1ca6_11 : Branch := ⟨.d, "跨行政区域调水、截水的", "", "报经共同的上一级水行政主管部门批准", ""⟩
theorem rule_1adf542f1ca6_11 (e) :
    evaluate check_1adf542f1ca6_11 e = .opposed ↔ Violated check_1adf542f1ca6_11 e :=
  conflict_iff _ _
example : tests check_1adf542f1ca6_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第十四条（节选）　跨行政区域调动抗旱服务组织执行抗旱服务任务的，应当按照谁调动谁负担的原则，支付抗旱服务费用。
分句条件义务
-/
def check_1adf542f1ca6_14 : Branch := ⟨.d, "跨行政区域调动抗旱服务组织执行抗旱服务任务的", "", "按照谁调动谁负担的原则，支付抗旱服务费用", ""⟩
theorem rule_1adf542f1ca6_14 (e) :
    evaluate check_1adf542f1ca6_14 e = .opposed ↔ Violated check_1adf542f1ca6_14 e :=
  conflict_iff _ _
example : tests check_1adf542f1ca6_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第二十二条（节选）　公共管理和服务机构应当通过公共数据资源平台开展公共数据的归集、共享、开放等工作，不得新建跨部门、跨层级、跨区域、跨业务、跨系统的其他同类平台；
义务与禁止
-/
def check_20f8718c0a5b_22 : Branch := ⟨.db, "", "公共管理和服务机构", "通过公共数据资源平台开展公共数据的归集、共享、开放等工作", "新建跨部门、跨层级、跨区域、跨业务、跨系统的其他同类平台"⟩
theorem rule_20f8718c0a5b_22 (e) :
    evaluate check_20f8718c0a5b_22 e = .opposed ↔ Violated check_20f8718c0a5b_22 e :=
  conflict_iff _ _
example : tests check_20f8718c0a5b_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第二十七条（节选）　突发事件应对工作结束后，公共管理和服务机构应当对相关数据进行分类评估，依法采取封存、销毁等方式进行安全处理。
分句条件义务
-/
def check_20f8718c0a5b_27 : Branch := ⟨.d, "突发事件应对工作结束后", "公共管理和服务机构", "对相关数据进行分类评估，依法采取封存、销毁等方式进行安全处理", ""⟩
theorem rule_20f8718c0a5b_27 (e) :
    evaluate check_20f8718c0a5b_27 e = .opposed ↔ Violated check_20f8718c0a5b_27 e :=
  conflict_iff _ _
example : tests check_20f8718c0a5b_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第五十条（节选）　数据处理者委托他人代为处理数据的，应当明确处理目的、方式、范围以及数据安全保护义务等，并对被委托方履行义务的情况进行监督。
条件下的两项义务
-/
def check_20f8718c0a5b_50 : Branch := ⟨.dd, "数据处理者委托他人代为处理数据的", "", "明确处理目的、方式、范围以及数据安全保护义务等", "对被委托方履行义务的情况进行监督"⟩
theorem rule_20f8718c0a5b_50 (e) :
    evaluate check_20f8718c0a5b_50 e = .opposed ↔ Violated check_20f8718c0a5b_50 e :=
  conflict_iff _ _
example : tests check_20f8718c0a5b_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第四十条（节选）　涉及由其他经营者实际提供服务的，应当从具有法定资质的旅游经营者中选择服务提供方，并向旅游者提供该经营者的名称、经营地址、联系方式等信息。
条件下的两项义务
-/
def check_f1ee77ccddae_40 : Branch := ⟨.dd, "涉及由其他经营者实际提供服务的", "", "从具有法定资质的旅游经营者中选择服务提供方", "向旅游者提供该经营者的名称、经营地址、联系方式等信息"⟩
theorem rule_f1ee77ccddae_40 (e) :
    evaluate check_f1ee77ccddae_40 e = .opposed ↔ Violated check_f1ee77ccddae_40 e :=
  conflict_iff _ _
example : tests check_f1ee77ccddae_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第四十五条（节选）　另行收费项目已收回投资成本的，应当相应降低价格或者取消收费。
分句条件义务
-/
def check_f1ee77ccddae_45 : Branch := ⟨.d, "另行收费项目已收回投资成本的", "", "相应降低价格或者取消收费", ""⟩
theorem rule_f1ee77ccddae_45 (e) :
    evaluate check_f1ee77ccddae_45 e = .opposed ↔ Violated check_f1ee77ccddae_45 e :=
  conflict_iff _ _
example : tests check_f1ee77ccddae_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第十八条（节选）　使用无线电台（站）的单位或者个人不得故意收发无线电台执照许可事项之外的无线电信号，不得传播、公布或者利用无意接收的信息。
两项禁止
-/
def check_f4f7a9a06d81_18 : Branch := ⟨.bb, "", "使用无线电台（站）的单位或者个人", "故意收发无线电台执照许可事项之外的无线电信号", "传播、公布或者利用无意接收的信息"⟩
theorem rule_f4f7a9a06d81_18 (e) :
    evaluate check_f4f7a9a06d81_18 e = .opposed ↔ Violated check_f4f7a9a06d81_18 e :=
  conflict_iff _ _
example : tests check_f4f7a9a06d81_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第三十四条（节选）　举办重要会议、体育赛事、文化旅游活动等重大社会活动需要无线电安全保障的，主办单位或者承办单位应当向省无线电管理机构提出保障需求，并提供开展无线电安全保障所需的场所、电力等条件。
条件下的两项义务
-/
def check_f4f7a9a06d81_34 : Branch := ⟨.dd, "举办重要会议、体育赛事、文化旅游活动等重大社会活动需要无线电安全保障的", "主办单位或者承办单位", "向省无线电管理机构提出保障需求", "提供开展无线电安全保障所需的场所、电力等条件"⟩
theorem rule_f4f7a9a06d81_34 (e) :
    evaluate check_f4f7a9a06d81_34 e = .opposed ↔ Violated check_f4f7a9a06d81_34 e :=
  conflict_iff _ _
example : tests check_f4f7a9a06d81_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第三十六条（节选）　省无线电管理机构实施监督检查时，相关单位或者个人应当予以配合、协助，不得拒绝、妨碍或者阻挠。
条件下的义务与禁止
-/
def check_f4f7a9a06d81_36 : Branch := ⟨.db, "省无线电管理机构实施监督检查时", "相关单位或者个人", "予以配合、协助", "拒绝、妨碍或者阻挠"⟩
theorem rule_f4f7a9a06d81_36 (e) :
    evaluate check_f4f7a9a06d81_36 e = .opposed ↔ Violated check_f4f7a9a06d81_36 e :=
  conflict_iff _ _
example : tests check_f4f7a9a06d81_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第十七条（节选）　对新增符合登记条件的，应当补办登记。
分句条件义务
-/
def check_1fce0984abe0_17 : Branch := ⟨.d, "对新增符合登记条件的", "", "补办登记", ""⟩
theorem rule_1fce0984abe0_17 (e) :
    evaluate check_1fce0984abe0_17 e = .opposed ↔ Violated check_1fce0984abe0_17 e :=
  conflict_iff _ _
example : tests check_1fce0984abe0_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第十四条（节选）　发生聚众哄砍森林案件时，应当及时采取有效措施予以制止，并依法查处。
条件下的两项义务
-/
def check_f689939c800a_14 : Branch := ⟨.dd, "发生聚众哄砍森林案件时", "", "及时采取有效措施予以制止", "依法查处"⟩
theorem rule_f689939c800a_14 (e) :
    evaluate check_f689939c800a_14 e = .opposed ↔ Violated check_f689939c800a_14 e :=
  conflict_iff _ _
example : tests check_f689939c800a_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第十六条（节选）　移交档案时，应当将资料汇编、方志、年鉴等相关资料一并移交。
分句条件义务
-/
def check_068a878dedaa_16 : Branch := ⟨.d, "移交档案时", "", "将资料汇编、方志、年鉴等相关资料一并移交", ""⟩
theorem rule_068a878dedaa_16 (e) :
    evaluate check_068a878dedaa_16 e = .opposed ↔ Violated check_068a878dedaa_16 e :=
  conflict_iff _ _
example : tests check_068a878dedaa_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第十八条（节选）　任何单位和个人不得侵占、挪用档案馆的馆舍，不得擅自改变档案馆馆舍的功能和用途。
两项禁止
-/
def check_068a878dedaa_18 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、挪用档案馆的馆舍", "擅自改变档案馆馆舍的功能和用途"⟩
theorem rule_068a878dedaa_18 (e) :
    evaluate check_068a878dedaa_18 e = .opposed ↔ Violated check_068a878dedaa_18 e :=
  conflict_iff _ _
example : tests check_068a878dedaa_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第二十六条（节选）　档案馆和机关、团体、企业事业单位以及其他组织发现红色档案可能损毁的，应当立即采取措施予以保护，并及时向档案主管部门和有关主管部门报告。
条件下的两项义务
-/
def check_068a878dedaa_26 : Branch := ⟨.dd, "档案馆和机关、团体、企业事业单位以及其他组织发现红色档案可能损毁的", "", "立即采取措施予以保护", "及时向档案主管部门和有关主管部门报告"⟩
theorem rule_068a878dedaa_26 (e) :
    evaluate check_068a878dedaa_26 e = .opposed ↔ Violated check_068a878dedaa_26 e :=
  conflict_iff _ _
example : tests check_068a878dedaa_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第十条（节选）　采取转让方式流转的，应当经发包方同意；
分句条件义务
-/
def check_e2a8a2e390c8_10 : Branch := ⟨.d, "采取转让方式流转的", "", "经发包方同意", ""⟩
theorem rule_e2a8a2e390c8_10 (e) :
    evaluate check_e2a8a2e390c8_10 e = .opposed ↔ Violated check_e2a8a2e390c8_10 e :=
  conflict_iff _ _
example : tests check_e2a8a2e390c8_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第二十二条（节选）　协商、调解、仲裁、诉讼期间，双方当事人不得影响对方的正常生产经营，且不得采伐有争议的森林、林木。
条件下的两项禁止
-/
def check_e2a8a2e390c8_22 : Branch := ⟨.bb, "协商、调解、仲裁、诉讼期间", "双方当事人", "影响对方的正常生产经营", "采伐有争议的森林、林木"⟩
theorem rule_e2a8a2e390c8_22 (e) :
    evaluate check_e2a8a2e390c8_22 e = .opposed ↔ Violated check_e2a8a2e390c8_22 e :=
  conflict_iff _ _
example : tests check_e2a8a2e390c8_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第十四条（节选）　确需变更建筑节能设计的，建设单位应当重新履行施工图审查程序。
分句条件义务
-/
def check_eb0208c26ead_14 : Branch := ⟨.d, "确需变更建筑节能设计的", "建设单位", "重新履行施工图审查程序", ""⟩
theorem rule_eb0208c26ead_14 (e) :
    evaluate check_eb0208c26ead_14 e = .opposed ↔ Violated check_eb0208c26ead_14 e :=
  conflict_iff _ _
example : tests check_eb0208c26ead_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第十六条（节选）　不符合施工图设计文件要求的，不得使用。
分句条件禁止
-/
def check_eb0208c26ead_16 : Branch := ⟨.b, "不符合施工图设计文件要求的", "", "使用", ""⟩
theorem rule_eb0208c26ead_16 (e) :
    evaluate check_eb0208c26ead_16 e = .opposed ↔ Violated check_eb0208c26ead_16 e :=
  conflict_iff _ _
example : tests check_eb0208c26ead_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第十七条（节选）　建设单位组织竣工验收时，应当对建筑节能是否符合建筑节能强制性标准进行查验，并在竣工验收报告中注明建筑节能的实施内容；
条件下的两项义务
-/
def check_eb0208c26ead_17 : Branch := ⟨.dd, "建设单位组织竣工验收时", "", "对建筑节能是否符合建筑节能强制性标准进行查验", "在竣工验收报告中注明建筑节能的实施内容"⟩
theorem rule_eb0208c26ead_17 (e) :
    evaluate check_eb0208c26ead_17 e = .opposed ↔ Violated check_eb0208c26ead_17 e :=
  conflict_iff _ _
example : tests check_eb0208c26ead_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第十九条（节选）　房地产开发企业销售商品房时，应当按照国家规定在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明所销售房屋的能源消耗指标、节能措施和保护要求、保温隔热工程保修期等信息，并在销售现场显著位置予以公布。
条件下的两项义务
-/
def check_eb0208c26ead_19 : Branch := ⟨.dd, "房地产开发企业销售商品房时", "", "按照国家规定在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明所销售房屋的能源消耗指标、节能措施和保护要求、保温隔热工程保修期等信息", "在销售现场显著位置予以公布"⟩
theorem rule_eb0208c26ead_19 (e) :
    evaluate check_eb0208c26ead_19 e = .opposed ↔ Violated check_eb0208c26ead_19 e :=
  conflict_iff _ _
example : tests check_eb0208c26ead_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第二十六条（节选）　经气候可行性论证的规划和建设项目实施过程中和完成后，规划单位和项目建设单位应当组织开展气候环境跟踪监测和气候影响后评估，并向县级以上气象主管机构报送结果。
条件下的两项义务
-/
def check_abc73e5515db_26 : Branch := ⟨.dd, "经气候可行性论证的规划和建设项目实施过程中和完成后", "规划单位和项目建设单位", "组织开展气候环境跟踪监测和气候影响后评估", "向县级以上气象主管机构报送结果"⟩
theorem rule_abc73e5515db_26 (e) :
    evaluate check_abc73e5515db_26 e = .opposed ↔ Violated check_abc73e5515db_26 e :=
  conflict_iff _ _
example : tests check_abc73e5515db_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第十八条（节选）　可能发生气象灾害时，有关监测网络成员单位应当进行加密观测；
分句条件义务
-/
def check_8d472559ef07_18 : Branch := ⟨.d, "可能发生气象灾害时", "有关监测网络成员单位", "进行加密观测", ""⟩
theorem rule_8d472559ef07_18 (e) :
    evaluate check_8d472559ef07_18 e = .opposed ↔ Violated check_8d472559ef07_18 e :=
  conflict_iff _ _
example : tests check_8d472559ef07_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第二十七条（节选）　受到灾害威胁时，应当及时组织人员转移、疏散。
分句条件义务
-/
def check_8d472559ef07_27 : Branch := ⟨.d, "受到灾害威胁时", "", "及时组织人员转移、疏散", ""⟩
theorem rule_8d472559ef07_27 (e) :
    evaluate check_8d472559ef07_27 e = .opposed ↔ Violated check_8d472559ef07_27 e :=
  conflict_iff _ _
example : tests check_8d472559ef07_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第四十六条（节选）　未经检验或者检验不合格的，不得出厂。
分句条件禁止
-/
def check_9e49b8e8a7f1_46 : Branch := ⟨.b, "未经检验或者检验不合格的", "", "出厂", ""⟩
theorem rule_9e49b8e8a7f1_46 (e) :
    evaluate check_9e49b8e8a7f1_46 e = .opposed ↔ Violated check_9e49b8e8a7f1_46 e :=
  conflict_iff _ _
example : tests check_9e49b8e8a7f1_46 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第五十七条（节选）　确需整治的，应当经科学论证，并依法办理相关手续。
条件下的两项义务
-/
def check_9e49b8e8a7f1_57 : Branch := ⟨.dd, "确需整治的", "", "经科学论证", "依法办理相关手续"⟩
theorem rule_9e49b8e8a7f1_57 (e) :
    evaluate check_9e49b8e8a7f1_57 e = .opposed ↔ Violated check_9e49b8e8a7f1_57 e :=
  conflict_iff _ _
example : tests check_9e49b8e8a7f1_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第四十六条（节选）　省和汉江流域县级以上人民政府河道采砂主管部门制定河道采砂规划时，应当评估河道采砂对鱼类、鸟类等野生动物及其栖息地的影响，并征求同级生态环境、渔业、林业等主管部门和河道周边公众的意见。
条件下的两项义务
-/
def check_c678db679fa1_46 : Branch := ⟨.dd, "省和汉江流域县级以上人民政府河道采砂主管部门制定河道采砂规划时", "", "评估河道采砂对鱼类、鸟类等野生动物及其栖息地的影响", "征求同级生态环境、渔业、林业等主管部门和河道周边公众的意见"⟩
theorem rule_c678db679fa1_46 (e) :
    evaluate check_c678db679fa1_46 e = .opposed ↔ Violated check_c678db679fa1_46 e :=
  conflict_iff _ _
example : tests check_c678db679fa1_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第四十九条（节选）　对渔业资源有影响的，应当建设渔业资源增殖放流站、洄游通道或者采取其他补救措施。
分句条件义务
-/
def check_c678db679fa1_49 : Branch := ⟨.d, "对渔业资源有影响的", "", "建设渔业资源增殖放流站、洄游通道或者采取其他补救措施", ""⟩
theorem rule_c678db679fa1_49 (e) :
    evaluate check_c678db679fa1_49 e = .opposed ↔ Violated check_c678db679fa1_49 e :=
  conflict_iff _ _
example : tests check_c678db679fa1_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第六十一条（节选）　在进行规划编制、生态环境影响评价、预防和修复治理等与公众密切相关的活动时，应当充分听取公众的意见。
分句条件义务
-/
def check_c678db679fa1_61 : Branch := ⟨.d, "在进行规划编制、生态环境影响评价、预防和修复治理等与公众密切相关的活动时", "", "充分听取公众的意见", ""⟩
theorem rule_c678db679fa1_61 (e) :
    evaluate check_c678db679fa1_61 e = .opposed ↔ Violated check_c678db679fa1_61 e :=
  conflict_iff _ _
example : tests check_c678db679fa1_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第六十四条（节选）　有处理权限的部门接到举报后，应当及时核查、处理。
分句条件义务
-/
def check_c678db679fa1_64 : Branch := ⟨.d, "有处理权限的部门接到举报后", "", "及时核查、处理", ""⟩
theorem rule_c678db679fa1_64 (e) :
    evaluate check_c678db679fa1_64 e = .opposed ↔ Violated check_c678db679fa1_64 e :=
  conflict_iff _ _
example : tests check_c678db679fa1_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第七条（节选）　国家机关及其工作人员不得违反规定参与河道采砂经营活动，不得纵容、包庇河道采砂违法行为。
两项禁止
-/
def check_4eae8bf072a2_7 : Branch := ⟨.bb, "", "国家机关及其工作人员", "违反规定参与河道采砂经营活动", "纵容、包庇河道采砂违法行为"⟩
theorem rule_4eae8bf072a2_7 (e) :
    evaluate check_4eae8bf072a2_7 e = .opposed ↔ Violated check_4eae8bf072a2_7 e :=
  conflict_iff _ _
example : tests check_4eae8bf072a2_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第八条（节选）　确需调整的，应当经原批准机关批准。
分句条件义务
-/
def check_4eae8bf072a2_8 : Branch := ⟨.d, "确需调整的", "", "经原批准机关批准", ""⟩
theorem rule_4eae8bf072a2_8 (e) :
    evaluate check_4eae8bf072a2_8 e = .opposed ↔ Violated check_4eae8bf072a2_8 e :=
  conflict_iff _ _
example : tests check_4eae8bf072a2_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第四十七条（节选）　居住证持有人在居住地连续居住的，应当在居住每满一年之日前一个月内，到居住地公安派出所或者受公安机关委托的社区服务机构办理签注手续。
分句条件义务
-/
def check_176346ce7c47_47 : Branch := ⟨.d, "居住证持有人在居住地连续居住的", "", "在居住每满一年之日前一个月内，到居住地公安派出所或者受公安机关委托的社区服务机构办理签注手续", ""⟩
theorem rule_176346ce7c47_47 (e) :
    evaluate check_176346ce7c47_47 e = .opposed ↔ Violated check_176346ce7c47_47 e :=
  conflict_iff _ _
example : tests check_176346ce7c47_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第六条（节选）　单位和个人应当为测绘工作提供便利，不得妨碍和阻挠测绘人员按照规定进行测绘活动。
义务与禁止
-/
def check_ee0d4604dfa3_6 : Branch := ⟨.db, "", "单位和个人", "为测绘工作提供便利", "妨碍和阻挠测绘人员按照规定进行测绘活动"⟩
theorem rule_ee0d4604dfa3_6 (e) :
    evaluate check_ee0d4604dfa3_6 e = .opposed ↔ Violated check_ee0d4604dfa3_6 e :=
  conflict_iff _ _
example : tests check_ee0d4604dfa3_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第十四条（节选）　建立与地理信息有关的其他系统需采用基础地理信息数据的，应当经测绘行政主管部门审核同意。
分句条件义务
-/
def check_ee0d4604dfa3_14 : Branch := ⟨.d, "建立与地理信息有关的其他系统需采用基础地理信息数据的", "", "经测绘行政主管部门审核同意", ""⟩
theorem rule_ee0d4604dfa3_14 (e) :
    evaluate check_ee0d4604dfa3_14 e = .opposed ↔ Violated check_ee0d4604dfa3_14 e :=
  conflict_iff _ _
example : tests check_ee0d4604dfa3_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第十八条（节选）　测绘项目符合招标、投标条件的，应当按照国家和省的有关规定实行招标、投标，并实行测绘项目监理。
条件下的两项义务
-/
def check_ee0d4604dfa3_18 : Branch := ⟨.dd, "测绘项目符合招标、投标条件的", "", "按照国家和省的有关规定实行招标、投标", "实行测绘项目监理"⟩
theorem rule_ee0d4604dfa3_18 (e) :
    evaluate check_ee0d4604dfa3_18 e = .opposed ↔ Violated check_ee0d4604dfa3_18 e :=
  conflict_iff _ _
example : tests check_ee0d4604dfa3_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第二十四条（节选）　属于基础测绘项目的，应当汇交测绘成果副本；
分句条件义务
-/
def check_ee0d4604dfa3_24 : Branch := ⟨.d, "属于基础测绘项目的", "", "汇交测绘成果副本", ""⟩
theorem rule_ee0d4604dfa3_24 (e) :
    evaluate check_ee0d4604dfa3_24 e = .opposed ↔ Violated check_ee0d4604dfa3_24 e :=
  conflict_iff _ _
example : tests check_ee0d4604dfa3_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第十二条（节选）　经营者停业、歇业或者变更经营场所的，应当在经营场所显著位置明示，并提前三十日以电话、短信、电子邮件等方式通知消费者。
条件下的两项义务
-/
def check_95bd2cc527c3_12 : Branch := ⟨.dd, "经营者停业、歇业或者变更经营场所的", "", "在经营场所显著位置明示", "提前三十日以电话、短信、电子邮件等方式通知消费者"⟩
theorem rule_95bd2cc527c3_12 (e) :
    evaluate check_95bd2cc527c3_12 e = .opposed ↔ Violated check_95bd2cc527c3_12 e :=
  conflict_iff _ _
example : tests check_95bd2cc527c3_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第十四条（节选）　经营者提供的奖品、赠品存在不违反国家强制性规定的瑕疵的，应当向消费者说明，并在修理、更换、退货等方面作出明确约定。
条件下的两项义务
-/
def check_95bd2cc527c3_14 : Branch := ⟨.dd, "经营者提供的奖品、赠品存在不违反国家强制性规定的瑕疵的", "", "向消费者说明", "在修理、更换、退货等方面作出明确约定"⟩
theorem rule_95bd2cc527c3_14 (e) :
    evaluate check_95bd2cc527c3_14 e = .opposed ↔ Violated check_95bd2cc527c3_14 e :=
  conflict_iff _ _
example : tests check_95bd2cc527c3_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第二十三条（节选）　修理、加工业经营者应当事先告知消费者所需要的零部件、材料、费用及期限等真实情况，不得擅自更换或者损坏零部件、虚列修理项目；
义务与禁止
-/
def check_95bd2cc527c3_23 : Branch := ⟨.db, "", "修理、加工业经营者", "事先告知消费者所需要的零部件、材料、费用及期限等真实情况", "擅自更换或者损坏零部件、虚列修理项目"⟩
theorem rule_95bd2cc527c3_23 (e) :
    evaluate check_95bd2cc527c3_23 e = .opposed ↔ Violated check_95bd2cc527c3_23 e :=
  conflict_iff _ _
example : tests check_95bd2cc527c3_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第二十五条（节选）　未经消费者同意，不得保留、使用或者向他人提供消费者的照片、底片、数据资料。
分句条件禁止
-/
def check_95bd2cc527c3_25 : Branch := ⟨.b, "未经消费者同意", "", "保留、使用或者向他人提供消费者的照片、底片、数据资料", ""⟩
theorem rule_95bd2cc527c3_25 (e) :
    evaluate check_95bd2cc527c3_25 e = .opposed ↔ Violated check_95bd2cc527c3_25 e :=
  conflict_iff _ _
example : tests check_95bd2cc527c3_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第三十条（节选）　经营者擅自增加服务项目或者提高服务标准的，不得要求消费者承担由此增加的费用；
分句条件禁止
-/
def check_95bd2cc527c3_30 : Branch := ⟨.b, "经营者擅自增加服务项目或者提高服务标准的", "", "要求消费者承担由此增加的费用", ""⟩
theorem rule_95bd2cc527c3_30 (e) :
    evaluate check_95bd2cc527c3_30 e = .opposed ↔ Violated check_95bd2cc527c3_30 e :=
  conflict_iff _ _
example : tests check_95bd2cc527c3_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第三十四条（节选）　存在安全性能故障的，应当按照约定承担保修责任。
分句条件义务
-/
def check_95bd2cc527c3_34 : Branch := ⟨.d, "存在安全性能故障的", "", "按照约定承担保修责任", ""⟩
theorem rule_95bd2cc527c3_34 (e) :
    evaluate check_95bd2cc527c3_34 e = .opposed ↔ Violated check_95bd2cc527c3_34 e :=
  conflict_iff _ _
example : tests check_95bd2cc527c3_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第三十五条（节选）　金融服务经营者依法销售自有产品或者代销产品时，应当向消费者说明产品的发行主体、产品属性、投资风险和担保设定等情况，不得夸大产品收益率或者隐瞒重要风险信息。
条件下的义务与禁止
-/
def check_95bd2cc527c3_35 : Branch := ⟨.db, "金融服务经营者依法销售自有产品或者代销产品时", "", "向消费者说明产品的发行主体、产品属性、投资风险和担保设定等情况", "夸大产品收益率或者隐瞒重要风险信息"⟩
theorem rule_95bd2cc527c3_35 (e) :
    evaluate check_95bd2cc527c3_35 e = .opposed ↔ Violated check_95bd2cc527c3_35 e :=
  conflict_iff _ _
example : tests check_95bd2cc527c3_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第四十二条（节选）　消费者委员会不得从事商品经营和营利性服务，不得以收取费用或者其他牟取利益的方式向消费者推荐商品和服务。
两项禁止
-/
def check_95bd2cc527c3_42 : Branch := ⟨.bb, "", "消费者委员会", "从事商品经营和营利性服务", "以收取费用或者其他牟取利益的方式向消费者推荐商品和服务"⟩
theorem rule_95bd2cc527c3_42 (e) :
    evaluate check_95bd2cc527c3_42 e = .opposed ↔ Violated check_95bd2cc527c3_42 e :=
  conflict_iff _ _
example : tests check_95bd2cc527c3_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第二十条（节选）　未经消防设计审查或者审查不合格的，建设单位、施工单位不得施工。
分句条件禁止
-/
def check_0292a1a33743_20 : Branch := ⟨.b, "未经消防设计审查或者审查不合格的", "建设单位、施工单位", "施工", ""⟩
theorem rule_0292a1a33743_20 (e) :
    evaluate check_0292a1a33743_20 e = .opposed ↔ Violated check_0292a1a33743_20 e :=
  conflict_iff _ _
example : tests check_0292a1a33743_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第四十四条（节选）　消防救援机构接到火警后，应当指令就近的国家综合性消防救援队赶赴现场；
分句条件义务
-/
def check_0292a1a33743_44 : Branch := ⟨.d, "消防救援机构接到火警后", "", "指令就近的国家综合性消防救援队赶赴现场", ""⟩
theorem rule_0292a1a33743_44 (e) :
    evaluate check_0292a1a33743_44 e = .opposed ↔ Violated check_0292a1a33743_44 e :=
  conflict_iff _ _
example : tests check_0292a1a33743_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第十一条（节选）　现有污水集中处理设施出水水质达不到排放标准的，应当限期改造。
分句条件义务
-/
def check_c29499afb362_11 : Branch := ⟨.d, "现有污水集中处理设施出水水质达不到排放标准的", "", "限期改造", ""⟩
theorem rule_c29499afb362_11 (e) :
    evaluate check_c29499afb362_11 e = .opposed ↔ Violated check_c29499afb362_11 e :=
  conflict_iff _ _
example : tests check_c29499afb362_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第二十二条（节选）　湖泊已经被围垦或者筑坝拦汊的，应当按照湖泊保护规划，逐步退田（圩）还湖。
分句条件义务
-/
def check_a6386d3bf255_22 : Branch := ⟨.d, "湖泊已经被围垦或者筑坝拦汊的", "", "按照湖泊保护规划，逐步退田（圩）还湖", ""⟩
theorem rule_a6386d3bf255_22 (e) :
    evaluate check_a6386d3bf255_22 e = .opposed ↔ Violated check_a6386d3bf255_22 e :=
  conflict_iff _ _
example : tests check_a6386d3bf255_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第四十一条（节选）　有关部门在审批过程中，应当召开听证会听取公众意见。
分句条件义务
-/
def check_a6386d3bf255_41 : Branch := ⟨.d, "有关部门在审批过程中", "", "召开听证会听取公众意见", ""⟩
theorem rule_a6386d3bf255_41 (e) :
    evaluate check_a6386d3bf255_41 e = .opposed ↔ Violated check_a6386d3bf255_41 e :=
  conflict_iff _ _
example : tests check_a6386d3bf255_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第四十九条（节选）　对不属于职责范围的，应当移交有管辖权的部门及时查处。
分句条件义务
-/
def check_a6386d3bf255_49 : Branch := ⟨.d, "对不属于职责范围的", "", "移交有管辖权的部门及时查处", ""⟩
theorem rule_a6386d3bf255_49 (e) :
    evaluate check_a6386d3bf255_49 e = .opposed ↔ Violated check_a6386d3bf255_49 e :=
  conflict_iff _ _
example : tests check_a6386d3bf255_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第十一条（节选）　确需变更的，应当按照原审批程序办理。
分句条件义务
-/
def check_1b1bd60fbc4c_11 : Branch := ⟨.d, "确需变更的", "", "按照原审批程序办理", ""⟩
theorem rule_1b1bd60fbc4c_11 (e) :
    evaluate check_1b1bd60fbc4c_11 e = .opposed ↔ Violated check_1b1bd60fbc4c_11 e :=
  conflict_iff _ _
example : tests check_1b1bd60fbc4c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第十九条（节选）　对获得特许经营权的企业取消特许经营权并实施临时接管的，燃气管理部门应当依法进行听证，并采取有效措施保证燃气供应和服务的连续性和稳定性。
条件下的两项义务
-/
def check_1b1bd60fbc4c_19 : Branch := ⟨.dd, "对获得特许经营权的企业取消特许经营权并实施临时接管的", "燃气管理部门", "依法进行听证", "采取有效措施保证燃气供应和服务的连续性和稳定性"⟩
theorem rule_1b1bd60fbc4c_19 (e) :
    evaluate check_1b1bd60fbc4c_19 e = .opposed ↔ Violated check_1b1bd60fbc4c_19 e :=
  conflict_iff _ _
example : tests check_1b1bd60fbc4c_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第四十五条（节选）　燃气安全事故经调查确定为责任事故的，应当查明原因、明确责任，并依法予以追究。
条件下的两项义务
-/
def check_1b1bd60fbc4c_45 : Branch := ⟨.dd, "燃气安全事故经调查确定为责任事故的", "", "查明原因、明确责任", "依法予以追究"⟩
theorem rule_1b1bd60fbc4c_45 (e) :
    evaluate check_1b1bd60fbc4c_45 e = .opposed ↔ Violated check_1b1bd60fbc4c_45 e :=
  conflict_iff _ _
example : tests check_1b1bd60fbc4c_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第二十五条（节选）　决定其他事项的，应当经专有部分占建筑物总面积过半数的业主且占总人数过半数的业主同意。
分句条件义务
-/
def check_298c3d502484_25 : Branch := ⟨.d, "决定其他事项的", "", "经专有部分占建筑物总面积过半数的业主且占总人数过半数的业主同意", ""⟩
theorem rule_298c3d502484_25 (e) :
    evaluate check_298c3d502484_25 e = .opposed ↔ Violated check_298c3d502484_25 e :=
  conflict_iff _ _
example : tests check_298c3d502484_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第三十三条（节选）　危害行为严重影响电网安全时，电力行政主管部门应当责令当事人限期改正；
分句条件义务
-/
def check_1bdfdbe77caf_33 : Branch := ⟨.d, "危害行为严重影响电网安全时", "电力行政主管部门", "责令当事人限期改正", ""⟩
theorem rule_1bdfdbe77caf_33 (e) :
    evaluate check_1bdfdbe77caf_33 e = .opposed ↔ Violated check_1bdfdbe77caf_33 e :=
  conflict_iff _ _
example : tests check_1bdfdbe77caf_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第四十四条（节选）　造成毁损、灭失的，应当按照国家有关规定给予补偿。
分句条件义务
-/
def check_1bdfdbe77caf_44 : Branch := ⟨.d, "造成毁损、灭失的", "", "按照国家有关规定给予补偿", ""⟩
theorem rule_1bdfdbe77caf_44 (e) :
    evaluate check_1bdfdbe77caf_44 e = .opposed ↔ Violated check_1bdfdbe77caf_44 e :=
  conflict_iff _ _
example : tests check_1bdfdbe77caf_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第四十七条（节选）　电力行政执法人员应当忠于职守、文明执法，不得泄露检查中获知的被检查单位的商业秘密。
义务与禁止
-/
def check_1bdfdbe77caf_47 : Branch := ⟨.db, "", "电力行政执法人员", "忠于职守、文明执法", "泄露检查中获知的被检查单位的商业秘密"⟩
theorem rule_1bdfdbe77caf_47 (e) :
    evaluate check_1bdfdbe77caf_47 e = .opposed ↔ Violated check_1bdfdbe77caf_47 e :=
  conflict_iff _ _
example : tests check_1bdfdbe77caf_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第十一条（节选）　电梯销售单位销售电梯时，应当查验电梯的产品配置清单、产品质量合格证明、安装以及使用维护说明等文件，并建立检查验收和购销台账。
条件下的两项义务
-/
def check_12ea15f0c5c4_11 : Branch := ⟨.dd, "电梯销售单位销售电梯时", "", "查验电梯的产品配置清单、产品质量合格证明、安装以及使用维护说明等文件", "建立检查验收和购销台账"⟩
theorem rule_12ea15f0c5c4_11 (e) :
    evaluate check_12ea15f0c5c4_11 e = .opposed ↔ Violated check_12ea15f0c5c4_11 e :=
  conflict_iff _ _
example : tests check_12ea15f0c5c4_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第十五条（节选）　电梯安装、改造、重大修理时或者发生安全事故的，应当配备具有远程监测功能的电梯运行监控系统；
分句条件义务
-/
def check_12ea15f0c5c4_15 : Branch := ⟨.d, "电梯安装、改造、重大修理时或者发生安全事故的", "", "配备具有远程监测功能的电梯运行监控系统", ""⟩
theorem rule_12ea15f0c5c4_15 (e) :
    evaluate check_12ea15f0c5c4_15 e = .opposed ↔ Violated check_12ea15f0c5c4_15 e :=
  conflict_iff _ _
example : tests check_12ea15f0c5c4_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第十九条（节选）　确需变更的，应当依法按照程序履行报批手续。
分句条件义务
-/
def check_a11a0060db5d_19 : Branch := ⟨.d, "确需变更的", "", "依法按照程序履行报批手续", ""⟩
theorem rule_a11a0060db5d_19 (e) :
    evaluate check_a11a0060db5d_19 e = .opposed ↔ Violated check_a11a0060db5d_19 e :=
  conflict_iff _ _
example : tests check_a11a0060db5d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第九条（节选）　拟纳入目录管理的项目内容可能减损信用主体权利或者增加信用主体义务、社会影响较大的，应当组织专家进行评估，并向社会公开征求意见。
条件下的两项义务
-/
def check_6b9207781be9_9 : Branch := ⟨.dd, "拟纳入目录管理的项目内容可能减损信用主体权利或者增加信用主体义务、社会影响较大的", "", "组织专家进行评估", "向社会公开征求意见"⟩
theorem rule_6b9207781be9_9 (e) :
    evaluate check_6b9207781be9_9 e = .opposed ↔ Violated check_6b9207781be9_9 e :=
  conflict_iff _ _
example : tests check_6b9207781be9_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第十五条（节选）　信用信息提供单位应当对其提供的信用信息的真实性、准确性负责，不得篡改、虚构信用信息。
义务与禁止
-/
def check_6b9207781be9_15 : Branch := ⟨.db, "", "信用信息提供单位", "对其提供的信用信息的真实性、准确性负责", "篡改、虚构信用信息"⟩
theorem rule_6b9207781be9_15 (e) :
    evaluate check_6b9207781be9_15 e = .opposed ↔ Violated check_6b9207781be9_15 e :=
  conflict_iff _ _
example : tests check_6b9207781be9_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第十九条（节选）　未经其同意，不得将该信息向第三方提供。
分句条件禁止
-/
def check_6b9207781be9_19 : Branch := ⟨.b, "未经其同意", "", "将该信息向第三方提供", ""⟩
theorem rule_6b9207781be9_19 (e) :
    evaluate check_6b9207781be9_19 e = .opposed ↔ Violated check_6b9207781be9_19 e :=
  conflict_iff _ _
example : tests check_6b9207781be9_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第十二条（节选）　种质资源保护单位具备提供条件的，应当按照规定提供，并与申请者签订种质资源获取与利用协议；
条件下的两项义务
-/
def check_359a14a5b043_12 : Branch := ⟨.dd, "种质资源保护单位具备提供条件的", "", "按照规定提供", "与申请者签订种质资源获取与利用协议"⟩
theorem rule_359a14a5b043_12 (e) :
    evaluate check_359a14a5b043_12 e = .opposed ↔ Violated check_359a14a5b043_12 e :=
  conflict_iff _ _
example : tests check_359a14a5b043_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第二十四条（节选）　公益项目实施周期超过六个月的，应当至少每三个月公开一次项目进展情况，并于项目结束后三个月内全面公开项目实施情况。
条件下的两项义务
-/
def check_0bf31ff8f023_24 : Branch := ⟨.dd, "公益项目实施周期超过六个月的", "", "至少每三个月公开一次项目进展情况", "于项目结束后三个月内全面公开项目实施情况"⟩
theorem rule_0bf31ff8f023_24 (e) :
    evaluate check_0bf31ff8f023_24 e = .opposed ↔ Violated check_0bf31ff8f023_24 e :=
  conflict_iff _ _
example : tests check_0bf31ff8f023_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第三十六条（节选）　县级以上人民政府发现下级人民政府不依法履行法定职责的，应当督促其及时改正；
分句条件义务
-/
def check_eae75f59858a_36 : Branch := ⟨.d, "县级以上人民政府发现下级人民政府不依法履行法定职责的", "", "督促其及时改正", ""⟩
theorem rule_eae75f59858a_36 (e) :
    evaluate check_eae75f59858a_36 e = .opposed ↔ Violated check_eae75f59858a_36 e :=
  conflict_iff _ _
example : tests check_eae75f59858a_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第十六条（节选）　用水单位应当加强节水设施运行维护管理，不得擅自停止使用节水设施。
义务与禁止
-/
def check_bc94d2a8ca32_16 : Branch := ⟨.db, "", "用水单位", "加强节水设施运行维护管理", "擅自停止使用节水设施"⟩
theorem rule_bc94d2a8ca32_16 (e) :
    evaluate check_bc94d2a8ca32_16 e = .opposed ↔ Violated check_bc94d2a8ca32_16 e :=
  conflict_iff _ _
example : tests check_bc94d2a8ca32_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第三十条（节选）　未经批准的，不得发布。
分句条件禁止
-/
def check_85d358200c7f_30 : Branch := ⟨.b, "未经批准的", "", "发布", ""⟩
theorem rule_85d358200c7f_30 (e) :
    evaluate check_85d358200c7f_30 e = .opposed ↔ Violated check_85d358200c7f_30 e :=
  conflict_iff _ _
example : tests check_85d358200c7f_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第九条（节选）　在有钉螺的水道两岸已建厕所和牲畜圈栏未达到无害化标准的，应当予以拆除或者设置粪便无害化处理设施。
分句条件义务
-/
def check_3a961b5359b9_9 : Branch := ⟨.d, "在有钉螺的水道两岸已建厕所和牲畜圈栏未达到无害化标准的", "", "予以拆除或者设置粪便无害化处理设施", ""⟩
theorem rule_3a961b5359b9_9 (e) :
    evaluate check_3a961b5359b9_9 e = .opposed ↔ Violated check_3a961b5359b9_9 e :=
  conflict_iff _ _
example : tests check_3a961b5359b9_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第十六条（节选）　施工期间，建设单位应当设专人负责工程的血防工作，并接受当地血吸虫病预防控制机构的指导；
条件下的两项义务
-/
def check_3a961b5359b9_16 : Branch := ⟨.dd, "施工期间", "建设单位", "设专人负责工程的血防工作", "接受当地血吸虫病预防控制机构的指导"⟩
theorem rule_3a961b5359b9_16 (e) :
    evaluate check_3a961b5359b9_16 e = .opposed ↔ Violated check_3a961b5359b9_16 e :=
  conflict_iff _ _
example : tests check_3a961b5359b9_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第十二条（节选）　各部门及其所属单位通过购置、建设等方式配置资产的，应当将配置需求纳入配置预算，并严格按照预算管理规定实施。
条件下的两项义务
-/
def check_c95021a4b8fc_12 : Branch := ⟨.dd, "各部门及其所属单位通过购置、建设等方式配置资产的", "", "将配置需求纳入配置预算", "严格按照预算管理规定实施"⟩
theorem rule_c95021a4b8fc_12 (e) :
    evaluate check_c95021a4b8fc_12 e = .opposed ↔ Violated check_c95021a4b8fc_12 e :=
  conflict_iff _ _
example : tests check_c95021a4b8fc_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第二十六条（节选）　出现资产盘盈盘亏的，应当按照财务、会计和资产管理制度有关规定处理，做到账实相符和账账相符。
分句条件义务
-/
def check_c95021a4b8fc_26 : Branch := ⟨.d, "出现资产盘盈盘亏的", "", "按照财务、会计和资产管理制度有关规定处理，做到账实相符和账账相符", ""⟩
theorem rule_c95021a4b8fc_26 (e) :
    evaluate check_c95021a4b8fc_26 e = .opposed ↔ Violated check_c95021a4b8fc_26 e :=
  conflict_iff _ _
example : tests check_c95021a4b8fc_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第三十条（节选）　行政执法机关对其他行政执法机关依法实施的行政执法活动有协助义务的，应当在法定职权范围内予以协助；
分句条件义务
-/
def check_5c25e84629db_30 : Branch := ⟨.d, "行政执法机关对其他行政执法机关依法实施的行政执法活动有协助义务的", "", "在法定职权范围内予以协助", ""⟩
theorem rule_5c25e84629db_30 (e) :
    evaluate check_5c25e84629db_30 e = .opposed ↔ Violated check_5c25e84629db_30 e :=
  conflict_iff _ _
example : tests check_5c25e84629db_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第三十一条（节选）　行政执法机关之间发生管辖权、执法协助、移送执法案件等争议时，应当依法协商解决；
分句条件义务
-/
def check_5c25e84629db_31 : Branch := ⟨.d, "行政执法机关之间发生管辖权、执法协助、移送执法案件等争议时", "", "依法协商解决", ""⟩
theorem rule_5c25e84629db_31 (e) :
    evaluate check_5c25e84629db_31 e = .opposed ↔ Violated check_5c25e84629db_31 e :=
  conflict_iff _ _
example : tests check_5c25e84629db_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第三十九条（节选）　对不采纳改正建议的，当地人民政府应当向其上级机关反映，并提请依法实施监督。
条件下的两项义务
-/
def check_5c25e84629db_39 : Branch := ⟨.dd, "对不采纳改正建议的", "当地人民政府", "向其上级机关反映", "提请依法实施监督"⟩
theorem rule_5c25e84629db_39 (e) :
    evaluate check_5c25e84629db_39 e = .opposed ↔ Violated check_5c25e84629db_39 e :=
  conflict_iff _ _
example : tests check_5c25e84629db_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第四十二条（节选）　在行政执法监督中发现行政执法机关及其行政执法人员违纪的，有关机关应当依法及时移送有关主管部门或者监察机关处理；
分句条件义务
-/
def check_5c25e84629db_42 : Branch := ⟨.d, "在行政执法监督中发现行政执法机关及其行政执法人员违纪的", "有关机关", "依法及时移送有关主管部门或者监察机关处理", ""⟩
theorem rule_5c25e84629db_42 (e) :
    evaluate check_5c25e84629db_42 e = .opposed ↔ Violated check_5c25e84629db_42 e :=
  conflict_iff _ _
example : tests check_5c25e84629db_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第十七条（节选）　经营商品或者提供服务以计量结算的，应当使用符合国家或者省规定的计量器具，不得估算计费。
条件下的义务与禁止
-/
def check_419863ec2cee_17 : Branch := ⟨.db, "经营商品或者提供服务以计量结算的", "", "使用符合国家或者省规定的计量器具", "估算计费"⟩
theorem rule_419863ec2cee_17 (e) :
    evaluate check_419863ec2cee_17 e = .opposed ↔ Violated check_419863ec2cee_17 e :=
  conflict_iff _ _
example : tests check_419863ec2cee_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第二十五条（节选）　任何单位和个人不得纵容、包庇计量违法行为，不得擅自启封、转移、隐匿、销毁、变卖被市场监督管理部门先行登记保存的物品。
两项禁止
-/
def check_419863ec2cee_25 : Branch := ⟨.bb, "", "任何单位和个人", "纵容、包庇计量违法行为", "擅自启封、转移、隐匿、销毁、变卖被市场监督管理部门先行登记保存的物品"⟩
theorem rule_419863ec2cee_25 (e) :
    evaluate check_419863ec2cee_25 e = .opposed ↔ Violated check_419863ec2cee_25 e :=
  conflict_iff _ _
example : tests check_419863ec2cee_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第十二条（节选）　企业不能对其生产过程中产生的废弃物开展综合利用的，应当支持其他单位利用，并对利用废弃物的单位给予装运补助费。
条件下的两项义务
-/
def check_1e422418cc69_12 : Branch := ⟨.dd, "企业不能对其生产过程中产生的废弃物开展综合利用的", "", "支持其他单位利用", "对利用废弃物的单位给予装运补助费"⟩
theorem rule_1e422418cc69_12 (e) :
    evaluate check_1e422418cc69_12 e = .opposed ↔ Violated check_1e422418cc69_12 e :=
  conflict_iff _ _
example : tests check_1e422418cc69_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第七条（节选）　不具备安全生产条件或者未落实安全生产管理制度的，不得从事道路运输经营活动。
分句条件禁止
-/
def check_6c94a8a8a5c2_7 : Branch := ⟨.b, "不具备安全生产条件或者未落实安全生产管理制度的", "", "从事道路运输经营活动", ""⟩
theorem rule_6c94a8a8a5c2_7 (e) :
    evaluate check_6c94a8a8a5c2_7 e = .opposed ↔ Violated check_6c94a8a8a5c2_7 e :=
  conflict_iff _ _
example : tests check_6c94a8a8a5c2_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第八条（节选）　经营者终止经营的，应当依法处理善后事宜，并向作出许可决定的运管机构缴销相关许可证件。
条件下的两项义务
-/
def check_6c94a8a8a5c2_8 : Branch := ⟨.dd, "经营者终止经营的", "", "依法处理善后事宜", "向作出许可决定的运管机构缴销相关许可证件"⟩
theorem rule_6c94a8a8a5c2_8 (e) :
    evaluate check_6c94a8a8a5c2_8 e = .opposed ↔ Violated check_6c94a8a8a5c2_8 e :=
  conflict_iff _ _
example : tests check_6c94a8a8a5c2_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第十条（节选）　因故未设置邮件接收场所、未提供接收快件的场地或者服务设施的，应当允许统一着装并佩戴标识的邮政企业、快递企业从业人员和车辆进入为用户提供服务，不得收取费用。
条件下的义务与禁止
-/
def check_2c9507505cfe_10 : Branch := ⟨.db, "因故未设置邮件接收场所、未提供接收快件的场地或者服务设施的", "", "允许统一着装并佩戴标识的邮政企业、快递企业从业人员和车辆进入为用户提供服务", "收取费用"⟩
theorem rule_2c9507505cfe_10 (e) :
    evaluate check_2c9507505cfe_10 e = .opposed ↔ Violated check_2c9507505cfe_10 e :=
  conflict_iff _ _
example : tests check_2c9507505cfe_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第四十八条（节选）　邮政管理部门作出审批决定前，应当征求所在地乡镇人民政府或者街道办事处以及用户的意见；
分句条件义务
-/
def check_2c9507505cfe_48 : Branch := ⟨.d, "邮政管理部门作出审批决定前", "", "征求所在地乡镇人民政府或者街道办事处以及用户的意见", ""⟩
theorem rule_2c9507505cfe_48 (e) :
    evaluate check_2c9507505cfe_48 e = .opposed ↔ Violated check_2c9507505cfe_48 e :=
  conflict_iff _ _
example : tests check_2c9507505cfe_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第十一条（节选）　确需新建、改建、扩建的，应当依法报有关主管部门批准；
分句条件义务
-/
def check_de1fa597a792_11 : Branch := ⟨.d, "确需新建、改建、扩建的", "", "依法报有关主管部门批准", ""⟩
theorem rule_de1fa597a792_11 (e) :
    evaluate check_de1fa597a792_11 e = .opposed ↔ Violated check_de1fa597a792_11 e :=
  conflict_iff _ _
example : tests check_de1fa597a792_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第二十一条（节选）　确需升放飞行器的，应当遵守国家、省有关规定，并采取必要的安全防护措施。
条件下的两项义务
-/
def check_de1fa597a792_21 : Branch := ⟨.dd, "确需升放飞行器的", "", "遵守国家、省有关规定", "采取必要的安全防护措施"⟩
theorem rule_de1fa597a792_21 (e) :
    evaluate check_de1fa597a792_21 e = .opposed ↔ Violated check_de1fa597a792_21 e :=
  conflict_iff _ _
example : tests check_de1fa597a792_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第二十四条（节选）　铁路隧道建成后，铁路建设单位或者铁路运输企业应当在铁路隧道上方、两端设置易于识别的警示、保护标志，公告保护范围和联系方式。
分句条件义务
-/
def check_de1fa597a792_24 : Branch := ⟨.d, "铁路隧道建成后", "铁路建设单位或者铁路运输企业", "在铁路隧道上方、两端设置易于识别的警示、保护标志，公告保护范围和联系方式", ""⟩
theorem rule_de1fa597a792_24 (e) :
    evaluate check_de1fa597a792_24 e = .opposed ↔ Violated check_de1fa597a792_24 e :=
  conflict_iff _ _
example : tests check_de1fa597a792_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第三十二条（节选）　铁路线路安全保护区内既有建筑物、构筑物危及铁路安全的，应当采取安全防护措施；
分句条件义务
-/
def check_de1fa597a792_32 : Branch := ⟨.d, "铁路线路安全保护区内既有建筑物、构筑物危及铁路安全的", "", "采取安全防护措施", ""⟩
theorem rule_de1fa597a792_32 (e) :
    evaluate check_de1fa597a792_32 e = .opposed ↔ Violated check_de1fa597a792_32 e :=
  conflict_iff _ _
example : tests check_de1fa597a792_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第三十九条（节选）　铁路运营指挥调度无线电频率受到干扰的，铁路运输企业应当立即采取排查措施并报告无线电管理机构、铁路监管部门；
分句条件义务
-/
def check_de1fa597a792_39 : Branch := ⟨.d, "铁路运营指挥调度无线电频率受到干扰的", "铁路运输企业", "立即采取排查措施并报告无线电管理机构、铁路监管部门", ""⟩
theorem rule_de1fa597a792_39 (e) :
    evaluate check_de1fa597a792_39 e = .opposed ↔ Violated check_de1fa597a792_39 e :=
  conflict_iff _ _
example : tests check_de1fa597a792_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第二十条（节选）　船舶修造、拆解单位在对载运散装液体危险货物的船舶进行检修、拆解等作业前，应当按照规定核查洗舱情况；
分句条件义务
-/
def check_5dcb054b2bcb_20 : Branch := ⟨.d, "船舶修造、拆解单位在对载运散装液体危险货物的船舶进行检修、拆解等作业前", "", "按照规定核查洗舱情况", ""⟩
theorem rule_5dcb054b2bcb_20 (e) :
    evaluate check_5dcb054b2bcb_20 e = .opposed ↔ Violated check_5dcb054b2bcb_20 e :=
  conflict_iff _ _
example : tests check_5dcb054b2bcb_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第十四条（节选）　任何单位和个人不得侵占、毁损、拆除或者擅自移动地震监测设施，不得危害地震观测环境。
两项禁止
-/
def check_2a344d7569b3_14 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁损、拆除或者擅自移动地震监测设施", "危害地震观测环境"⟩
theorem rule_2a344d7569b3_14 (e) :
    evaluate check_2a344d7569b3_14 e = .opposed ↔ Violated check_2a344d7569b3_14 e :=
  conflict_iff _ _
example : tests check_2a344d7569b3_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第三十九条（节选）　重大、较大及一般地震灾害发生后，省人民政府应当根据实际需要，组织有关部门和地震灾区的市、县级人民政府编制地震灾后恢复重建规划。
分句条件义务
-/
def check_2a344d7569b3_39 : Branch := ⟨.d, "重大、较大及一般地震灾害发生后", "省人民政府", "根据实际需要，组织有关部门和地震灾区的市、县级人民政府编制地震灾后恢复重建规划", ""⟩
theorem rule_2a344d7569b3_39 (e) :
    evaluate check_2a344d7569b3_39 e = .opposed ↔ Violated check_2a344d7569b3_39 e :=
  conflict_iff _ _
example : tests check_2a344d7569b3_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第四十一条（节选）　集体协商双方因签订集体合同发生争议的，应当协商解决；
分句条件义务
-/
def check_a22c73038ed0_41 : Branch := ⟨.d, "集体协商双方因签订集体合同发生争议的", "", "协商解决", ""⟩
theorem rule_a22c73038ed0_41 (e) :
    evaluate check_a22c73038ed0_41 e = .opposed ↔ Violated check_a22c73038ed0_41 e :=
  conflict_iff _ _
example : tests check_a22c73038ed0_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第五条（节选）　经查证举报属实的，应当给予奖励。
分句条件义务
-/
def check_a86c08691218_5 : Branch := ⟨.d, "经查证举报属实的", "", "给予奖励", ""⟩
theorem rule_a86c08691218_5 (e) :
    evaluate check_a86c08691218_5 e = .opposed ↔ Violated check_a86c08691218_5 e :=
  conflict_iff _ _
example : tests check_a86c08691218_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第十二条（节选）　发现违反治安管理行为的，应当直接向公安机关报案。
分句条件义务
-/
def check_a86c08691218_12 : Branch := ⟨.d, "发现违反治安管理行为的", "", "直接向公安机关报案", ""⟩
theorem rule_a86c08691218_12 (e) :
    evaluate check_a86c08691218_12 e = .opposed ↔ Violated check_a86c08691218_12 e :=
  conflict_iff _ _
example : tests check_a86c08691218_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第十八条（节选）　对可能存在未成年人犯罪行为或者未成年人遭受不法侵害的，应当立即向公安机关报告。
分句条件义务
-/
def check_cfc90dae5a2f_18 : Branch := ⟨.d, "对可能存在未成年人犯罪行为或者未成年人遭受不法侵害的", "", "立即向公安机关报告", ""⟩
theorem rule_cfc90dae5a2f_18 (e) :
    evaluate check_cfc90dae5a2f_18 e = .opposed ↔ Violated check_cfc90dae5a2f_18 e :=
  conflict_iff _ _
example : tests check_cfc90dae5a2f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第二十八条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_cfc90dae5a2f_28 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_cfc90dae5a2f_28 (e) :
    evaluate check_cfc90dae5a2f_28 e = .opposed ↔ Violated check_cfc90dae5a2f_28 e :=
  conflict_iff _ _
example : tests check_cfc90dae5a2f_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第三十六条（节选）　无正当理由的，学校和未成年学生的父母或者其他监护人应当督促其返校学习。
分句条件义务
-/
def check_cfc90dae5a2f_36 : Branch := ⟨.d, "无正当理由的", "学校和未成年学生的父母或者其他监护人", "督促其返校学习", ""⟩
theorem rule_cfc90dae5a2f_36 (e) :
    evaluate check_cfc90dae5a2f_36 e = .opposed ↔ Violated check_cfc90dae5a2f_36 e :=
  conflict_iff _ _
example : tests check_cfc90dae5a2f_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第三十七条（节选）　无法与其父母或者其他监护人、学校取得联系的，应当护送未成年人到救助保护机构接受救助。
分句条件义务
-/
def check_cfc90dae5a2f_37 : Branch := ⟨.d, "无法与其父母或者其他监护人、学校取得联系的", "", "护送未成年人到救助保护机构接受救助", ""⟩
theorem rule_cfc90dae5a2f_37 (e) :
    evaluate check_cfc90dae5a2f_37 e = .opposed ↔ Violated check_cfc90dae5a2f_37 e :=
  conflict_iff _ _
example : tests check_cfc90dae5a2f_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四十条（节选）　公安机关接到报告或者发现有上述情形的，应当及时依法查处；
分句条件义务
-/
def check_cfc90dae5a2f_40 : Branch := ⟨.d, "公安机关接到报告或者发现有上述情形的", "", "及时依法查处", ""⟩
theorem rule_cfc90dae5a2f_40 (e) :
    evaluate check_cfc90dae5a2f_40 e = .opposed ↔ Violated check_cfc90dae5a2f_40 e :=
  conflict_iff _ _
example : tests check_cfc90dae5a2f_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第十一条（节选）　风景名胜区经批准设立并公布后，风景名胜区管理机构应当按照批准的风景名胜区范围及核心景区范围，设置界桩、徽志。
分句条件义务
-/
def check_bb41621a16cb_11 : Branch := ⟨.d, "风景名胜区经批准设立并公布后", "风景名胜区管理机构", "按照批准的风景名胜区范围及核心景区范围，设置界桩、徽志", ""⟩
theorem rule_bb41621a16cb_11 (e) :
    evaluate check_bb41621a16cb_11 e = .opposed ↔ Violated check_bb41621a16cb_11 e :=
  conflict_iff _ _
example : tests check_bb41621a16cb_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第十三条（节选）　风景名胜区经批准设立后，应当自批准设立之日起二年内编制完成风景名胜区总体规划，并依法编制风景名胜区详细规划。
条件下的两项义务
-/
def check_bb41621a16cb_13 : Branch := ⟨.dd, "风景名胜区经批准设立后", "", "自批准设立之日起二年内编制完成风景名胜区总体规划", "依法编制风景名胜区详细规划"⟩
theorem rule_bb41621a16cb_13 (e) :
    evaluate check_bb41621a16cb_13 e = .opposed ↔ Violated check_bb41621a16cb_13 e :=
  conflict_iff _ _
example : tests check_bb41621a16cb_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第十五条（节选）　从事保健食品经营的，应当依法取得相应的许可，并在许可的范围、地点从事保健食品经营活动。
条件下的两项义务
-/
def check_73230c315ebb_15 : Branch := ⟨.dd, "从事保健食品经营的", "", "依法取得相应的许可", "在许可的范围、地点从事保健食品经营活动"⟩
theorem rule_73230c315ebb_15 (e) :
    evaluate check_73230c315ebb_15 e = .opposed ↔ Violated check_73230c315ebb_15 e :=
  conflict_iff _ _
example : tests check_73230c315ebb_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第二十条（节选）　从事集体用餐配送的，应当取得包含集体用餐配送经营的食品经营许可。
分句条件义务
-/
def check_73230c315ebb_20 : Branch := ⟨.d, "从事集体用餐配送的", "", "取得包含集体用餐配送经营的食品经营许可", ""⟩
theorem rule_73230c315ebb_20 (e) :
    evaluate check_73230c315ebb_20 e = .opposed ↔ Violated check_73230c315ebb_20 e :=
  conflict_iff _ _
example : tests check_73230c315ebb_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第二十三条（节选）　发现有食品安全违法行为的，应当及时报告所在地食品安全监督管理部门。
分句条件义务
-/
def check_73230c315ebb_23 : Branch := ⟨.d, "发现有食品安全违法行为的", "", "及时报告所在地食品安全监督管理部门", ""⟩
theorem rule_73230c315ebb_23 (e) :
    evaluate check_73230c315ebb_23 e = .opposed ↔ Violated check_73230c315ebb_23 e :=
  conflict_iff _ _
example : tests check_73230c315ebb_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第六十条（节选）　抽检不合格的，应当依法处理。
分句条件义务
-/
def check_73230c315ebb_60 : Branch := ⟨.d, "抽检不合格的", "", "依法处理", ""⟩
theorem rule_73230c315ebb_60 (e) :
    evaluate check_73230c315ebb_60 e = .opposed ↔ Violated check_73230c315ebb_60 e :=
  conflict_iff _ _
example : tests check_73230c315ebb_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第七条（节选）　任何单位和个人不得破坏、损坏或者非法占用高速公路、高速公路用地及高速公路附属设施，不得在高速公路上及服务区内非法设卡、收费、罚款和拦截检查车辆。
两项禁止
-/
def check_b3ba3e7c2f82_7 : Branch := ⟨.bb, "", "任何单位和个人", "破坏、损坏或者非法占用高速公路、高速公路用地及高速公路附属设施", "在高速公路上及服务区内非法设卡、收费、罚款和拦截检查车辆"⟩
theorem rule_b3ba3e7c2f82_7 (e) :
    evaluate check_b3ba3e7c2f82_7 e = .opposed ↔ Violated check_b3ba3e7c2f82_7 e :=
  conflict_iff _ _
example : tests check_b3ba3e7c2f82_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第八条（节选）　损坏严重难以及时修复的，所在地人民政府应当及时组织抢修。
分句条件义务
-/
def check_b3ba3e7c2f82_8 : Branch := ⟨.d, "损坏严重难以及时修复的", "所在地人民政府", "及时组织抢修", ""⟩
theorem rule_b3ba3e7c2f82_8 (e) :
    evaluate check_b3ba3e7c2f82_8 e = .opposed ↔ Violated check_b3ba3e7c2f82_8 e :=
  conflict_iff _ _
example : tests check_b3ba3e7c2f82_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第四十一条（节选）　采取措施后仍难以保证交通安全确需封闭高速公路的，省公安机关交通管理部门应当征求省人民政府交通运输主管部门意见后实施，并及时向社会公告。
条件下的两项义务
-/
def check_b3ba3e7c2f82_41 : Branch := ⟨.dd, "采取措施后仍难以保证交通安全确需封闭高速公路的", "省公安机关交通管理部门", "征求省人民政府交通运输主管部门意见后实施", "及时向社会公告"⟩
theorem rule_b3ba3e7c2f82_41 (e) :
    evaluate check_b3ba3e7c2f82_41 e = .opposed ↔ Violated check_b3ba3e7c2f82_41 e :=
  conflict_iff _ _
example : tests check_b3ba3e7c2f82_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第十六条（节选）　确需变更或者调整的，应当按照原程序报请批准。
分句条件义务
-/
def check_c51764d30e3d_16 : Branch := ⟨.d, "确需变更或者调整的", "", "按照原程序报请批准", ""⟩
theorem rule_c51764d30e3d_16 (e) :
    evaluate check_c51764d30e3d_16 e = .opposed ↔ Violated check_c51764d30e3d_16 e :=
  conflict_iff _ _
example : tests check_c51764d30e3d_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
