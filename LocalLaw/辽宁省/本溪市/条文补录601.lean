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

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第二十四条（节选）　施工影响城市供水设施安全的，建设单位应当与供水企业商定保护措施，并签订协议。
条件下的两项义务
-/
def check_2e50890532d3_24 : Branch := ⟨.dd, "施工影响城市供水设施安全的", "建设单位", "与供水企业商定保护措施", "签订协议"⟩
theorem rule_2e50890532d3_24 (e) :
    evaluate check_2e50890532d3_24 e = .opposed ↔ Violated check_2e50890532d3_24 e :=
  conflict_iff _ _
example : tests check_2e50890532d3_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第八条（节选）　市规划部门在编制控制性详细规划和修建性详细规划时，应当根据地块开发强度、人口指标、城市公共交通承载力以及各种交通方式有效衔接等因素，合理确定城市公共交通设施的布局和规模。
分句条件义务
-/
def check_85417078c8b3_8 : Branch := ⟨.d, "市规划部门在编制控制性详细规划和修建性详细规划时", "", "根据地块开发强度、人口指标、城市公共交通承载力以及各种交通方式有效衔接等因素，合理确定城市公共交通设施的布局和规模", ""⟩
theorem rule_85417078c8b3_8 (e) :
    evaluate check_85417078c8b3_8 e = .opposed ↔ Violated check_85417078c8b3_8 e :=
  conflict_iff _ _
example : tests check_85417078c8b3_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第二十五条（节选）　举办公益、商业等活动需要占用城市道路、公共场地的，应当按照有关规定办理审批手续，并在指定的时间和范围从事相关活动；
条件下的两项义务
-/
def check_706c2240a204_25 : Branch := ⟨.dd, "举办公益、商业等活动需要占用城市道路、公共场地的", "", "按照有关规定办理审批手续", "在指定的时间和范围从事相关活动"⟩
theorem rule_706c2240a204_25 (e) :
    evaluate check_706c2240a204_25 e = .opposed ↔ Violated check_706c2240a204_25 e :=
  conflict_iff _ _
example : tests check_706c2240a204_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第八条（节选）　监护人代为申请登记的，应当提交证明监护人身份的材料；
分句条件义务
-/
def check_20d1ccc376ad_8 : Branch := ⟨.d, "监护人代为申请登记的", "", "提交证明监护人身份的材料", ""⟩
theorem rule_20d1ccc376ad_8 (e) :
    evaluate check_20d1ccc376ad_8 e = .opposed ↔ Violated check_20d1ccc376ad_8 e :=
  conflict_iff _ _
example : tests check_20d1ccc376ad_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第三十条（节选）　所有人或使用人需要改变房屋用途、结构时，应当征得其他毗连房屋所有人的书面同意；
分句条件义务
-/
def check_20d1ccc376ad_30 : Branch := ⟨.d, "所有人或使用人需要改变房屋用途、结构时", "", "征得其他毗连房屋所有人的书面同意", ""⟩
theorem rule_20d1ccc376ad_30 (e) :
    evaluate check_20d1ccc376ad_30 e = .opposed ↔ Violated check_20d1ccc376ad_30 e :=
  conflict_iff _ _
example : tests check_20d1ccc376ad_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第三十一条（节选）　确需改变的，应当向房屋管理单位或物业服务企业提出书面申请并提供有关房产资料，到有关部门办理相关手续后报房产行政主管部门备案。
分句条件义务
-/
def check_20d1ccc376ad_31 : Branch := ⟨.d, "确需改变的", "", "向房屋管理单位或物业服务企业提出书面申请并提供有关房产资料，到有关部门办理相关手续后报房产行政主管部门备案", ""⟩
theorem rule_20d1ccc376ad_31 (e) :
    evaluate check_20d1ccc376ad_31 e = .opposed ↔ Violated check_20d1ccc376ad_31 e :=
  conflict_iff _ _
example : tests check_20d1ccc376ad_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第九条（节选）　注册地在本市以外的装饰装修企业到本市从事房屋室内装饰装修活动的，应当持相关资料到市房产行政主管部门备案，并接受工程所在地房产行政主管部门的监督管理。
条件下的两项义务
-/
def check_41179af19f2f_9 : Branch := ⟨.dd, "注册地在本市以外的装饰装修企业到本市从事房屋室内装饰装修活动的", "", "持相关资料到市房产行政主管部门备案", "接受工程所在地房产行政主管部门的监督管理"⟩
theorem rule_41179af19f2f_9 (e) :
    evaluate check_41179af19f2f_9 e = .opposed ↔ Violated check_41179af19f2f_9 e :=
  conflict_iff _ _
example : tests check_41179af19f2f_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第十九条（节选）　如需变更、注销或者停止使用的，停车场管理单位应当到有关部门办理相关手续。
分句条件义务
-/
def check_e342a16ff523_19 : Branch := ⟨.d, "如需变更、注销或者停止使用的", "停车场管理单位", "到有关部门办理相关手续", ""⟩
theorem rule_e342a16ff523_19 (e) :
    evaluate check_e342a16ff523_19 e = .opposed ↔ Violated check_e342a16ff523_19 e :=
  conflict_iff _ _
example : tests check_e342a16ff523_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第二十条（节选）　设施损坏的，应当及时修复；
分句条件义务
-/
def check_e342a16ff523_20 : Branch := ⟨.d, "设施损坏的", "", "及时修复", ""⟩
theorem rule_e342a16ff523_20 (e) :
    evaluate check_e342a16ff523_20 e = .opposed ↔ Violated check_e342a16ff523_20 e :=
  conflict_iff _ _
example : tests check_e342a16ff523_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第二十八条（节选）　可行性研究报请批准时，必须附有同级人民政府城市规划行政主管部门核发的建设项目《选址意见书》。
分句条件义务
-/
def check_2665932de1b0_28 : Branch := ⟨.d, "可行性研究报请批准时", "", "附有同级人民政府城市规划行政主管部门核发的建设项目《选址意见书》", ""⟩
theorem rule_2665932de1b0_28 (e) :
    evaluate check_2665932de1b0_28 e = .opposed ↔ Violated check_2665932de1b0_28 e :=
  conflict_iff _ _
example : tests check_2665932de1b0_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第三十八条（节选）　需要改变的，必须经原发证机关同意，并办理变更手续。
条件下的两项义务
-/
def check_2665932de1b0_38 : Branch := ⟨.dd, "需要改变的", "", "经原发证机关同意", "办理变更手续"⟩
theorem rule_2665932de1b0_38 (e) :
    evaluate check_2665932de1b0_38 e = .opposed ↔ Violated check_2665932de1b0_38 e :=
  conflict_iff _ _
example : tests check_2665932de1b0_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第十二条（节选）　生产经营单位必须按照规定标准提取保证安全生产所必需的安全费用，不得挪作他用。
义务与禁止
-/
def check_65ffe5cd980a_12 : Branch := ⟨.db, "", "生产经营单位", "按照规定标准提取保证安全生产所必需的安全费用", "挪作他用"⟩
theorem rule_65ffe5cd980a_12 (e) :
    evaluate check_65ffe5cd980a_12 e = .opposed ↔ Violated check_65ffe5cd980a_12 e :=
  conflict_iff _ _
example : tests check_65ffe5cd980a_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第十三条（节选）　从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_65ffe5cd980a_13 : Branch := ⟨.d, "从业人员在一百人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_65ffe5cd980a_13 (e) :
    evaluate check_65ffe5cd980a_13 e = .opposed ↔ Violated check_65ffe5cd980a_13 e :=
  conflict_iff _ _
example : tests check_65ffe5cd980a_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第十八条（节选）　市政设施养护维修作业时，有关单位和个人应当配合，不得阻碍施工。
条件下的义务与禁止
-/
def check_e302e78354fc_18 : Branch := ⟨.db, "市政设施养护维修作业时", "有关单位和个人", "配合", "阻碍施工"⟩
theorem rule_e302e78354fc_18 (e) :
    evaluate check_e302e78354fc_18 e = .opposed ↔ Violated check_e302e78354fc_18 e :=
  conflict_iff _ _
example : tests check_e302e78354fc_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第十五条（节选）　项目建设征占林地时，应当避让挂牌保护的枫树；
分句条件义务
-/
def check_3a9ad7149e42_15 : Branch := ⟨.d, "项目建设征占林地时", "", "避让挂牌保护的枫树", ""⟩
theorem rule_3a9ad7149e42_15 (e) :
    evaluate check_3a9ad7149e42_15 e = .opposed ↔ Violated check_3a9ad7149e42_15 e :=
  conflict_iff _ _
example : tests check_3a9ad7149e42_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第六条（节选）　任何组织和个人不得强迫或阻碍林权权利人进行森林资源流转，不得侵占、截留、挪用和平调森林资源流转收益。
两项禁止
-/
def check_f68e13a011d1_6 : Branch := ⟨.bb, "", "任何组织和个人", "强迫或阻碍林权权利人进行森林资源流转", "侵占、截留、挪用和平调森林资源流转收益"⟩
theorem rule_f68e13a011d1_6 (e) :
    evaluate check_f68e13a011d1_6 e = .opposed ↔ Violated check_f68e13a011d1_6 e :=
  conflict_iff _ _
example : tests check_f68e13a011d1_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第十条（节选）　依法承包取得的森林资源采取转让方式流转的，应当经原发包的集体经济组织同意；
分句条件义务
-/
def check_f68e13a011d1_10 : Branch := ⟨.d, "依法承包取得的森林资源采取转让方式流转的", "", "经原发包的集体经济组织同意", ""⟩
theorem rule_f68e13a011d1_10 (e) :
    evaluate check_f68e13a011d1_10 e = .opposed ↔ Violated check_f68e13a011d1_10 e :=
  conflict_iff _ _
example : tests check_f68e13a011d1_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第十六条（节选）　森林采伐后，核发林木采伐许可证的部门应当对采伐作业质量组织检查验收，签发采伐作业质量验收证明。
分句条件义务
-/
def check_fcf47e6b22a1_16 : Branch := ⟨.d, "森林采伐后", "核发林木采伐许可证的部门", "对采伐作业质量组织检查验收，签发采伐作业质量验收证明", ""⟩
theorem rule_fcf47e6b22a1_16 (e) :
    evaluate check_fcf47e6b22a1_16 e = .opposed ↔ Violated check_fcf47e6b22a1_16 e :=
  conflict_iff _ _
example : tests check_fcf47e6b22a1_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第二十九条（节选）　市、县(区)人民政府启动气象灾害应急预案后，有关部门和单位应当按照职责和气象灾害应急预案确定的分工，做好相应的应急处置工作。
分句条件义务
-/
def check_85c3ef75d930_29 : Branch := ⟨.d, "市、县(区)人民政府启动气象灾害应急预案后", "有关部门和单位", "按照职责和气象灾害应急预案确定的分工，做好相应的应急处置工作", ""⟩
theorem rule_85c3ef75d930_29 (e) :
    evaluate check_85c3ef75d930_29 e = .opposed ↔ Violated check_85c3ef75d930_29 e :=
  conflict_iff _ _
example : tests check_85c3ef75d930_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第七条（节选）　未经业主大会同意，不得改变物业管理用房用途，不得买卖和抵押。
条件下的两项禁止
-/
def check_aebbb4524b01_7 : Branch := ⟨.bb, "未经业主大会同意", "", "改变物业管理用房用途", "买卖和抵押"⟩
theorem rule_aebbb4524b01_7 (e) :
    evaluate check_aebbb4524b01_7 e = .opposed ↔ Violated check_aebbb4524b01_7 e :=
  conflict_iff _ _
example : tests check_aebbb4524b01_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第十一条（节选）　属于建设单位所有的，建设单位应当提供权属证明文件，并优先为业主提供服务。
条件下的两项义务
-/
def check_aebbb4524b01_11 : Branch := ⟨.dd, "属于建设单位所有的", "建设单位", "提供权属证明文件", "优先为业主提供服务"⟩
theorem rule_aebbb4524b01_11 (e) :
    evaluate check_aebbb4524b01_11 e = .opposed ↔ Violated check_aebbb4524b01_11 e :=
  conflict_iff _ _
example : tests check_aebbb4524b01_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第三十二条（节选）　物业服务企业应当在其资质许可的范围内从事物业管理活动，不得以转让或者以出租、挂靠、外借等形式变相转让物业服务企业资质证书；
义务与禁止
-/
def check_aebbb4524b01_32 : Branch := ⟨.db, "", "物业服务企业", "在其资质许可的范围内从事物业管理活动", "以转让或者以出租、挂靠、外借等形式变相转让物业服务企业资质证书"⟩
theorem rule_aebbb4524b01_32 (e) :
    evaluate check_aebbb4524b01_32 e = .opposed ↔ Violated check_aebbb4524b01_32 e :=
  conflict_iff _ _
example : tests check_aebbb4524b01_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第三十四条（节选）　业主大会决定不再续聘的，业主委员会应当书面告知街道办事处、乡（镇）人民政府，并到所在地自治县、区物业行政主管部门备案。
条件下的两项义务
-/
def check_aebbb4524b01_34 : Branch := ⟨.dd, "业主大会决定不再续聘的", "业主委员会", "书面告知街道办事处、乡（镇）人民政府", "到所在地自治县、区物业行政主管部门备案"⟩
theorem rule_aebbb4524b01_34 (e) :
    evaluate check_aebbb4524b01_34 e = .opposed ↔ Violated check_aebbb4524b01_34 e :=
  conflict_iff _ _
example : tests check_aebbb4524b01_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第四十四条（节选）　房屋装修人在房屋装饰装修开工前，应当告知相邻业主，并到物业服务企业进行登记备案；
条件下的两项义务
-/
def check_aebbb4524b01_44 : Branch := ⟨.dd, "房屋装修人在房屋装饰装修开工前", "", "告知相邻业主", "到物业服务企业进行登记备案"⟩
theorem rule_aebbb4524b01_44 (e) :
    evaluate check_aebbb4524b01_44 e = .opposed ↔ Violated check_aebbb4524b01_44 e :=
  conflict_iff _ _
example : tests check_aebbb4524b01_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第四十五条（节选）　业主在装修房屋时，应当预留维修空间，不得将共用上下水管网、供暖、燃气、供电等共用设施进行全封闭装修；
条件下的义务与禁止
-/
def check_aebbb4524b01_45 : Branch := ⟨.db, "业主在装修房屋时", "", "预留维修空间", "将共用上下水管网、供暖、燃气、供电等共用设施进行全封闭装修"⟩
theorem rule_aebbb4524b01_45 (e) :
    evaluate check_aebbb4524b01_45 e = .opposed ↔ Violated check_aebbb4524b01_45 e :=
  conflict_iff _ _
example : tests check_aebbb4524b01_45 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第五十五条（节选）　对署名举报的，应当将处理结果书面告知当事人。
分句条件义务
-/
def check_aebbb4524b01_55 : Branch := ⟨.d, "对署名举报的", "", "将处理结果书面告知当事人", ""⟩
theorem rule_aebbb4524b01_55 (e) :
    evaluate check_aebbb4524b01_55 e = .opposed ↔ Violated check_aebbb4524b01_55 e :=
  conflict_iff _ _
example : tests check_aebbb4524b01_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第六十一条（节选）　业主、物业使用人逾期不交纳物业服务费用的，业主委员会应当督促其限期交纳；
分句条件义务
-/
def check_aebbb4524b01_61 : Branch := ⟨.d, "业主、物业使用人逾期不交纳物业服务费用的", "业主委员会", "督促其限期交纳", ""⟩
theorem rule_aebbb4524b01_61 (e) :
    evaluate check_aebbb4524b01_61 e = .opposed ↔ Violated check_aebbb4524b01_61 e :=
  conflict_iff _ _
example : tests check_aebbb4524b01_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第十九条（节选）　超过4米高度的车辆或机械通过架空电力线路时，必须采取安全措施，并经县级以上的电力管理部门批准。
条件下的两项义务
-/
def check_fd4160b97f50_19 : Branch := ⟨.dd, "超过4米高度的车辆或机械通过架空电力线路时", "", "采取安全措施", "经县级以上的电力管理部门批准"⟩
theorem rule_fd4160b97f50_19 (e) :
    evaluate check_fd4160b97f50_19 e = .opposed ↔ Violated check_fd4160b97f50_19 e :=
  conflict_iff _ _
example : tests check_fd4160b97f50_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第十三条（节选）　任何单位和个人应当自觉尊重、保护红色资源，不得从事有碍于红色资源保护和传承的活动。
义务与禁止
-/
def check_1358dffe842e_13 : Branch := ⟨.db, "", "任何单位和个人", "自觉尊重、保护红色资源", "从事有碍于红色资源保护和传承的活动"⟩
theorem rule_1358dffe842e_13 (e) :
    evaluate check_1358dffe842e_13 e = .opposed ↔ Violated check_1358dffe842e_13 e :=
  conflict_iff _ _
example : tests check_1358dffe842e_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第九条（节选）　新建矿山申请办理采矿许可证时，应当按照自然资源部绿色建设行业规范和省级绿色矿山建设标准，编制绿色矿山建设规划。
分句条件义务
-/
def check_04824f619835_9 : Branch := ⟨.d, "新建矿山申请办理采矿许可证时", "", "按照自然资源部绿色建设行业规范和省级绿色矿山建设标准，编制绿色矿山建设规划", ""⟩
theorem rule_04824f619835_9 (e) :
    evaluate check_04824f619835_9 e = .opposed ↔ Violated check_04824f619835_9 e :=
  conflict_iff _ _
example : tests check_04824f619835_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第十二条（节选）　在饮用水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_ddc9b75de941_12 : Branch := ⟨.d, "在饮用水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_ddc9b75de941_12 (e) :
    evaluate check_ddc9b75de941_12 e = .opposed ↔ Violated check_ddc9b75de941_12 e :=
  conflict_iff _ _
example : tests check_ddc9b75de941_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第十八条（节选）　涉嫌违法且本部门有管辖权的，应当依法立案查处；
分句条件义务
-/
def check_ddc9b75de941_18 : Branch := ⟨.d, "涉嫌违法且本部门有管辖权的", "", "依法立案查处", ""⟩
theorem rule_ddc9b75de941_18 (e) :
    evaluate check_ddc9b75de941_18 e = .opposed ↔ Violated check_ddc9b75de941_18 e :=
  conflict_iff _ _
example : tests check_ddc9b75de941_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第十条（节选）　执收单位应当按照规定的非税收项目、标准和范围、期限征收非税收入，不得擅自减征、缓征、免征。
义务与禁止
-/
def check_2626df5d829c_10 : Branch := ⟨.db, "", "执收单位", "按照规定的非税收项目、标准和范围、期限征收非税收入", "擅自减征、缓征、免征"⟩
theorem rule_2626df5d829c_10 (e) :
    evaluate check_2626df5d829c_10 e = .opposed ↔ Violated check_2626df5d829c_10 e :=
  conflict_iff _ _
example : tests check_2626df5d829c_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第十二条（节选）　缴款义务人应当按照规定的时间、方式、途径和标准缴纳非税收入款项，不得逃避缴纳义务。
义务与禁止
-/
def check_2626df5d829c_12 : Branch := ⟨.db, "", "缴款义务人", "按照规定的时间、方式、途径和标准缴纳非税收入款项", "逃避缴纳义务"⟩
theorem rule_2626df5d829c_12 (e) :
    evaluate check_2626df5d829c_12 e = .opposed ↔ Violated check_2626df5d829c_12 e :=
  conflict_iff _ _
example : tests check_2626df5d829c_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第十九条（节选）　非税收入票据遗失的，执收单位应当及时报告本级财政非税收入管理机构，并公告作废。
条件下的两项义务
-/
def check_2626df5d829c_19 : Branch := ⟨.dd, "非税收入票据遗失的", "执收单位", "及时报告本级财政非税收入管理机构", "公告作废"⟩
theorem rule_2626df5d829c_19 (e) :
    evaluate check_2626df5d829c_19 e = .opposed ↔ Violated check_2626df5d829c_19 e :=
  conflict_iff _ _
example : tests check_2626df5d829c_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
