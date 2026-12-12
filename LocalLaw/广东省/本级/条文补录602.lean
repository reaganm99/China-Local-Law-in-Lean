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

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第二十二条（节选）　提供交通、住宿、餐饮、游览、娱乐等代订服务的，应当选择具有相应资质的经营者作为服务供应商。
分句条件义务
-/
def check_42272f657f0e_22 : Branch := ⟨.d, "提供交通、住宿、餐饮、游览、娱乐等代订服务的", "", "选择具有相应资质的经营者作为服务供应商", ""⟩
theorem rule_42272f657f0e_22 (e) :
    evaluate check_42272f657f0e_22 e = .opposed ↔ Violated check_42272f657f0e_22 e :=
  conflict_iff _ _
example : tests check_42272f657f0e_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第二十三条（节选）　发现严重违法行为的，应当立即停止提供网络交易平台服务，并报告所在地旅游主管部门。
条件下的两项义务
-/
def check_42272f657f0e_23 : Branch := ⟨.dd, "发现严重违法行为的", "", "立即停止提供网络交易平台服务", "报告所在地旅游主管部门"⟩
theorem rule_42272f657f0e_23 (e) :
    evaluate check_42272f657f0e_23 e = .opposed ↔ Violated check_42272f657f0e_23 e :=
  conflict_iff _ _
example : tests check_42272f657f0e_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第四十三条（节选）　封闭型景区开放经营前，景区经营者应当向景区主管部门申请核定景区最大承载量，制定和实施旅游者流量控制方案。
分句条件义务
-/
def check_42272f657f0e_43 : Branch := ⟨.d, "封闭型景区开放经营前", "景区经营者", "向景区主管部门申请核定景区最大承载量，制定和实施旅游者流量控制方案", ""⟩
theorem rule_42272f657f0e_43 (e) :
    evaluate check_42272f657f0e_43 e = .opposed ↔ Violated check_42272f657f0e_43 e :=
  conflict_iff _ _
example : tests check_42272f657f0e_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第二十九条（节选）　干扰无法消除的，应当将干扰的相关信息提交无线电主管部门处理。
分句条件义务
-/
def check_ef99b9ac4dbb_29 : Branch := ⟨.d, "干扰无法消除的", "", "将干扰的相关信息提交无线电主管部门处理", ""⟩
theorem rule_ef99b9ac4dbb_29 (e) :
    evaluate check_ef99b9ac4dbb_29 e = .opposed ↔ Violated check_ef99b9ac4dbb_29 e :=
  conflict_iff _ _
example : tests check_ef99b9ac4dbb_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第十条（节选）　迁入珠江三角洲区域的，应当符合迁入地现行执行的国家机动车大气污染物排放标准中相应阶段排放限值。
分句条件义务
-/
def check_648788fd1c7e_10 : Branch := ⟨.d, "迁入珠江三角洲区域的", "", "符合迁入地现行执行的国家机动车大气污染物排放标准中相应阶段排放限值", ""⟩
theorem rule_648788fd1c7e_10 (e) :
    evaluate check_648788fd1c7e_10 e = .opposed ↔ Violated check_648788fd1c7e_10 e :=
  conflict_iff _ _
example : tests check_648788fd1c7e_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第十五条（节选）　对弄虚作假、欺瞒村民的，应当对有关责任人员批评教育，责令其限期改正；
分句条件义务
-/
def check_1cfec205f617_15 : Branch := ⟨.d, "对弄虚作假、欺瞒村民的", "", "对有关责任人员批评教育，责令其限期改正", ""⟩
theorem rule_1cfec205f617_15 (e) :
    evaluate check_1cfec205f617_15 e = .opposed ↔ Violated check_1cfec205f617_15 e :=
  conflict_iff _ _
example : tests check_1cfec205f617_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第二十三条（节选）　超出职责权限的，应当及时报告县级林长制办事机构。
分句条件义务
-/
def check_bbca3833c592_23 : Branch := ⟨.d, "超出职责权限的", "", "及时报告县级林长制办事机构", ""⟩
theorem rule_bbca3833c592_23 (e) :
    evaluate check_bbca3833c592_23 e = .opposed ↔ Violated check_bbca3833c592_23 e :=
  conflict_iff _ _
example : tests check_bbca3833c592_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第十四条（节选）　从事档案评估、整理、鉴定、寄存等中介服务的，应当依法登记注册设立档案中介服务机构，并报所在地档案行政管理部门备案。
条件下的两项义务
-/
def check_a0809deadbb0_14 : Branch := ⟨.dd, "从事档案评估、整理、鉴定、寄存等中介服务的", "", "依法登记注册设立档案中介服务机构", "报所在地档案行政管理部门备案"⟩
theorem rule_a0809deadbb0_14 (e) :
    evaluate check_a0809deadbb0_14 e = .opposed ↔ Violated check_a0809deadbb0_14 e :=
  conflict_iff _ _
example : tests check_a0809deadbb0_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第四十四条（节选）　开展天然林抚育作业的，应当编制作业设计，并报县级以上人民政府林业主管部门批准。
条件下的两项义务
-/
def check_3dc273cf44ae_44 : Branch := ⟨.dd, "开展天然林抚育作业的", "", "编制作业设计", "报县级以上人民政府林业主管部门批准"⟩
theorem rule_3dc273cf44ae_44 (e) :
    evaluate check_3dc273cf44ae_44 e = .opposed ↔ Violated check_3dc273cf44ae_44 e :=
  conflict_iff _ _
example : tests check_3dc273cf44ae_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第四十八条（节选）　木材经营加工企业应当建立原料和产品出入库台账，并不得伪造、涂改。
义务与禁止
-/
def check_3dc273cf44ae_48 : Branch := ⟨.db, "", "木材经营加工企业", "建立原料和产品出入库台账", "伪造、涂改"⟩
theorem rule_3dc273cf44ae_48 (e) :
    evaluate check_3dc273cf44ae_48 e = .opposed ↔ Violated check_3dc273cf44ae_48 e :=
  conflict_iff _ _
example : tests check_3dc273cf44ae_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第三十条（节选）　任何单位和个人不得破坏、侵占森林防火通道、标志、宣传牌、瞭望台、隔离带、生物防火林带、视频监控、通讯设备等，不得干扰森林防火专用电台频率的正常使用。
两项禁止
-/
def check_c93d9065b1c4_30 : Branch := ⟨.bb, "", "任何单位和个人", "破坏、侵占森林防火通道、标志、宣传牌、瞭望台、隔离带、生物防火林带、视频监控、通讯设备等", "干扰森林防火专用电台频率的正常使用"⟩
theorem rule_c93d9065b1c4_30 (e) :
    evaluate check_c93d9065b1c4_30 e = .opposed ↔ Violated check_c93d9065b1c4_30 e :=
  conflict_iff _ _
example : tests check_c93d9065b1c4_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第二十三条（节选）　自行检测的，应当具备符合检测要求的检测设备、技术人员，并制定规范的管理制度。
条件下的两项义务
-/
def check_60ca16bfb4cf_23 : Branch := ⟨.dd, "自行检测的", "", "具备符合检测要求的检测设备、技术人员", "制定规范的管理制度"⟩
theorem rule_60ca16bfb4cf_23 (e) :
    evaluate check_60ca16bfb4cf_23 e = .opposed ↔ Violated check_60ca16bfb4cf_23 e :=
  conflict_iff _ _
example : tests check_60ca16bfb4cf_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第十八条（节选）　尚未确权发证的，应当按照第十五条规定的标准依法办理征收或划拨土地手续。
分句条件义务
-/
def check_986893156eb5_18 : Branch := ⟨.d, "尚未确权发证的", "", "按照第十五条规定的标准依法办理征收或划拨土地手续", ""⟩
theorem rule_986893156eb5_18 (e) :
    evaluate check_986893156eb5_18 e = .opposed ↔ Violated check_986893156eb5_18 e :=
  conflict_iff _ _
example : tests check_986893156eb5_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第二十四条（节选）　因建设需要迁移水利设施或造成水利设施损坏的，建设单位应当采取补救措施或按重置价赔偿；
分句条件义务
-/
def check_986893156eb5_24 : Branch := ⟨.d, "因建设需要迁移水利设施或造成水利设施损坏的", "建设单位", "采取补救措施或按重置价赔偿", ""⟩
theorem rule_986893156eb5_24 (e) :
    evaluate check_986893156eb5_24 e = .opposed ↔ Violated check_986893156eb5_24 e :=
  conflict_iff _ _
example : tests check_986893156eb5_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第二十六条（节选）　已经围库造地的，应当按照国家规定的防洪标准进行治理，有计划地退地还库。
分句条件义务
-/
def check_986893156eb5_26 : Branch := ⟨.d, "已经围库造地的", "", "按照国家规定的防洪标准进行治理，有计划地退地还库", ""⟩
theorem rule_986893156eb5_26 (e) :
    evaluate check_986893156eb5_26 e = .opposed ↔ Violated check_986893156eb5_26 e :=
  conflict_iff _ _
example : tests check_986893156eb5_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第十七条（节选）　编制水土保持方案的单位或者个人应当对数据的真实性负责，不得伪造数据、资料或者提供虚假报告。
义务与禁止
-/
def check_ffbf3ebc24fb_17 : Branch := ⟨.db, "", "编制水土保持方案的单位或者个人", "对数据的真实性负责", "伪造数据、资料或者提供虚假报告"⟩
theorem rule_ffbf3ebc24fb_17 (e) :
    evaluate check_ffbf3ebc24fb_17 e = .opposed ↔ Violated check_ffbf3ebc24fb_17 e :=
  conflict_iff _ _
example : tests check_ffbf3ebc24fb_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第二十三条（节选）　生产建设项目竣工验收时，应当同时验收水土保持设施；
分句条件义务
-/
def check_ffbf3ebc24fb_23 : Branch := ⟨.d, "生产建设项目竣工验收时", "", "同时验收水土保持设施", ""⟩
theorem rule_ffbf3ebc24fb_23 (e) :
    evaluate check_ffbf3ebc24fb_23 e = .opposed ↔ Violated check_ffbf3ebc24fb_23 e :=
  conflict_iff _ _
example : tests check_ffbf3ebc24fb_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第三十六条（节选）　乡镇人民政府、街道办事处发现违反水土保持法律、法规规定行为的，应当要求当事人停止违法行为，并及时向县级人民政府水行政主管部门报告。
条件下的两项义务
-/
def check_ffbf3ebc24fb_36 : Branch := ⟨.dd, "乡镇人民政府、街道办事处发现违反水土保持法律、法规规定行为的", "", "要求当事人停止违法行为", "及时向县级人民政府水行政主管部门报告"⟩
theorem rule_ffbf3ebc24fb_36 (e) :
    evaluate check_ffbf3ebc24fb_36 e = .opposed ↔ Violated check_ffbf3ebc24fb_36 e :=
  conflict_iff _ _
example : tests check_ffbf3ebc24fb_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第七条（节选）　新建、改建、扩建水利工程需要设立水文测站或者配备水文监测设施的，应当将相关水文测站、水文监测设施的建设或者改造内容纳入工程建设投资计划，与主体工程同时设计、同时施工、同时投入使用。
分句条件义务
-/
def check_a1b48d54ba55_7 : Branch := ⟨.d, "新建、改建、扩建水利工程需要设立水文测站或者配备水文监测设施的", "", "将相关水文测站、水文监测设施的建设或者改造内容纳入工程建设投资计划，与主体工程同时设计、同时施工、同时投入使用", ""⟩
theorem rule_a1b48d54ba55_7 (e) :
    evaluate check_a1b48d54ba55_7 e = .opposed ↔ Violated check_a1b48d54ba55_7 e :=
  conflict_iff _ _
example : tests check_a1b48d54ba55_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第二十三条（节选）　对本省行政区域内的东江、西江、北江、韩江干流及其三角洲主干河道、其他跨地级以上市干流河道的水资源开展调查评价的，应当具有水文水资源调查评价甲级资质；
分句条件义务
-/
def check_a1b48d54ba55_23 : Branch := ⟨.d, "对本省行政区域内的东江、西江、北江、韩江干流及其三角洲主干河道、其他跨地级以上市干流河道的水资源开展调查评价的", "", "具有水文水资源调查评价甲级资质", ""⟩
theorem rule_a1b48d54ba55_23 (e) :
    evaluate check_a1b48d54ba55_23 e = .opposed ↔ Violated check_a1b48d54ba55_23 e :=
  conflict_iff _ _
example : tests check_a1b48d54ba55_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第二十九条（节选）　在通航水域进行水文监测时，应当向海事管理机构提出申请，并在核准的区域内进行。
条件下的两项义务
-/
def check_a1b48d54ba55_29 : Branch := ⟨.dd, "在通航水域进行水文监测时", "", "向海事管理机构提出申请", "在核准的区域内进行"⟩
theorem rule_a1b48d54ba55_29 (e) :
    evaluate check_a1b48d54ba55_29 e = .opposed ↔ Violated check_a1b48d54ba55_29 e :=
  conflict_iff _ _
example : tests check_a1b48d54ba55_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第十六条（节选）　对跨行政区域水体水质可能造成较大影响的，应当征求相关县级以上人民政府或者有关部门意见。
分句条件义务
-/
def check_fa0ffd2b5a0f_16 : Branch := ⟨.d, "对跨行政区域水体水质可能造成较大影响的", "", "征求相关县级以上人民政府或者有关部门意见", ""⟩
theorem rule_fa0ffd2b5a0f_16 (e) :
    evaluate check_fa0ffd2b5a0f_16 e = .opposed ↔ Violated check_fa0ffd2b5a0f_16 e :=
  conflict_iff _ _
example : tests check_fa0ffd2b5a0f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第二十二条（节选）　不具备监测能力的，应当委托有资质的生态环境监测机构进行监测。
分句条件义务
-/
def check_fa0ffd2b5a0f_22 : Branch := ⟨.d, "不具备监测能力的", "", "委托有资质的生态环境监测机构进行监测", ""⟩
theorem rule_fa0ffd2b5a0f_22 (e) :
    evaluate check_fa0ffd2b5a0f_22 e = .opposed ↔ Violated check_fa0ffd2b5a0f_22 e :=
  conflict_iff _ _
example : tests check_fa0ffd2b5a0f_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第三十七条（节选）　尚未建成接收设施的，应当委托经备案符合船舶污染物、废弃物接收资质的专业单位负责接收。
分句条件义务
-/
def check_fa0ffd2b5a0f_37 : Branch := ⟨.d, "尚未建成接收设施的", "", "委托经备案符合船舶污染物、废弃物接收资质的专业单位负责接收", ""⟩
theorem rule_fa0ffd2b5a0f_37 (e) :
    evaluate check_fa0ffd2b5a0f_37 e = .opposed ↔ Violated check_fa0ffd2b5a0f_37 e :=
  conflict_iff _ _
example : tests check_fa0ffd2b5a0f_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第二十五条（节选）　未经水行政主管部门批准，建设单位不得开工建设。
分句条件禁止
-/
def check_0a4d2fb00dff_25 : Branch := ⟨.b, "未经水行政主管部门批准", "建设单位", "开工建设", ""⟩
theorem rule_0a4d2fb00dff_25 (e) :
    evaluate check_0a4d2fb00dff_25 e = .opposed ↔ Violated check_0a4d2fb00dff_25 e :=
  conflict_iff _ _
example : tests check_0a4d2fb00dff_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第三十六条（节选）　逾期未开工建设且需要延续批准文件有效期限的，应当在有效期届满三十日前向原批准机关提出申请。
分句条件义务
-/
def check_0a4d2fb00dff_36 : Branch := ⟨.d, "逾期未开工建设且需要延续批准文件有效期限的", "", "在有效期届满三十日前向原批准机关提出申请", ""⟩
theorem rule_0a4d2fb00dff_36 (e) :
    evaluate check_0a4d2fb00dff_36 e = .opposed ↔ Violated check_0a4d2fb00dff_36 e :=
  conflict_iff _ _
example : tests check_0a4d2fb00dff_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第三十八条（节选）　有关单位和个人应当配合水行政主管部门及其监督检查人员的监督检查工作，不得拒绝或者阻碍监督检查人员依法执行公务。
义务与禁止
-/
def check_0a4d2fb00dff_38 : Branch := ⟨.db, "", "有关单位和个人", "配合水行政主管部门及其监督检查人员的监督检查工作", "拒绝或者阻碍监督检查人员依法执行公务"⟩
theorem rule_0a4d2fb00dff_38 (e) :
    evaluate check_0a4d2fb00dff_38 e = .opposed ↔ Violated check_0a4d2fb00dff_38 e :=
  conflict_iff _ _
example : tests check_0a4d2fb00dff_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第七条（节选）　国家工作人员不得参与河道采砂经营活动，不得纵容、包庇河道采砂、运砂违法行为。
两项禁止
-/
def check_bdb86caab565_7 : Branch := ⟨.bb, "", "国家工作人员", "参与河道采砂经营活动", "纵容、包庇河道采砂、运砂违法行为"⟩
theorem rule_bdb86caab565_7 (e) :
    evaluate check_bdb86caab565_7 e = .opposed ↔ Violated check_bdb86caab565_7 e :=
  conflict_iff _ _
example : tests check_bdb86caab565_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第二十六条（节选）　监理费用达到招标数额标准的，水行政主管部门应当通过招标等公平竞争方式确定监理单位，并与监理单位订立监理合同。
条件下的两项义务
-/
def check_bdb86caab565_26 : Branch := ⟨.dd, "监理费用达到招标数额标准的", "水行政主管部门", "通过招标等公平竞争方式确定监理单位", "与监理单位订立监理合同"⟩
theorem rule_bdb86caab565_26 (e) :
    evaluate check_bdb86caab565_26 e = .opposed ↔ Violated check_bdb86caab565_26 e :=
  conflict_iff _ _
example : tests check_bdb86caab565_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第二十七条（节选）　在河道管理范围内运输依法开采的河砂的，水行政主管部门应当在采砂现场及时核发河砂合法来源证明，并不得收取费用。
条件下的义务与禁止
-/
def check_bdb86caab565_27 : Branch := ⟨.db, "在河道管理范围内运输依法开采的河砂的", "水行政主管部门", "在采砂现场及时核发河砂合法来源证明", "收取费用"⟩
theorem rule_bdb86caab565_27 (e) :
    evaluate check_bdb86caab565_27 e = .opposed ↔ Violated check_bdb86caab565_27 e :=
  conflict_iff _ _
example : tests check_bdb86caab565_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第三十八条（节选）　有关单位或者个人应当配合监督检查工作，不得拒绝或者阻碍监督检查人员依法执行职务。
义务与禁止
-/
def check_bdb86caab565_38 : Branch := ⟨.db, "", "有关单位或者个人", "配合监督检查工作", "拒绝或者阻碍监督检查人员依法执行职务"⟩
theorem rule_bdb86caab565_38 (e) :
    evaluate check_bdb86caab565_38 e = .opposed ↔ Violated check_bdb86caab565_38 e :=
  conflict_iff _ _
example : tests check_bdb86caab565_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第十五条（节选）　对申请材料不齐全的，应当一次性告知申领人需要补充的材料。
分句条件义务
-/
def check_a6d1dc385501_15 : Branch := ⟨.d, "对申请材料不齐全的", "", "一次性告知申领人需要补充的材料", ""⟩
theorem rule_a6d1dc385501_15 (e) :
    evaluate check_a6d1dc385501_15 e = .opposed ↔ Violated check_a6d1dc385501_15 e :=
  conflict_iff _ _
example : tests check_a6d1dc385501_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第三十二条（节选）　所使用海域的自然资源和自然环境发生重大变化时，应当及时报告海洋行政主管部门。
分句条件义务
-/
def check_fc170a2f30e4_32 : Branch := ⟨.d, "所使用海域的自然资源和自然环境发生重大变化时", "", "及时报告海洋行政主管部门", ""⟩
theorem rule_fc170a2f30e4_32 (e) :
    evaluate check_fc170a2f30e4_32 e = .opposed ↔ Violated check_fc170a2f30e4_32 e :=
  conflict_iff _ _
example : tests check_fc170a2f30e4_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第十条（节选）　确需改变的，应当征求专家和渔民等公众的意见，并报渔港建设规划原批准机关批准。
条件下的两项义务
-/
def check_1f04223f90c3_10 : Branch := ⟨.dd, "确需改变的", "", "征求专家和渔民等公众的意见", "报渔港建设规划原批准机关批准"⟩
theorem rule_1f04223f90c3_10 (e) :
    evaluate check_1f04223f90c3_10 e = .opposed ↔ Violated check_1f04223f90c3_10 e :=
  conflict_iff _ _
example : tests check_1f04223f90c3_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第二十条（节选）　造成渔港设施损坏的，应当及时向渔政监督管理机构报告，并依法承担赔偿责任。
条件下的两项义务
-/
def check_1f04223f90c3_20 : Branch := ⟨.dd, "造成渔港设施损坏的", "", "及时向渔政监督管理机构报告", "依法承担赔偿责任"⟩
theorem rule_1f04223f90c3_20 (e) :
    evaluate check_1f04223f90c3_20 e = .opposed ↔ Violated check_1f04223f90c3_20 e :=
  conflict_iff _ _
example : tests check_1f04223f90c3_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第二十二条（节选）　从事渔业船舶设计、制造、更新改造、维修的，应当符合国家规定的条件，并遵守国家渔业船舶技术规则。
条件下的两项义务
-/
def check_1f04223f90c3_22 : Branch := ⟨.dd, "从事渔业船舶设计、制造、更新改造、维修的", "", "符合国家规定的条件", "遵守国家渔业船舶技术规则"⟩
theorem rule_1f04223f90c3_22 (e) :
    evaluate check_1f04223f90c3_22 e = .opposed ↔ Violated check_1f04223f90c3_22 e :=
  conflict_iff _ _
example : tests check_1f04223f90c3_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第三十六条（节选）　渔业船舶发生事故或者遇险的，应当立即向海上搜救机构、渔业主管部门或者渔政监督管理机构报告；
分句条件义务
-/
def check_1f04223f90c3_36 : Branch := ⟨.d, "渔业船舶发生事故或者遇险的", "", "立即向海上搜救机构、渔业主管部门或者渔政监督管理机构报告", ""⟩
theorem rule_1f04223f90c3_36 (e) :
    evaluate check_1f04223f90c3_36 e = .opposed ↔ Violated check_1f04223f90c3_36 e :=
  conflict_iff _ _
example : tests check_1f04223f90c3_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第十一条（节选）　有碍港口建设、生产和安全的，建设单位应当采取防护措施，并在工程建设完毕后拆除防护设施。
条件下的两项义务
-/
def check_5cb5fa1f73a2_11 : Branch := ⟨.dd, "有碍港口建设、生产和安全的", "建设单位", "采取防护措施", "在工程建设完毕后拆除防护设施"⟩
theorem rule_5cb5fa1f73a2_11 (e) :
    evaluate check_5cb5fa1f73a2_11 e = .opposed ↔ Violated check_5cb5fa1f73a2_11 e :=
  conflict_iff _ _
example : tests check_5cb5fa1f73a2_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第十八条（节选）　港口经营人不得实施垄断行为和不正当竞争行为，不得以任何手段强迫他人接受其提供的港口服务。
两项禁止
-/
def check_5cb5fa1f73a2_18 : Branch := ⟨.bb, "", "港口经营人", "实施垄断行为和不正当竞争行为", "以任何手段强迫他人接受其提供的港口服务"⟩
theorem rule_5cb5fa1f73a2_18 (e) :
    evaluate check_5cb5fa1f73a2_18 e = .opposed ↔ Violated check_5cb5fa1f73a2_18 e :=
  conflict_iff _ _
example : tests check_5cb5fa1f73a2_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第二十二条（节选）　未公布经营服务收费项目和收费标准的，不得实施。
分句条件禁止
-/
def check_5cb5fa1f73a2_22 : Branch := ⟨.b, "未公布经营服务收费项目和收费标准的", "", "实施", ""⟩
theorem rule_5cb5fa1f73a2_22 (e) :
    evaluate check_5cb5fa1f73a2_22 e = .opposed ↔ Violated check_5cb5fa1f73a2_22 e :=
  conflict_iff _ _
example : tests check_5cb5fa1f73a2_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第二十六条（节选）　任何单位和个人不得向港口经营人摊派或者违法收取费用，不得违法干预港口经营人的经营自主权。
两项禁止
-/
def check_5cb5fa1f73a2_26 : Branch := ⟨.bb, "", "任何单位和个人", "向港口经营人摊派或者违法收取费用", "违法干预港口经营人的经营自主权"⟩
theorem rule_5cb5fa1f73a2_26 (e) :
    evaluate check_5cb5fa1f73a2_26 e = .opposed ↔ Violated check_5cb5fa1f73a2_26 e :=
  conflict_iff _ _
example : tests check_5cb5fa1f73a2_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第三十四条（节选）　货物或者其他物体落入港口水域可能影响港口安全或者有碍航行的，相关责任人应当立即向海事管理机构报告，并负责清除。
条件下的两项义务
-/
def check_5cb5fa1f73a2_34 : Branch := ⟨.dd, "货物或者其他物体落入港口水域可能影响港口安全或者有碍航行的", "相关责任人", "立即向海事管理机构报告", "负责清除"⟩
theorem rule_5cb5fa1f73a2_34 (e) :
    evaluate check_5cb5fa1f73a2_34 e = .opposed ↔ Violated check_5cb5fa1f73a2_34 e :=
  conflict_iff _ _
example : tests check_5cb5fa1f73a2_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第三十六条（节选）　引航机构接到引航申请后，应当提供及时、安全的引航服务，不得无故拒绝或者拖延。
条件下的义务与禁止
-/
def check_5cb5fa1f73a2_36 : Branch := ⟨.db, "引航机构接到引航申请后", "", "提供及时、安全的引航服务", "无故拒绝或者拖延"⟩
theorem rule_5cb5fa1f73a2_36 (e) :
    evaluate check_5cb5fa1f73a2_36 e = .opposed ↔ Violated check_5cb5fa1f73a2_36 e :=
  conflict_iff _ _
example : tests check_5cb5fa1f73a2_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第二十条（节选）　符合设立国家公园条件的，应当申请设立国家公园；
分句条件义务
-/
def check_282842e0aa2d_20 : Branch := ⟨.d, "符合设立国家公园条件的", "", "申请设立国家公园", ""⟩
theorem rule_282842e0aa2d_20 (e) :
    evaluate check_282842e0aa2d_20 e = .opposed ↔ Violated check_282842e0aa2d_20 e :=
  conflict_iff _ _
example : tests check_282842e0aa2d_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第二十五条（节选）　管道燃气用户因生产、生活等需要安装、改装、拆除固定的燃气设施的，应当提前告知管道燃气经营者，并委托具有相应资质的企业负责实施。
条件下的两项义务
-/
def check_73217265eb57_25 : Branch := ⟨.dd, "管道燃气用户因生产、生活等需要安装、改装、拆除固定的燃气设施的", "", "提前告知管道燃气经营者", "委托具有相应资质的企业负责实施"⟩
theorem rule_73217265eb57_25 (e) :
    evaluate check_73217265eb57_25 e = .opposed ↔ Violated check_73217265eb57_25 e :=
  conflict_iff _ _
example : tests check_73217265eb57_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第三十二条（节选）　发现燃气安全隐患的，应当及时采取措施消除隐患。
分句条件义务
-/
def check_73217265eb57_32 : Branch := ⟨.d, "发现燃气安全隐患的", "", "及时采取措施消除隐患", ""⟩
theorem rule_73217265eb57_32 (e) :
    evaluate check_73217265eb57_32 e = .opposed ↔ Violated check_73217265eb57_32 e :=
  conflict_iff _ _
example : tests check_73217265eb57_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第三十三条（节选）　有关单位和个人应当予以配合，不得以任何理由阻挠或者干扰抢险、抢修。
义务与禁止
-/
def check_73217265eb57_33 : Branch := ⟨.db, "", "有关单位和个人", "予以配合", "以任何理由阻挠或者干扰抢险、抢修"⟩
theorem rule_73217265eb57_33 (e) :
    evaluate check_73217265eb57_33 e = .opposed ↔ Violated check_73217265eb57_33 e :=
  conflict_iff _ _
example : tests check_73217265eb57_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第八条（节选）　新建物业出售前，建设单位应当将划定的物业管理区域向物业所在地的区、县人民政府住房城乡建设主管部门备案，并将经备案的物业管理区域在商品房买卖合同中明示。
条件下的两项义务
-/
def check_ed8512bba398_8 : Branch := ⟨.dd, "新建物业出售前", "建设单位", "将划定的物业管理区域向物业所在地的区、县人民政府住房城乡建设主管部门备案", "将经备案的物业管理区域在商品房买卖合同中明示"⟩
theorem rule_ed8512bba398_8 (e) :
    evaluate check_ed8512bba398_8 e = .opposed ↔ Violated check_ed8512bba398_8 e :=
  conflict_iff _ _
example : tests check_ed8512bba398_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第十二条（节选）　已交付使用的物业建筑面积达到物业管理区域建筑面积百分之五十的，建设单位应当书面报告物业所在地街道办事处、乡镇人民政府，并在物业管理区域的显著位置公告。
条件下的两项义务
-/
def check_ed8512bba398_12 : Branch := ⟨.dd, "已交付使用的物业建筑面积达到物业管理区域建筑面积百分之五十的", "建设单位", "书面报告物业所在地街道办事处、乡镇人民政府", "在物业管理区域的显著位置公告"⟩
theorem rule_ed8512bba398_12 (e) :
    evaluate check_ed8512bba398_12 e = .opposed ↔ Violated check_ed8512bba398_12 e :=
  conflict_iff _ _
example : tests check_ed8512bba398_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第二十条（节选）　推选业主代表参加业主大会会议的，业主代表应当在参加业主大会会议三日前，就业主大会会议拟讨论的事项书面征求其所代表的业主意见；
分句条件义务
-/
def check_ed8512bba398_20 : Branch := ⟨.d, "推选业主代表参加业主大会会议的", "业主代表", "在参加业主大会会议三日前，就业主大会会议拟讨论的事项书面征求其所代表的业主意见", ""⟩
theorem rule_ed8512bba398_20 (e) :
    evaluate check_ed8512bba398_20 e = .opposed ↔ Violated check_ed8512bba398_20 e :=
  conflict_iff _ _
example : tests check_ed8512bba398_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第四十七条（节选）　物业产权转移时，业主应当与物业服务企业结清物业服务费用。
分句条件义务
-/
def check_ed8512bba398_47 : Branch := ⟨.d, "物业产权转移时", "业主", "与物业服务企业结清物业服务费用", ""⟩
theorem rule_ed8512bba398_47 (e) :
    evaluate check_ed8512bba398_47 e = .opposed ↔ Violated check_ed8512bba398_47 e :=
  conflict_iff _ _
example : tests check_ed8512bba398_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第五十三条（节选）　利用物业管理区域属于业主共有的道路、绿地或者其他场地作为停放车辆的车位或者利用物业共用部位、共用设施设备进行经营的，应当征得相关业主和业主大会的同意，并依法办理相关手续。
条件下的两项义务
-/
def check_ed8512bba398_53 : Branch := ⟨.dd, "利用物业管理区域属于业主共有的道路、绿地或者其他场地作为停放车辆的车位或者利用物业共用部位、共用设施设备进行经营的", "", "征得相关业主和业主大会的同意", "依法办理相关手续"⟩
theorem rule_ed8512bba398_53 (e) :
    evaluate check_ed8512bba398_53 e = .opposed ↔ Violated check_ed8512bba398_53 e :=
  conflict_iff _ _
example : tests check_ed8512bba398_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第四十四条（节选）　特种设备安全监督管理部门发现已经依法取得许可的单位不再符合许可条件的，应当责令其限期改正；
分句条件义务
-/
def check_ecbb29321be5_44 : Branch := ⟨.d, "特种设备安全监督管理部门发现已经依法取得许可的单位不再符合许可条件的", "", "责令其限期改正", ""⟩
theorem rule_ecbb29321be5_44 (e) :
    evaluate check_ecbb29321be5_44 e = .opposed ↔ Violated check_ecbb29321be5_44 e :=
  conflict_iff _ _
example : tests check_ecbb29321be5_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第四十九条（节选）　超出自身救援能力的，应当及时联系特种设备事故应急抢险专业队伍实施应急救援。
分句条件义务
-/
def check_ecbb29321be5_49 : Branch := ⟨.d, "超出自身救援能力的", "", "及时联系特种设备事故应急抢险专业队伍实施应急救援", ""⟩
theorem rule_ecbb29321be5_49 (e) :
    evaluate check_ecbb29321be5_49 e = .opposed ↔ Violated check_ecbb29321be5_49 e :=
  conflict_iff _ _
example : tests check_ecbb29321be5_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第四条（节选）　未完成的，应当向本级或者上一级人民政府作出说明，提出整改措施并负责落实。
分句条件义务
-/
def check_64dad8361302_4 : Branch := ⟨.d, "未完成的", "", "向本级或者上一级人民政府作出说明，提出整改措施并负责落实", ""⟩
theorem rule_64dad8361302_4 (e) :
    evaluate check_64dad8361302_4 e = .opposed ↔ Violated check_64dad8361302_4 e :=
  conflict_iff _ _
example : tests check_64dad8361302_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第十九条（节选）　已经建成的，应当按照规定逐步迁出。
分句条件义务
-/
def check_64dad8361302_19 : Branch := ⟨.d, "已经建成的", "", "按照规定逐步迁出", ""⟩
theorem rule_64dad8361302_19 (e) :
    evaluate check_64dad8361302_19 e = .opposed ↔ Violated check_64dad8361302_19 e :=
  conflict_iff _ _
example : tests check_64dad8361302_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第三十七条（节选）　造成盐业生产损失的，应当赔偿实际损失。
分句条件义务
-/
def check_c7a0b5ac66f3_37 : Branch := ⟨.d, "造成盐业生产损失的", "", "赔偿实际损失", ""⟩
theorem rule_c7a0b5ac66f3_37 (e) :
    evaluate check_c7a0b5ac66f3_37 e = .opposed ↔ Violated check_c7a0b5ac66f3_37 e :=
  conflict_iff _ _
example : tests check_c7a0b5ac66f3_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第八条（节选）　社会保障卡银行账号发生变更的，应当直接发放至变更后的银行账号，并告知持卡人。
条件下的两项义务
-/
def check_c0f52610da60_8 : Branch := ⟨.dd, "社会保障卡银行账号发生变更的", "", "直接发放至变更后的银行账号", "告知持卡人"⟩
theorem rule_c0f52610da60_8 (e) :
    evaluate check_c0f52610da60_8 e = .opposed ↔ Violated check_c0f52610da60_8 e :=
  conflict_iff _ _
example : tests check_c0f52610da60_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第十四条（节选）　制定、更新公共信用信息补充目录时，应当明确是否可公开、可共享等事项；
分句条件义务
-/
def check_f33edbcd2fa9_14 : Branch := ⟨.d, "制定、更新公共信用信息补充目录时", "", "明确是否可公开、可共享等事项", ""⟩
theorem rule_f33edbcd2fa9_14 (e) :
    evaluate check_f33edbcd2fa9_14 e = .opposed ↔ Violated check_f33edbcd2fa9_14 e :=
  conflict_iff _ _
example : tests check_f33edbcd2fa9_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三十五条（节选）　国家机关以及法律、法规授权具有管理公共事务职能的组织作出认定严重失信主体名单决定前，应当告知信用主体决定的事由、依据和依法享有的权利；
分句条件义务
-/
def check_f33edbcd2fa9_35 : Branch := ⟨.d, "国家机关以及法律、法规授权具有管理公共事务职能的组织作出认定严重失信主体名单决定前", "", "告知信用主体决定的事由、依据和依法享有的权利", ""⟩
theorem rule_f33edbcd2fa9_35 (e) :
    evaluate check_f33edbcd2fa9_35 e = .opposed ↔ Violated check_f33edbcd2fa9_35 e :=
  conflict_iff _ _
example : tests check_f33edbcd2fa9_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三十七条（节选）　法人和非法人组织被列入严重失信主体名单的，应当依法对其法定代表人、实际控制人、主要负责人和其他负有直接责任人员采取惩戒措施，并将相关失信行为记入个人公共信用信息。
条件下的两项义务
-/
def check_f33edbcd2fa9_37 : Branch := ⟨.dd, "法人和非法人组织被列入严重失信主体名单的", "", "依法对其法定代表人、实际控制人、主要负责人和其他负有直接责任人员采取惩戒措施", "将相关失信行为记入个人公共信用信息"⟩
theorem rule_f33edbcd2fa9_37 (e) :
    evaluate check_f33edbcd2fa9_37 e = .opposed ↔ Violated check_f33edbcd2fa9_37 e :=
  conflict_iff _ _
example : tests check_f33edbcd2fa9_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第二十五条（节选）　政府购买服务的，应当优先选择信誉良好的社会组织、企业事业单位，并将购买服务的项目目录、服务标准、资金预算等信息依法向社会公布。
条件下的两项义务
-/
def check_2602c837660d_25 : Branch := ⟨.dd, "政府购买服务的", "", "优先选择信誉良好的社会组织、企业事业单位", "将购买服务的项目目录、服务标准、资金预算等信息依法向社会公布"⟩
theorem rule_2602c837660d_25 (e) :
    evaluate check_2602c837660d_25 e = .opposed ↔ Violated check_2602c837660d_25 e :=
  conflict_iff _ _
example : tests check_2602c837660d_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第二十四条（节选）　完全或者部分丧失生活自理能力的特困供养人员选择在供养服务机构集中供养的，供养服务机构不得拒绝。
分句条件禁止
-/
def check_8df9b92c80c1_24 : Branch := ⟨.b, "完全或者部分丧失生活自理能力的特困供养人员选择在供养服务机构集中供养的", "供养服务机构", "拒绝", ""⟩
theorem rule_8df9b92c80c1_24 (e) :
    evaluate check_8df9b92c80c1_24 e = .opposed ↔ Violated check_8df9b92c80c1_24 e :=
  conflict_iff _ _
example : tests check_8df9b92c80c1_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第四十二条（节选）　申请教育救助的学生（监护人）有异议的，就读学校或者户籍所在地学生资助管理机构应当在十个工作日内重新组织调查核实，并将调查核实结果予以书面答复。
条件下的两项义务
-/
def check_8df9b92c80c1_42 : Branch := ⟨.dd, "申请教育救助的学生（监护人）有异议的", "就读学校或者户籍所在地学生资助管理机构", "在十个工作日内重新组织调查核实", "将调查核实结果予以书面答复"⟩
theorem rule_8df9b92c80c1_42 (e) :
    evaluate check_8df9b92c80c1_42 e = .opposed ↔ Violated check_8df9b92c80c1_42 e :=
  conflict_iff _ _
example : tests check_8df9b92c80c1_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第五十五条（节选）　批准给予临时救助的，应当同时确定救助方式和金额；
分句条件义务
-/
def check_8df9b92c80c1_55 : Branch := ⟨.d, "批准给予临时救助的", "", "同时确定救助方式和金额", ""⟩
theorem rule_8df9b92c80c1_55 (e) :
    evaluate check_8df9b92c80c1_55 e = .opposed ↔ Violated check_8df9b92c80c1_55 e :=
  conflict_iff _ _
example : tests check_8df9b92c80c1_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第十三条（节选）　出租人通过电子商务平台发布租赁房屋信息、接受租赁预定的，电子商务平台经营者应当核验租赁房屋信息，并提醒出租人依法报送租赁房屋治安信息。
条件下的两项义务
-/
def check_d6857baa7519_13 : Branch := ⟨.dd, "出租人通过电子商务平台发布租赁房屋信息、接受租赁预定的", "电子商务平台经营者", "核验租赁房屋信息", "提醒出租人依法报送租赁房屋治安信息"⟩
theorem rule_d6857baa7519_13 (e) :
    evaluate check_d6857baa7519_13 e = .opposed ↔ Violated check_d6857baa7519_13 e :=
  conflict_iff _ _
example : tests check_d6857baa7519_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第四十三条（节选）　发现影响或者可能影响社会稳定、扰乱社会和经济管理秩序的虚假或者不完整信息的，应当第一时间发布准确的信息予以澄清。
分句条件义务
-/
def check_200647ffa78f_43 : Branch := ⟨.d, "发现影响或者可能影响社会稳定、扰乱社会和经济管理秩序的虚假或者不完整信息的", "", "第一时间发布准确的信息予以澄清", ""⟩
theorem rule_200647ffa78f_43 (e) :
    evaluate check_200647ffa78f_43 e = .opposed ↔ Violated check_200647ffa78f_43 e :=
  conflict_iff _ _
example : tests check_200647ffa78f_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第四十五条（节选）　企业事业单位、社会组织、公民接到预警信息后，应当及时采取防范避险措施，并配合政府及其有关部门做好突发事件应对工作。
条件下的两项义务
-/
def check_200647ffa78f_45 : Branch := ⟨.dd, "企业事业单位、社会组织、公民接到预警信息后", "", "及时采取防范避险措施", "配合政府及其有关部门做好突发事件应对工作"⟩
theorem rule_200647ffa78f_45 (e) :
    evaluate check_200647ffa78f_45 e = .opposed ↔ Violated check_200647ffa78f_45 e :=
  conflict_iff _ _
example : tests check_200647ffa78f_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第四十七条（节选）　情况紧急的，应当立即组织群众开展自救、互救等先期处置工作。
分句条件义务
-/
def check_200647ffa78f_47 : Branch := ⟨.d, "情况紧急的", "", "立即组织群众开展自救、互救等先期处置工作", ""⟩
theorem rule_200647ffa78f_47 (e) :
    evaluate check_200647ffa78f_47 e = .opposed ↔ Violated check_200647ffa78f_47 e :=
  conflict_iff _ _
example : tests check_200647ffa78f_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第五十六条（节选）　突发事件应急处置工作结束后，履行统一领导职责的人民政府应当制定恢复重建规划、计划，并向上一级人民政府报告。
条件下的两项义务
-/
def check_200647ffa78f_56 : Branch := ⟨.dd, "突发事件应急处置工作结束后", "履行统一领导职责的人民政府", "制定恢复重建规划、计划", "向上一级人民政府报告"⟩
theorem rule_200647ffa78f_56 (e) :
    evaluate check_200647ffa78f_56 e = .opposed ↔ Violated check_200647ffa78f_56 e :=
  conflict_iff _ _
example : tests check_200647ffa78f_56 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第二十八条（节选）　对因参加突发事件应急处理工作而导致其本人和亲属的正常工作、学习、生活受到影响的，各级人民政府和有关部门应当给予必要的帮助。
分句条件义务
-/
def check_e2a7e3873933_28 : Branch := ⟨.d, "对因参加突发事件应急处理工作而导致其本人和亲属的正常工作、学习、生活受到影响的", "各级人民政府和有关部门", "给予必要的帮助", ""⟩
theorem rule_e2a7e3873933_28 (e) :
    evaluate check_e2a7e3873933_28 e = .opposed ↔ Violated check_e2a7e3873933_28 e :=
  conflict_iff _ _
example : tests check_e2a7e3873933_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第五条（节选）　各级人民政府应当保障统计机构、统计人员依法独立行使统计调查、统计报告、统计监督职权，不得将政府统计机构作为完成地方经济社会发展目标的责任单位。
义务与禁止
-/
def check_61ad0282761c_5 : Branch := ⟨.db, "", "各级人民政府", "保障统计机构、统计人员依法独立行使统计调查、统计报告、统计监督职权", "将政府统计机构作为完成地方经济社会发展目标的责任单位"⟩
theorem rule_61ad0282761c_5 (e) :
    evaluate check_61ad0282761c_5 e = .opposed ↔ Violated check_61ad0282761c_5 e :=
  conflict_iff _ _
example : tests check_61ad0282761c_5 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第二十五条（节选）　检查对象收到统计检查查询书后，应当按照期限如实作出书面答复，并提供相关证明和资料。
条件下的两项义务
-/
def check_61ad0282761c_25 : Branch := ⟨.dd, "检查对象收到统计检查查询书后", "", "按照期限如实作出书面答复", "提供相关证明和资料"⟩
theorem rule_61ad0282761c_25 (e) :
    evaluate check_61ad0282761c_25 e = .opposed ↔ Violated check_61ad0282761c_25 e :=
  conflict_iff _ _
example : tests check_61ad0282761c_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第十五条（节选）　国有、集体企业改组为股份合作企业的，应当向企业登记机关提交有关主管部门审查批准文件，依法进行登记。
分句条件义务
-/
def check_6cddcc966663_15 : Branch := ⟨.d, "国有、集体企业改组为股份合作企业的", "", "向企业登记机关提交有关主管部门审查批准文件，依法进行登记", ""⟩
theorem rule_6cddcc966663_15 (e) :
    evaluate check_6cddcc966663_15 e = .opposed ↔ Violated check_6cddcc966663_15 e :=
  conflict_iff _ _
example : tests check_6cddcc966663_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第十一条（节选）　公民、法人和其他组织应当配合节能行政主管部门或者节能监察机构依法开展节能监督检查，不得阻碍或者拒绝接受节能监督检查。
义务与禁止
-/
def check_50409fafc431_11 : Branch := ⟨.db, "", "公民、法人和其他组织", "配合节能行政主管部门或者节能监察机构依法开展节能监督检查", "阻碍或者拒绝接受节能监督检查"⟩
theorem rule_50409fafc431_11 (e) :
    evaluate check_50409fafc431_11 e = .opposed ↔ Violated check_50409fafc431_11 e :=
  conflict_iff _ _
example : tests check_50409fafc431_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第十二条（节选）　节能行政主管部门、节能监察机构实施检查时，监督检查人员应当如实记录监督检查的日期、人员、内容、结果等情况；
分句条件义务
-/
def check_50409fafc431_12 : Branch := ⟨.d, "节能行政主管部门、节能监察机构实施检查时", "监督检查人员", "如实记录监督检查的日期、人员、内容、结果等情况", ""⟩
theorem rule_50409fafc431_12 (e) :
    evaluate check_50409fafc431_12 e = .opposed ↔ Violated check_50409fafc431_12 e :=
  conflict_iff _ _
example : tests check_50409fafc431_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第十七条（节选）　已经建成的，不得投入生产、使用。
分句条件禁止
-/
def check_50409fafc431_17 : Branch := ⟨.b, "已经建成的", "", "投入生产、使用", ""⟩
theorem rule_50409fafc431_17 (e) :
    evaluate check_50409fafc431_17 e = .opposed ↔ Violated check_50409fafc431_17 e :=
  conflict_iff _ _
example : tests check_50409fafc431_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第三十一条（节选）　政府及其有关部门应当依法保护行业协会的自主权，不得干预行业协会的机构、人事、资产、财务等事项。
义务与禁止
-/
def check_1ed78d4841c5_31 : Branch := ⟨.db, "", "政府及其有关部门", "依法保护行业协会的自主权", "干预行业协会的机构、人事、资产、财务等事项"⟩
theorem rule_1ed78d4841c5_31 (e) :
    evaluate check_1ed78d4841c5_31 e = .opposed ↔ Violated check_1ed78d4841c5_31 e :=
  conflict_iff _ _
example : tests check_1ed78d4841c5_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第九条（节选）　行政执法主体及其职权、执法依据发生变化时，应当及时予以公告。
分句条件义务
-/
def check_42a641fe546f_9 : Branch := ⟨.d, "行政执法主体及其职权、执法依据发生变化时", "", "及时予以公告", ""⟩
theorem rule_42a641fe546f_9 (e) :
    evaluate check_42a641fe546f_9 e = .opposed ↔ Violated check_42a641fe546f_9 e :=
  conflict_iff _ _
example : tests check_42a641fe546f_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第十五条（节选）　行政执法主体作出影响行政管理相对人、利害关系人权益或者增加其义务的行政执法决定前，应当告知行政执法决定的事实、理由和依据，并且给予其陈述申辩的机会；
条件下的两项义务
-/
def check_42a641fe546f_15 : Branch := ⟨.dd, "行政执法主体作出影响行政管理相对人、利害关系人权益或者增加其义务的行政执法决定前", "", "告知行政执法决定的事实、理由和依据", "给予其陈述申辩的机会"⟩
theorem rule_42a641fe546f_15 (e) :
    evaluate check_42a641fe546f_15 e = .opposed ↔ Violated check_42a641fe546f_15 e :=
  conflict_iff _ _
example : tests check_42a641fe546f_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第三十四条（节选）　县级以上人民政府机构编制管理机关应当如实向上级人民政府机构编制管理机关提交机构编制年度统计资料，不得虚报、瞒报、伪造。
义务与禁止
-/
def check_1606ed57b61b_34 : Branch := ⟨.db, "", "县级以上人民政府机构编制管理机关", "如实向上级人民政府机构编制管理机关提交机构编制年度统计资料", "虚报、瞒报、伪造"⟩
theorem rule_1606ed57b61b_34 (e) :
    evaluate check_1606ed57b61b_34 e = .opposed ↔ Violated check_1606ed57b61b_34 e :=
  conflict_iff _ _
example : tests check_1606ed57b61b_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第十六条（节选）　经协商无法确定的，应当由共同的上级行政机关确定。
分句条件义务
-/
def check_dcb392ab084b_16 : Branch := ⟨.d, "经协商无法确定的", "", "由共同的上级行政机关确定", ""⟩
theorem rule_dcb392ab084b_16 (e) :
    evaluate check_dcb392ab084b_16 e = .opposed ↔ Violated check_dcb392ab084b_16 e :=
  conflict_iff _ _
example : tests check_dcb392ab084b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第十七条（节选）　行政机关应当免费向申请人提供行政许可办事指南、申请书格式文本及填写说明，不得要求申请人提交办事指南规定以外的资料。
义务与禁止
-/
def check_dcb392ab084b_17 : Branch := ⟨.db, "", "行政机关", "免费向申请人提供行政许可办事指南、申请书格式文本及填写说明", "要求申请人提交办事指南规定以外的资料"⟩
theorem rule_dcb392ab084b_17 (e) :
    evaluate check_dcb392ab084b_17 e = .opposed ↔ Violated check_dcb392ab084b_17 e :=
  conflict_iff _ _
example : tests check_dcb392ab084b_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第十八条（节选）　依法需要对申请材料的实质内容进行核实的，行政机关应当指派两名以上工作人员进行核查，并将核查结果书面告知申请人。
条件下的两项义务
-/
def check_dcb392ab084b_18 : Branch := ⟨.dd, "依法需要对申请材料的实质内容进行核实的", "行政机关", "指派两名以上工作人员进行核查", "将核查结果书面告知申请人"⟩
theorem rule_dcb392ab084b_18 (e) :
    evaluate check_dcb392ab084b_18 e = .opposed ↔ Violated check_dcb392ab084b_18 e :=
  conflict_iff _ _
example : tests check_dcb392ab084b_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第二十条（节选）　不能当场作出行政许可决定的，应当在法定期限内按照规定程序作出书面决定，并将书面决定送达申请人。
条件下的两项义务
-/
def check_dcb392ab084b_20 : Branch := ⟨.dd, "不能当场作出行政许可决定的", "", "在法定期限内按照规定程序作出书面决定", "将书面决定送达申请人"⟩
theorem rule_dcb392ab084b_20 (e) :
    evaluate check_dcb392ab084b_20 e = .opposed ↔ Violated check_dcb392ab084b_20 e :=
  conflict_iff _ _
example : tests check_dcb392ab084b_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第二十四条（节选）　本省设定的行政许可实施满三年或者认为有必要的，实施机关应当对行政许可的实施情况及存在的必要性进行评价，并将意见报行政许可设定机关及同级机构编制管理机关。
条件下的两项义务
-/
def check_dcb392ab084b_24 : Branch := ⟨.dd, "本省设定的行政许可实施满三年或者认为有必要的", "实施机关", "对行政许可的实施情况及存在的必要性进行评价", "将意见报行政许可设定机关及同级机构编制管理机关"⟩
theorem rule_dcb392ab084b_24 (e) :
    evaluate check_dcb392ab084b_24 e = .opposed ↔ Violated check_dcb392ab084b_24 e :=
  conflict_iff _ _
example : tests check_dcb392ab084b_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第三十六条（节选）　不予修改或者废止的，应当依法予以撤销。
分句条件义务
-/
def check_dcb392ab084b_36 : Branch := ⟨.d, "不予修改或者废止的", "", "依法予以撤销", ""⟩
theorem rule_dcb392ab084b_36 (e) :
    evaluate check_dcb392ab084b_36 e = .opposed ↔ Violated check_dcb392ab084b_36 e :=
  conflict_iff _ _
example : tests check_dcb392ab084b_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第三十八条（节选）　发现未及时清理的，应当责令相关行政机关进行清理。
分句条件义务
-/
def check_dcb392ab084b_38 : Branch := ⟨.d, "发现未及时清理的", "", "责令相关行政机关进行清理", ""⟩
theorem rule_dcb392ab084b_38 (e) :
    evaluate check_dcb392ab084b_38 e = .opposed ↔ Violated check_dcb392ab084b_38 e :=
  conflict_iff _ _
example : tests check_dcb392ab084b_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第二十一条（节选）　医疗机构应当及时救治，不得拒绝、推诿或者拖延救治。
义务与禁止
-/
def check_7bee37c14c0c_21 : Branch := ⟨.db, "", "医疗机构", "及时救治", "拒绝、推诿或者拖延救治"⟩
theorem rule_7bee37c14c0c_21 (e) :
    evaluate check_7bee37c14c0c_21 e = .opposed ↔ Violated check_7bee37c14c0c_21 e :=
  conflict_iff _ _
example : tests check_7bee37c14c0c_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第三十一条（节选）　因见义勇为致使本人或者其近亲属人身、财产安全受到威胁的，公安机关应当及时采取有效措施予以保护；
分句条件义务
-/
def check_7bee37c14c0c_31 : Branch := ⟨.d, "因见义勇为致使本人或者其近亲属人身、财产安全受到威胁的", "公安机关", "及时采取有效措施予以保护", ""⟩
theorem rule_7bee37c14c0c_31 (e) :
    evaluate check_7bee37c14c0c_31 e = .opposed ↔ Violated check_7bee37c14c0c_31 e :=
  conflict_iff _ _
example : tests check_7bee37c14c0c_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第十五条（节选）　对不符合安全等级保护要求的，应当在收到备案材料之日起十个工作日内通知备案单位予以纠正。
分句条件义务
-/
def check_ff0f08617738_15 : Branch := ⟨.d, "对不符合安全等级保护要求的", "", "在收到备案材料之日起十个工作日内通知备案单位予以纠正", ""⟩
theorem rule_ff0f08617738_15 (e) :
    evaluate check_ff0f08617738_15 e = .opposed ↔ Violated check_ff0f08617738_15 e :=
  conflict_iff _ _
example : tests check_ff0f08617738_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第六条（节选）　机动车驾驶人在申领机动车驾驶证时提供的实际住所地址或者联系电话等联系方式发生变更的，应当自变更之日起十个工作日内，向公安机关交通管理部门或者农业（农业机械）主管部门提交有关变更资料。
分句条件义务
-/
def check_9798e26ad56c_6 : Branch := ⟨.d, "机动车驾驶人在申领机动车驾驶证时提供的实际住所地址或者联系电话等联系方式发生变更的", "", "自变更之日起十个工作日内，向公安机关交通管理部门或者农业（农业机械）主管部门提交有关变更资料", ""⟩
theorem rule_9798e26ad56c_6 (e) :
    evaluate check_9798e26ad56c_6 e = .opposed ↔ Violated check_9798e26ad56c_6 e :=
  conflict_iff _ _
example : tests check_9798e26ad56c_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第十四条（节选）　在地级以上市辖区内道路上学习驾驶技能的，应当按照地级以上市公安机关交通管理部门指定的路线、时间进行；
分句条件义务
-/
def check_9798e26ad56c_14 : Branch := ⟨.d, "在地级以上市辖区内道路上学习驾驶技能的", "", "按照地级以上市公安机关交通管理部门指定的路线、时间进行", ""⟩
theorem rule_9798e26ad56c_14 (e) :
    evaluate check_9798e26ad56c_14 e = .opposed ↔ Violated check_9798e26ad56c_14 e :=
  conflict_iff _ _
example : tests check_9798e26ad56c_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第二十四条（节选）　任何单位和个人不得擅自划定道路停车泊位，不得在城市内街或者窄道设置收费停车站（点）。
两项禁止
-/
def check_9798e26ad56c_24 : Branch := ⟨.bb, "", "任何单位和个人", "擅自划定道路停车泊位", "在城市内街或者窄道设置收费停车站（点）"⟩
theorem rule_9798e26ad56c_24 (e) :
    evaluate check_9798e26ad56c_24 e = .opposed ↔ Violated check_9798e26ad56c_24 e :=
  conflict_iff _ _
example : tests check_9798e26ad56c_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第三十二条（节选）　车辆在高速公路上发生故障时，车上人员应当迅速转移到右侧路肩上或者应急车道内，不得在车道内或者骑、轧车行道分界线检修车辆。
条件下的义务与禁止
-/
def check_9798e26ad56c_32 : Branch := ⟨.db, "车辆在高速公路上发生故障时", "车上人员", "迅速转移到右侧路肩上或者应急车道内", "在车道内或者骑、轧车行道分界线检修车辆"⟩
theorem rule_9798e26ad56c_32 (e) :
    evaluate check_9798e26ad56c_32 e = .opposed ↔ Violated check_9798e26ad56c_32 e :=
  conflict_iff _ _
example : tests check_9798e26ad56c_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第四十条（节选）　任何单位和个人不得使用不具备危险货物运输资格的车辆运输危险货物，不得将危险货物交付不具备危险货物运输资格的运输单位或者驾驶人承运。
两项禁止
-/
def check_9798e26ad56c_40 : Branch := ⟨.bb, "", "任何单位和个人", "使用不具备危险货物运输资格的车辆运输危险货物", "将危险货物交付不具备危险货物运输资格的运输单位或者驾驶人承运"⟩
theorem rule_9798e26ad56c_40 (e) :
    evaluate check_9798e26ad56c_40 e = .opposed ↔ Violated check_9798e26ad56c_40 e :=
  conflict_iff _ _
example : tests check_9798e26ad56c_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第四十三条（节选）　造成供电、通讯等设施损毁的，驾驶人应当报警，不得驶离。
条件下的义务与禁止
-/
def check_9798e26ad56c_43 : Branch := ⟨.db, "造成供电、通讯等设施损毁的", "驾驶人", "报警", "驶离"⟩
theorem rule_9798e26ad56c_43 (e) :
    evaluate check_9798e26ad56c_43 e = .opposed ↔ Violated check_9798e26ad56c_43 e :=
  conflict_iff _ _
example : tests check_9798e26ad56c_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第十六条（节选）　客运包车经营者不得招揽包车合同外的旅客乘车，不得擅自从事班车客运。
两项禁止
-/
def check_853061e5b1f4_16 : Branch := ⟨.bb, "", "客运包车经营者", "招揽包车合同外的旅客乘车", "擅自从事班车客运"⟩
theorem rule_853061e5b1f4_16 (e) :
    evaluate check_853061e5b1f4_16 e = .opposed ↔ Violated check_853061e5b1f4_16 e :=
  conflict_iff _ _
example : tests check_853061e5b1f4_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第四十三条（节选）　道路旅客运输、货物运输、危险货物运输驾驶人员不得将道路运输车辆交给无相应从业资格人员经营，不得逃避、阻碍执法人员依法检查。
两项禁止
-/
def check_853061e5b1f4_43 : Branch := ⟨.bb, "", "道路旅客运输、货物运输、危险货物运输驾驶人员", "将道路运输车辆交给无相应从业资格人员经营", "逃避、阻碍执法人员依法检查"⟩
theorem rule_853061e5b1f4_43 (e) :
    evaluate check_853061e5b1f4_43 e = .opposed ↔ Violated check_853061e5b1f4_43 e :=
  conflict_iff _ _
example : tests check_853061e5b1f4_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第五十六条（节选）　道路运输从业人员以不正当手段取得从业资格证件的，交通运输主管部门应当撤销其从业资格，并注销从业资格证件。
条件下的两项义务
-/
def check_853061e5b1f4_56 : Branch := ⟨.dd, "道路运输从业人员以不正当手段取得从业资格证件的", "交通运输主管部门", "撤销其从业资格", "注销从业资格证件"⟩
theorem rule_853061e5b1f4_56 (e) :
    evaluate check_853061e5b1f4_56 e = .opposed ↔ Violated check_853061e5b1f4_56 e :=
  conflict_iff _ _
example : tests check_853061e5b1f4_56 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第五十九条（节选）　车辆和相关设备依法解除扣押的，交通运输主管部门应当书面通知当事人限期领取；
分句条件义务
-/
def check_853061e5b1f4_59 : Branch := ⟨.d, "车辆和相关设备依法解除扣押的", "交通运输主管部门", "书面通知当事人限期领取", ""⟩
theorem rule_853061e5b1f4_59 (e) :
    evaluate check_853061e5b1f4_59 e = .opposed ↔ Violated check_853061e5b1f4_59 e :=
  conflict_iff _ _
example : tests check_853061e5b1f4_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第十四条（节选）　不属于职责范围内的，应当及时通报铁路运输企业或者铁路监督管理机构依法处理。
分句条件义务
-/
def check_e0da50bc38ba_14 : Branch := ⟨.d, "不属于职责范围内的", "", "及时通报铁路运输企业或者铁路监督管理机构依法处理", ""⟩
theorem rule_e0da50bc38ba_14 (e) :
    evaluate check_e0da50bc38ba_14 e = .opposed ↔ Violated check_e0da50bc38ba_14 e :=
  conflict_iff _ _
example : tests check_e0da50bc38ba_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第二十二条（节选）　对危及铁路安全或者未征得铁路运输企业同意进行建设施工作业的，铁路运输企业应当立即制止并采取安全防护措施；
分句条件义务
-/
def check_e0da50bc38ba_22 : Branch := ⟨.d, "对危及铁路安全或者未征得铁路运输企业同意进行建设施工作业的", "铁路运输企业", "立即制止并采取安全防护措施", ""⟩
theorem rule_e0da50bc38ba_22 (e) :
    evaluate check_e0da50bc38ba_22 e = .opposed ↔ Violated check_e0da50bc38ba_22 e :=
  conflict_iff _ _
example : tests check_e0da50bc38ba_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第三十条（节选）　新建、改建铁路需要与道路、航道、渡槽、管线等设施交叉的，应当设置立体交叉设施及其附属安全设施，并优先选择铁路上跨方案；
条件下的两项义务
-/
def check_e0da50bc38ba_30 : Branch := ⟨.dd, "新建、改建铁路需要与道路、航道、渡槽、管线等设施交叉的", "", "设置立体交叉设施及其附属安全设施", "优先选择铁路上跨方案"⟩
theorem rule_e0da50bc38ba_30 (e) :
    evaluate check_e0da50bc38ba_30 e = .opposed ↔ Violated check_e0da50bc38ba_30 e :=
  conflict_iff _ _
example : tests check_e0da50bc38ba_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第二十条（节选）　确需提高地面标高的，不得降低其原有的排水能力。
分句条件禁止
-/
def check_86217c80e785_20 : Branch := ⟨.b, "确需提高地面标高的", "", "降低其原有的排水能力", ""⟩
theorem rule_86217c80e785_20 (e) :
    evaluate check_86217c80e785_20 e = .opposed ↔ Violated check_86217c80e785_20 e :=
  conflict_iff _ _
example : tests check_86217c80e785_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第二十四条（节选）　需要调整的，水库管理单位应当报原初步设计审批部门或具有相应审批权限的部门批准，并报同级防汛防旱防风指挥机构备案。
条件下的两项义务
-/
def check_86217c80e785_24 : Branch := ⟨.dd, "需要调整的", "水库管理单位", "报原初步设计审批部门或具有相应审批权限的部门批准", "报同级防汛防旱防风指挥机构备案"⟩
theorem rule_86217c80e785_24 (e) :
    evaluate check_86217c80e785_24 e = .opposed ↔ Violated check_86217c80e785_24 e :=
  conflict_iff _ _
example : tests check_86217c80e785_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第三十条（节选）　在应急响应期间，县级以上人民政府防汛防旱防风指挥机构成员单位应当及时将本部门、本单位的防御工作情况及险情、灾情向同级防汛防旱防风指挥机构报告；
分句条件义务
-/
def check_86217c80e785_30 : Branch := ⟨.d, "在应急响应期间", "县级以上人民政府防汛防旱防风指挥机构成员单位", "及时将本部门、本单位的防御工作情况及险情、灾情向同级防汛防旱防风指挥机构报告", ""⟩
theorem rule_86217c80e785_30 (e) :
    evaluate check_86217c80e785_30 e = .opposed ↔ Violated check_86217c80e785_30 e :=
  conflict_iff _ _
example : tests check_86217c80e785_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第五十一条（节选）　因洪水、台风损毁的水利、电力、交通、通信、市政、渔港等工程设施确需在汛期修复的，县级以上人民政府有关部门应当依法简化立项、用地、审批等程序，及时修复工程设施。
分句条件义务
-/
def check_86217c80e785_51 : Branch := ⟨.d, "因洪水、台风损毁的水利、电力、交通、通信、市政、渔港等工程设施确需在汛期修复的", "县级以上人民政府有关部门", "依法简化立项、用地、审批等程序，及时修复工程设施", ""⟩
theorem rule_86217c80e785_51 (e) :
    evaluate check_86217c80e785_51 e = .opposed ↔ Violated check_86217c80e785_51 e :=
  conflict_iff _ _
example : tests check_86217c80e785_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第十四条（节选）　海域地震发生后，县级以上人民政府地震工作主管部门应当及时向海洋主管部门和当地海事管理机构通报情况；
分句条件义务
-/
def check_eb38f7e91d65_14 : Branch := ⟨.d, "海域地震发生后", "县级以上人民政府地震工作主管部门", "及时向海洋主管部门和当地海事管理机构通报情况", ""⟩
theorem rule_eb38f7e91d65_14 (e) :
    evaluate check_eb38f7e91d65_14 e = .opposed ↔ Violated check_eb38f7e91d65_14 e :=
  conflict_iff _ _
example : tests check_eb38f7e91d65_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第三十七条（节选）　收购时，应当合理作价，并向所有者颁发证书。
条件下的两项义务
-/
def check_f545c813c3d9_37 : Branch := ⟨.dd, "收购时", "", "合理作价", "向所有者颁发证书"⟩
theorem rule_f545c813c3d9_37 (e) :
    evaluate check_f545c813c3d9_37 e = .opposed ↔ Violated check_f545c813c3d9_37 e :=
  conflict_iff _ _
example : tests check_f545c813c3d9_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第十六条（节选）　在人民代表大会会议期间，省、设区的市人民代表大会有关专门委员会应当根据代表的审议意见和其他专门委员会的意见对预算草案作进一步审查，向本级人民代表大会主席团提出审查结果报告。
分句条件义务
-/
def check_591612901918_16 : Branch := ⟨.d, "在人民代表大会会议期间", "省、设区的市人民代表大会有关专门委员会", "根据代表的审议意见和其他专门委员会的意见对预算草案作进一步审查，向本级人民代表大会主席团提出审查结果报告", ""⟩
theorem rule_591612901918_16 (e) :
    evaluate check_591612901918_16 e = .opposed ↔ Violated check_591612901918_16 e :=
  conflict_iff _ _
example : tests check_591612901918_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第二十五条（节选）　人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构听取本级人民政府财政部门关于预算收支变化情况汇报或者通过联网监督系统发现涉及第二十三条的重大问题后，应当及时与人民政府有关部门沟通，并向本级人民代表大会常务委员会主任会议报告。
条件下的两项义务
-/
def check_591612901918_25 : Branch := ⟨.dd, "人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构听取本级人民政府财政部门关于预算收支变化情况汇报或者通过联网监督系统发现涉及第二十三条的重大问题后", "", "及时与人民政府有关部门沟通", "向本级人民代表大会常务委员会主任会议报告"⟩
theorem rule_591612901918_25 (e) :
    evaluate check_591612901918_25 e = .opposed ↔ Violated check_591612901918_25 e :=
  conflict_iff _ _
example : tests check_591612901918_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第三十七条（节选）　预算年度终了后，各部门、各单位应当依法编制本部门、本单位决算草案，报本级人民政府财政部门审核；
分句条件义务
-/
def check_591612901918_37 : Branch := ⟨.d, "预算年度终了后", "各部门、各单位", "依法编制本部门、本单位决算草案，报本级人民政府财政部门审核", ""⟩
theorem rule_591612901918_37 (e) :
    evaluate check_591612901918_37 e = .opposed ↔ Violated check_591612901918_37 e :=
  conflict_iff _ _
example : tests check_591612901918_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第十四条（节选）　12355青少年综合服务平台发现未成年人实施不良行为或者严重不良行为的，应当及时转介有关部门进行干预；
分句条件义务
-/
def check_f20e1015ece9_14 : Branch := ⟨.d, "12355青少年综合服务平台发现未成年人实施不良行为或者严重不良行为的", "", "及时转介有关部门进行干预", ""⟩
theorem rule_f20e1015ece9_14 (e) :
    evaluate check_f20e1015ece9_14 e = .opposed ↔ Violated check_f20e1015ece9_14 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第二十条（节选）　父母或者其他监护人不得以恐吓、遗弃等方式教育未成年人，不得对未成年人实施家庭暴力、让未成年人目睹家庭暴力。
两项禁止
-/
def check_f20e1015ece9_20 : Branch := ⟨.bb, "", "父母或者其他监护人", "以恐吓、遗弃等方式教育未成年人", "对未成年人实施家庭暴力、让未成年人目睹家庭暴力"⟩
theorem rule_f20e1015ece9_20 (e) :
    evaluate check_f20e1015ece9_20 e = .opposed ↔ Violated check_f20e1015ece9_20 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第二十六条（节选）　有条件的，应当在课外向未成年人开放校内网络设施。
分句条件义务
-/
def check_f20e1015ece9_26 : Branch := ⟨.d, "有条件的", "", "在课外向未成年人开放校内网络设施", ""⟩
theorem rule_f20e1015ece9_26 (e) :
    evaluate check_f20e1015ece9_26 e = .opposed ↔ Violated check_f20e1015ece9_26 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三十二条（节选）　学校发现未成年学生有不良行为的，应当及时制止并进行个别教育、帮助，不得歧视；
条件下的义务与禁止
-/
def check_f20e1015ece9_32 : Branch := ⟨.db, "学校发现未成年学生有不良行为的", "", "及时制止并进行个别教育、帮助", "歧视"⟩
theorem rule_f20e1015ece9_32 (e) :
    evaluate check_f20e1015ece9_32 e = .opposed ↔ Violated check_f20e1015ece9_32 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三十三条（节选）　居民委员会、村民委员会发现未成年人的父母或者其他监护人拒绝、怠于履行家庭教育责任的，应当予以劝诫；
分句条件义务
-/
def check_f20e1015ece9_33 : Branch := ⟨.d, "居民委员会、村民委员会发现未成年人的父母或者其他监护人拒绝、怠于履行家庭教育责任的", "", "予以劝诫", ""⟩
theorem rule_f20e1015ece9_33 (e) :
    evaluate check_f20e1015ece9_33 e = .opposed ↔ Violated check_f20e1015ece9_33 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三十四条（节选）　收留夜不归宿、离家出走未成年人的，应当及时联系其父母或者其他监护人、所在学校；
分句条件义务
-/
def check_f20e1015ece9_34 : Branch := ⟨.d, "收留夜不归宿、离家出走未成年人的", "", "及时联系其父母或者其他监护人、所在学校", ""⟩
theorem rule_f20e1015ece9_34 (e) :
    evaluate check_f20e1015ece9_34 e = .opposed ↔ Violated check_f20e1015ece9_34 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三十五条（节选）　无法与其父母或者其他监护人、学校取得联系的，应当护送其到救助保护机构接受救助。
分句条件义务
-/
def check_f20e1015ece9_35 : Branch := ⟨.d, "无法与其父母或者其他监护人、学校取得联系的", "", "护送其到救助保护机构接受救助", ""⟩
theorem rule_f20e1015ece9_35 (e) :
    evaluate check_f20e1015ece9_35 e = .opposed ↔ Violated check_f20e1015ece9_35 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三十六条（节选）　发现该团伙有违法犯罪嫌疑的，应当立即向公安机关报告。
分句条件义务
-/
def check_f20e1015ece9_36 : Branch := ⟨.d, "发现该团伙有违法犯罪嫌疑的", "", "立即向公安机关报告", ""⟩
theorem rule_f20e1015ece9_36 (e) :
    evaluate check_f20e1015ece9_36 e = .opposed ↔ Violated check_f20e1015ece9_36 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第四十二条（节选）　公安机关接到报告或者发现有上述情形的，应当及时依法查处；
分句条件义务
-/
def check_f20e1015ece9_42 : Branch := ⟨.d, "公安机关接到报告或者发现有上述情形的", "", "及时依法查处", ""⟩
theorem rule_f20e1015ece9_42 (e) :
    evaluate check_f20e1015ece9_42 e = .opposed ↔ Violated check_f20e1015ece9_42 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第五十四条（节选）　其法定代理人以外的成年亲属或者教师、辅导员等参与有利于感化、挽救未成年人的，公安机关、人民检察院、人民法院应当邀请其参加有关活动。
分句条件义务
-/
def check_f20e1015ece9_54 : Branch := ⟨.d, "其法定代理人以外的成年亲属或者教师、辅导员等参与有利于感化、挽救未成年人的", "公安机关、人民检察院、人民法院", "邀请其参加有关活动", ""⟩
theorem rule_f20e1015ece9_54 (e) :
    evaluate check_f20e1015ece9_54 e = .opposed ↔ Violated check_f20e1015ece9_54 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第五十八条（节选）　依法进行查询的单位和个人应当对相关记录信息予以保密，不得进行公开引用。
义务与禁止
-/
def check_f20e1015ece9_58 : Branch := ⟨.db, "", "依法进行查询的单位和个人", "对相关记录信息予以保密", "进行公开引用"⟩
theorem rule_f20e1015ece9_58 (e) :
    evaluate check_f20e1015ece9_58 e = .opposed ↔ Violated check_f20e1015ece9_58 e :=
  conflict_iff _ _
example : tests check_f20e1015ece9_58 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第十条（节选）　举报人举报所在单位的，应当给予特殊奖励。
分句条件义务
-/
def check_963e732d8d37_10 : Branch := ⟨.d, "举报人举报所在单位的", "", "给予特殊奖励", ""⟩
theorem rule_963e732d8d37_10 (e) :
    evaluate check_963e732d8d37_10 e = .opposed ↔ Violated check_963e732d8d37_10 e :=
  conflict_iff _ _
example : tests check_963e732d8d37_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第二十八条（节选）　学生顶岗实习期间，实习单位应当按照同岗位职工工资的一定比例向学生支付实习报酬，具体比例由地级以上市人民政府根据本地实际情况予以确定。
分句条件义务
-/
def check_ba9d2c273243_28 : Branch := ⟨.d, "学生顶岗实习期间", "实习单位", "按照同岗位职工工资的一定比例向学生支付实习报酬，具体比例由地级以上市人民政府根据本地实际情况予以确定", ""⟩
theorem rule_ba9d2c273243_28 (e) :
    evaluate check_ba9d2c273243_28 e = .opposed ↔ Violated check_ba9d2c273243_28 e :=
  conflict_iff _ _
example : tests check_ba9d2c273243_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第三十条（节选）　实习结束时，实习单位应当根据学生实习期间的表现考核评定成绩，出具实习鉴定。
分句条件义务
-/
def check_ba9d2c273243_30 : Branch := ⟨.d, "实习结束时", "实习单位", "根据学生实习期间的表现考核评定成绩，出具实习鉴定", ""⟩
theorem rule_ba9d2c273243_30 (e) :
    evaluate check_ba9d2c273243_30 e = .opposed ↔ Violated check_ba9d2c273243_30 e :=
  conflict_iff _ _
example : tests check_ba9d2c273243_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第四十二条（节选）　见习人员要求托管人事档案的，应当提供免费人事档案托管服务。
分句条件义务
-/
def check_ba9d2c273243_42 : Branch := ⟨.d, "见习人员要求托管人事档案的", "", "提供免费人事档案托管服务", ""⟩
theorem rule_ba9d2c273243_42 (e) :
    evaluate check_ba9d2c273243_42 e = .opposed ↔ Violated check_ba9d2c273243_42 e :=
  conflict_iff _ _
example : tests check_ba9d2c273243_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
