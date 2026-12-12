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

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第十条（节选）　确需变更的，应当依法按照程序报批。
分句条件义务
-/
def check_842378fc4b13_10 : Branch := ⟨.d, "确需变更的", "", "依法按照程序报批", ""⟩
theorem rule_842378fc4b13_10 (e) :
    evaluate check_842378fc4b13_10 e = .opposed ↔ Violated check_842378fc4b13_10 e :=
  conflict_iff _ _
example : tests check_842378fc4b13_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第十四条（节选）　经审核符合登记条件的，不动产登记机构应当将申请登记事项记载于不动产登记簿，并将登记信息实时纳入省级不动产登记信息平台、市政务数据共享交换平台。
条件下的两项义务
-/
def check_6aed884532a2_14 : Branch := ⟨.dd, "经审核符合登记条件的", "不动产登记机构", "将申请登记事项记载于不动产登记簿", "将登记信息实时纳入省级不动产登记信息平台、市政务数据共享交换平台"⟩
theorem rule_6aed884532a2_14 (e) :
    evaluate check_6aed884532a2_14 e = .opposed ↔ Violated check_6aed884532a2_14 e :=
  conflict_iff _ _
example : tests check_6aed884532a2_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第十九条（节选）　主办单位收到专利投诉的，应当及时移交管理专利工作的部门处理，并协助做好专利保护工作。
条件下的两项义务
-/
def check_9e9baa383560_19 : Branch := ⟨.dd, "主办单位收到专利投诉的", "", "及时移交管理专利工作的部门处理", "协助做好专利保护工作"⟩
theorem rule_9e9baa383560_19 (e) :
    evaluate check_9e9baa383560_19 e = .opposed ↔ Violated check_9e9baa383560_19 e :=
  conflict_iff _ _
example : tests check_9e9baa383560_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第二十三条（节选）　会展活动期间出现安全风险或者发生突发事件的，举办单位应当立即启动应急预案，并向公安、应急管理等部门报告。
条件下的两项义务
-/
def check_a8758115b564_23 : Branch := ⟨.dd, "会展活动期间出现安全风险或者发生突发事件的", "举办单位", "立即启动应急预案", "向公安、应急管理等部门报告"⟩
theorem rule_a8758115b564_23 (e) :
    evaluate check_a8758115b564_23 e = .opposed ↔ Violated check_a8758115b564_23 e :=
  conflict_iff _ _
example : tests check_a8758115b564_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第二十六条（节选）　已经发布招展信息的，举办单位不得擅自变更其名称、主题、范围、时间、地点等事项或者取消会展活动；
分句条件禁止
-/
def check_a8758115b564_26 : Branch := ⟨.b, "已经发布招展信息的", "举办单位", "擅自变更其名称、主题、范围、时间、地点等事项或者取消会展活动", ""⟩
theorem rule_a8758115b564_26 (e) :
    evaluate check_a8758115b564_26 e = .opposed ↔ Violated check_a8758115b564_26 e :=
  conflict_iff _ _
example : tests check_a8758115b564_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第二十四条（节选）　住房租赁企业从事转租业务的，应当按照规定设立住房租赁交易资金监管专用账户并向社会公示，通过该监管账户办理住房租赁交易资金收付业务。
分句条件义务
-/
def check_607d4feb01b4_24 : Branch := ⟨.d, "住房租赁企业从事转租业务的", "", "按照规定设立住房租赁交易资金监管专用账户并向社会公示，通过该监管账户办理住房租赁交易资金收付业务", ""⟩
theorem rule_607d4feb01b4_24 (e) :
    evaluate check_607d4feb01b4_24 e = .opposed ↔ Violated check_607d4feb01b4_24 e :=
  conflict_iff _ _
example : tests check_607d4feb01b4_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第八条（节选）　对不能出示身份证件的，不得向其销售烟草制品。
分句条件禁止
-/
def check_c7120acc21f7_8 : Branch := ⟨.b, "对不能出示身份证件的", "", "向其销售烟草制品", ""⟩
theorem rule_c7120acc21f7_8 (e) :
    evaluate check_c7120acc21f7_8 e = .opposed ↔ Violated check_c7120acc21f7_8 e :=
  conflict_iff _ _
example : tests check_c7120acc21f7_8 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第十二条（节选）　修建跨越公路的桥梁、渡槽、架设管线时，应当考虑公路的远景发展符合公路工程技术标准，并事前征得交通行政管理部门和公安交通管理机关同意。
条件下的两项义务
-/
def check_af0f8ff53a8a_12 : Branch := ⟨.dd, "修建跨越公路的桥梁、渡槽、架设管线时", "", "考虑公路的远景发展符合公路工程技术标准", "事前征得交通行政管理部门和公安交通管理机关同意"⟩
theorem rule_af0f8ff53a8a_12 (e) :
    evaluate check_af0f8ff53a8a_12 e = .opposed ↔ Violated check_af0f8ff53a8a_12 e :=
  conflict_iff _ _
example : tests check_af0f8ff53a8a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第二十条（节选）　村民委员会、村民小组的固定资产实行承包经营或租赁经营的，应当根据入账价值或评估价值合理确定承包金或租金，并把固定资产的保值、增值纳入承包或租赁合同。
条件下的两项义务
-/
def check_ca8aee5d1914_20 : Branch := ⟨.dd, "村民委员会、村民小组的固定资产实行承包经营或租赁经营的", "", "根据入账价值或评估价值合理确定承包金或租金", "把固定资产的保值、增值纳入承包或租赁合同"⟩
theorem rule_ca8aee5d1914_20 (e) :
    evaluate check_ca8aee5d1914_20 e = .opposed ↔ Violated check_ca8aee5d1914_20 e :=
  conflict_iff _ _
example : tests check_ca8aee5d1914_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第三十二条（节选）　用人单位安排劳动者在法定标准工作时间以外工作的，应当依法支付加班工资，不得将加班工资计算在最低工资标准内。
条件下的义务与禁止
-/
def check_2dff372d98cb_32 : Branch := ⟨.db, "用人单位安排劳动者在法定标准工作时间以外工作的", "", "依法支付加班工资", "将加班工资计算在最低工资标准内"⟩
theorem rule_2dff372d98cb_32 (e) :
    evaluate check_2dff372d98cb_32 e = .opposed ↔ Violated check_2dff372d98cb_32 e :=
  conflict_iff _ _
example : tests check_2dff372d98cb_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第三十五条（节选）　用人单位没有安排劳动者工作的，应当按照不低于当地最低工资标准的百分之六十支付劳动者基本生活费。
分句条件义务
-/
def check_2dff372d98cb_35 : Branch := ⟨.d, "用人单位没有安排劳动者工作的", "", "按照不低于当地最低工资标准的百分之六十支付劳动者基本生活费", ""⟩
theorem rule_2dff372d98cb_35 (e) :
    evaluate check_2dff372d98cb_35 e = .opposed ↔ Violated check_2dff372d98cb_35 e :=
  conflict_iff _ _
example : tests check_2dff372d98cb_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第十一条（节选）　任何单位和个人不得侵占医疗卫生设施规划用地，不得擅自改变用地性质。
两项禁止
-/
def check_2313719bf8cc_11 : Branch := ⟨.bb, "", "任何单位和个人", "侵占医疗卫生设施规划用地", "擅自改变用地性质"⟩
theorem rule_2313719bf8cc_11 (e) :
    evaluate check_2313719bf8cc_11 e = .opposed ↔ Violated check_2313719bf8cc_11 e :=
  conflict_iff _ _
example : tests check_2313719bf8cc_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第十四条（节选）　不能按计划提出地方性法规案的，应当向主任会议作出说明。
分句条件义务
-/
def check_c00845561029_14 : Branch := ⟨.d, "不能按计划提出地方性法规案的", "", "向主任会议作出说明", ""⟩
theorem rule_c00845561029_14 (e) :
    evaluate check_c00845561029_14 e = .opposed ↔ Violated check_c00845561029_14 e :=
  conflict_iff _ _
example : tests check_c00845561029_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第十三条（节选）　乡规划在报送审批前，应当经乡人民代表大会审议；
分句条件义务
-/
def check_61601bbe5521_13 : Branch := ⟨.d, "乡规划在报送审批前", "", "经乡人民代表大会审议", ""⟩
theorem rule_61601bbe5521_13 (e) :
    evaluate check_61601bbe5521_13 e = .opposed ↔ Violated check_61601bbe5521_13 e :=
  conflict_iff _ _
example : tests check_61601bbe5521_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第二十条（节选）　城市、镇总体规划修改前，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告；
条件下的两项义务
-/
def check_61601bbe5521_20 : Branch := ⟨.dd, "城市、镇总体规划修改前", "组织编制机关", "对原规划的实施情况进行总结", "向原审批机关报告"⟩
theorem rule_61601bbe5521_20 (e) :
    evaluate check_61601bbe5521_20 e = .opposed ↔ Violated check_61601bbe5521_20 e :=
  conflict_iff _ _
example : tests check_61601bbe5521_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第二十五条（节选）　与地面建设工程一并开发利用地下空间的，应当与地面建设工程一并办理规划许可手续；
分句条件义务
-/
def check_61601bbe5521_25 : Branch := ⟨.d, "与地面建设工程一并开发利用地下空间的", "", "与地面建设工程一并办理规划许可手续", ""⟩
theorem rule_61601bbe5521_25 (e) :
    evaluate check_61601bbe5521_25 e = .opposed ↔ Violated check_61601bbe5521_25 e :=
  conflict_iff _ _
example : tests check_61601bbe5521_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第三十四条（节选）　已占用土地的，应当及时退回；
分句条件义务
-/
def check_61601bbe5521_34 : Branch := ⟨.d, "已占用土地的", "", "及时退回", ""⟩
theorem rule_61601bbe5521_34 (e) :
    evaluate check_61601bbe5521_34 e = .opposed ↔ Violated check_61601bbe5521_34 e :=
  conflict_iff _ _
example : tests check_61601bbe5521_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第六十五条（节选）　发现不符合城乡规划的，应当及时制止，并按照有关规定予以处理。
条件下的两项义务
-/
def check_61601bbe5521_65 : Branch := ⟨.dd, "发现不符合城乡规划的", "", "及时制止", "按照有关规定予以处理"⟩
theorem rule_61601bbe5521_65 (e) :
    evaluate check_61601bbe5521_65 e = .opposed ↔ Violated check_61601bbe5521_65 e :=
  conflict_iff _ _
example : tests check_61601bbe5521_65 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第十四条（节选）　新建其他地下管线与已建公共供水管道并行或垂直交叉时，应当符合城市规划和有关设计规范；
分句条件义务
-/
def check_9ce0e58db64b_14 : Branch := ⟨.d, "新建其他地下管线与已建公共供水管道并行或垂直交叉时", "", "符合城市规划和有关设计规范", ""⟩
theorem rule_9ce0e58db64b_14 (e) :
    evaluate check_9ce0e58db64b_14 e = .opposed ↔ Violated check_9ce0e58db64b_14 e :=
  conflict_iff _ _
example : tests check_9ce0e58db64b_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第二十二条（节选）　因城市建设需要改装、拆除或者迁移城市公共供水设施的，应当依法报经城乡规划行政主管部门和城市供水行政主管部门批准，相关费用由建设单位承担。
分句条件义务
-/
def check_9ce0e58db64b_22 : Branch := ⟨.d, "因城市建设需要改装、拆除或者迁移城市公共供水设施的", "", "依法报经城乡规划行政主管部门和城市供水行政主管部门批准，相关费用由建设单位承担", ""⟩
theorem rule_9ce0e58db64b_22 (e) :
    evaluate check_9ce0e58db64b_22 e = .opposed ↔ Violated check_9ce0e58db64b_22 e :=
  conflict_iff _ _
example : tests check_9ce0e58db64b_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第二十八条（节选）　城市公共供水企业和自建设施供水单位应当保持不间断供水，不得擅自停止供水。
义务与禁止
-/
def check_9ce0e58db64b_28 : Branch := ⟨.db, "", "城市公共供水企业和自建设施供水单位", "保持不间断供水", "擅自停止供水"⟩
theorem rule_9ce0e58db64b_28 (e) :
    evaluate check_9ce0e58db64b_28 e = .opposed ↔ Violated check_9ce0e58db64b_28 e :=
  conflict_iff _ _
example : tests check_9ce0e58db64b_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第五十二条（节选）　二次供水水质受到污染时，管理单位应当立即停止供水，并组织清洗、消毒。
条件下的两项义务
-/
def check_9ce0e58db64b_52 : Branch := ⟨.dd, "二次供水水质受到污染时", "管理单位", "立即停止供水", "组织清洗、消毒"⟩
theorem rule_9ce0e58db64b_52 (e) :
    evaluate check_9ce0e58db64b_52 e = .opposed ↔ Violated check_9ce0e58db64b_52 e :=
  conflict_iff _ _
example : tests check_9ce0e58db64b_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第十三条（节选）　新建、改建或者扩建城市主干道时，应当同步规划、建设港湾式停靠站等公共汽车客运设施；
分句条件义务
-/
def check_30f08d120002_13 : Branch := ⟨.d, "新建、改建或者扩建城市主干道时", "", "同步规划、建设港湾式停靠站等公共汽车客运设施", ""⟩
theorem rule_30f08d120002_13 (e) :
    evaluate check_30f08d120002_13 e = .opposed ↔ Violated check_30f08d120002_13 e :=
  conflict_iff _ _
example : tests check_30f08d120002_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第四十六条（节选）　利用站牌、候车亭、公交车辆等发布广告的，不得覆盖站牌标识和车辆运营标识，不得妨碍乘客观察进站车辆视线和车辆行驶安全视线。
条件下的两项禁止
-/
def check_30f08d120002_46 : Branch := ⟨.bb, "利用站牌、候车亭、公交车辆等发布广告的", "", "覆盖站牌标识和车辆运营标识", "妨碍乘客观察进站车辆视线和车辆行驶安全视线"⟩
theorem rule_30f08d120002_46 (e) :
    evaluate check_30f08d120002_46 e = .opposed ↔ Violated check_30f08d120002_46 e :=
  conflict_iff _ _
example : tests check_30f08d120002_46 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第十二条（节选）　因降低绿地率指标减少绿地面积的，建设单位应当就近补建；
分句条件义务
-/
def check_69f5f8104f3f_12 : Branch := ⟨.d, "因降低绿地率指标减少绿地面积的", "建设单位", "就近补建", ""⟩
theorem rule_69f5f8104f3f_12 (e) :
    evaluate check_69f5f8104f3f_12 e = .opposed ↔ Violated check_69f5f8104f3f_12 e :=
  conflict_iff _ _
example : tests check_69f5f8104f3f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第二十六条（节选）　因城市建设和其他特殊原因确需改变规划的，城乡规划行政主管部门应当征得城市园林绿化行政主管部门同意，并按规划审批权限报原审批机关批准。
条件下的两项义务
-/
def check_69f5f8104f3f_26 : Branch := ⟨.dd, "因城市建设和其他特殊原因确需改变规划的", "城乡规划行政主管部门", "征得城市园林绿化行政主管部门同意", "按规划审批权限报原审批机关批准"⟩
theorem rule_69f5f8104f3f_26 (e) :
    evaluate check_69f5f8104f3f_26 e = .opposed ↔ Violated check_69f5f8104f3f_26 e :=
  conflict_iff _ _
example : tests check_69f5f8104f3f_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三十三条（节选）　因教学、科研以及其他特殊需要饲养的，应当经县（市）、区市容和环境卫生行政主管部门批准。
分句条件义务
-/
def check_6c397e3ba8c3_33 : Branch := ⟨.d, "因教学、科研以及其他特殊需要饲养的", "", "经县（市）、区市容和环境卫生行政主管部门批准", ""⟩
theorem rule_6c397e3ba8c3_33 (e) :
    evaluate check_6c397e3ba8c3_33 e = .opposed ↔ Violated check_6c397e3ba8c3_33 e :=
  conflict_iff _ _
example : tests check_6c397e3ba8c3_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第四十八条（节选）　给他人造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_1f60d6f30c91_48 : Branch := ⟨.d, "给他人造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_1f60d6f30c91_48 (e) :
    evaluate check_1f60d6f30c91_48 e = .opposed ↔ Violated check_1f60d6f30c91_48 e :=
  conflict_iff _ _
example : tests check_1f60d6f30c91_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第七条（节选）　土地使用权出让或者划拨前，城乡规划行政主管部门应当对房地产开发项目的性质、规划设计条件、相关基础设施和公共设施的建设条件提出书面意见；
分句条件义务
-/
def check_5ff23682b654_7 : Branch := ⟨.d, "土地使用权出让或者划拨前", "城乡规划行政主管部门", "对房地产开发项目的性质、规划设计条件、相关基础设施和公共设施的建设条件提出书面意见", ""⟩
theorem rule_5ff23682b654_7 (e) :
    evaluate check_5ff23682b654_7 e = .opposed ↔ Violated check_5ff23682b654_7 e :=
  conflict_iff _ _
example : tests check_5ff23682b654_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第十一条（节选）　房地产开发企业应当按照批准的规划设计要求进行开发建设，不得擅自改变规划设计。
义务与禁止
-/
def check_5ff23682b654_11 : Branch := ⟨.db, "", "房地产开发企业", "按照批准的规划设计要求进行开发建设", "擅自改变规划设计"⟩
theorem rule_5ff23682b654_11 (e) :
    evaluate check_5ff23682b654_11 e = .opposed ↔ Violated check_5ff23682b654_11 e :=
  conflict_iff _ _
example : tests check_5ff23682b654_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第十六条（节选）　销售现房的，应当到市、县（市）、上街区房地产行政主管部门办理房地产初始登记。
分句条件义务
-/
def check_5ff23682b654_16 : Branch := ⟨.d, "销售现房的", "", "到市、县（市）、上街区房地产行政主管部门办理房地产初始登记", ""⟩
theorem rule_5ff23682b654_16 (e) :
    evaluate check_5ff23682b654_16 e = .opposed ↔ Violated check_5ff23682b654_16 e :=
  conflict_iff _ _
example : tests check_5ff23682b654_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第二十条（节选）　房地产开发企业销售商品房时，应当向买受人出示商品房预售许可证或者商品房初始登记证明、前期物业服务委托协议、物业收费标准及临时管理规约等文件；
分句条件义务
-/
def check_5ff23682b654_20 : Branch := ⟨.d, "房地产开发企业销售商品房时", "", "向买受人出示商品房预售许可证或者商品房初始登记证明、前期物业服务委托协议、物业收费标准及临时管理规约等文件", ""⟩
theorem rule_5ff23682b654_20 (e) :
    evaluate check_5ff23682b654_20 e = .opposed ↔ Violated check_5ff23682b654_20 e :=
  conflict_iff _ _
example : tests check_5ff23682b654_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第十五条（节选）　国有资产需要更新的，物业权利人应当主动更新；
分句条件义务
-/
def check_acfc08276f16_15 : Branch := ⟨.d, "国有资产需要更新的", "物业权利人", "主动更新", ""⟩
theorem rule_acfc08276f16_15 (e) :
    evaluate check_acfc08276f16_15 e = .opposed ↔ Violated check_acfc08276f16_15 e :=
  conflict_iff _ _
example : tests check_acfc08276f16_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第二十四条（节选）　乘坐载货汽车时，不得站立或者坐在车厢栏板上；
分句条件禁止
-/
def check_aa2dbb1b1725_24 : Branch := ⟨.b, "乘坐载货汽车时", "", "站立或者坐在车厢栏板上", ""⟩
theorem rule_aa2dbb1b1725_24 (e) :
    evaluate check_aa2dbb1b1725_24 e = .opposed ↔ Violated check_aa2dbb1b1725_24 e :=
  conflict_iff _ _
example : tests check_aa2dbb1b1725_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第三十三条（节选）　当事人对事故事实、成因无争议的，应当如实填写《郑州市机动车交通事故快速处理记录书》，并共同签名确认。
条件下的两项义务
-/
def check_aa2dbb1b1725_33 : Branch := ⟨.dd, "当事人对事故事实、成因无争议的", "", "如实填写《郑州市机动车交通事故快速处理记录书》", "共同签名确认"⟩
theorem rule_aa2dbb1b1725_33 (e) :
    evaluate check_aa2dbb1b1725_33 e = .opposed ↔ Violated check_aa2dbb1b1725_33 e :=
  conflict_iff _ _
example : tests check_aa2dbb1b1725_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第十五条（节选）　有关部门在接到举报后，应当依法及时处理，并将处理结果向举报人反馈。
条件下的两项义务
-/
def check_9879d3c21ec6_15 : Branch := ⟨.dd, "有关部门在接到举报后", "", "依法及时处理", "将处理结果向举报人反馈"⟩
theorem rule_9879d3c21ec6_15 (e) :
    evaluate check_9879d3c21ec6_15 e = .opposed ↔ Violated check_9879d3c21ec6_15 e :=
  conflict_iff _ _
example : tests check_9879d3c21ec6_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四十三条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖；
分句条件义务
-/
def check_9879d3c21ec6_43 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_9879d3c21ec6_43 (e) :
    evaluate check_9879d3c21ec6_43 e = .opposed ↔ Violated check_9879d3c21ec6_43 e :=
  conflict_iff _ _
example : tests check_9879d3c21ec6_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第九条（节选）　任何单位、组织和个人不得随意撤销工会组织，也不得把工会组织的机构撤销、合并或归属其他工作部门。
两项禁止
-/
def check_f4fa7755f77a_9 : Branch := ⟨.bb, "", "任何单位、组织和个人", "随意撤销工会组织", "把工会组织的机构撤销、合并或归属其他工作部门"⟩
theorem rule_f4fa7755f77a_9 (e) :
    evaluate check_f4fa7755f77a_9 e = .opposed ↔ Violated check_f4fa7755f77a_9 e :=
  conflict_iff _ _
example : tests check_f4fa7755f77a_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第三十九条（节选）　任何单位、组织和个人不得随意改变其隶属关系，不得侵占、挪用、调拨其资产。
两项禁止
-/
def check_f4fa7755f77a_39 : Branch := ⟨.bb, "", "任何单位、组织和个人", "随意改变其隶属关系", "侵占、挪用、调拨其资产"⟩
theorem rule_f4fa7755f77a_39 (e) :
    evaluate check_f4fa7755f77a_39 e = .opposed ↔ Violated check_f4fa7755f77a_39 e :=
  conflict_iff _ _
example : tests check_f4fa7755f77a_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第三十四条（节选）　以客运出租汽车为载体设置广告的，必须在规定位置设置，不得遮挡驾驶员视线及灯光、号牌、标志牌。
条件下的义务与禁止
-/
def check_ab3eb89e0c19_34 : Branch := ⟨.db, "以客运出租汽车为载体设置广告的", "", "在规定位置设置", "遮挡驾驶员视线及灯光、号牌、标志牌"⟩
theorem rule_ab3eb89e0c19_34 (e) :
    evaluate check_ab3eb89e0c19_34 e = .opposed ↔ Violated check_ab3eb89e0c19_34 e :=
  conflict_iff _ _
example : tests check_ab3eb89e0c19_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第三十八条（节选）　客运出租汽车管理机构稽查人员执行公务时，必须两人以上进行，并主动向被检查者出示稽查证件。
条件下的两项义务
-/
def check_ab3eb89e0c19_38 : Branch := ⟨.dd, "客运出租汽车管理机构稽查人员执行公务时", "", "两人以上进行", "主动向被检查者出示稽查证件"⟩
theorem rule_ab3eb89e0c19_38 (e) :
    evaluate check_ab3eb89e0c19_38 e = .opposed ↔ Violated check_ab3eb89e0c19_38 e :=
  conflict_iff _ _
example : tests check_ab3eb89e0c19_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第十条（节选）　确需变更的，应当经原审核批准机关批准。
分句条件义务
-/
def check_77057484193a_10 : Branch := ⟨.d, "确需变更的", "", "经原审核批准机关批准", ""⟩
theorem rule_77057484193a_10 (e) :
    evaluate check_77057484193a_10 e = .opposed ↔ Violated check_77057484193a_10 e :=
  conflict_iff _ _
example : tests check_77057484193a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第二十二条（节选）　拒不履行修缮、保养义务的，登封市文物行政部门应当责令其限期改正；
分句条件义务
-/
def check_77057484193a_22 : Branch := ⟨.d, "拒不履行修缮、保养义务的", "登封市文物行政部门", "责令其限期改正", ""⟩
theorem rule_77057484193a_22 (e) :
    evaluate check_77057484193a_22 e = .opposed ↔ Violated check_77057484193a_22 e :=
  conflict_iff _ _
example : tests check_77057484193a_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第十三条（节选）　在滨河公园内实施挖掘行为的，应当征得滨河公园管理机构同意，并按规定缴纳修复费用。
条件下的两项义务
-/
def check_2e5743afd033_13 : Branch := ⟨.dd, "在滨河公园内实施挖掘行为的", "", "征得滨河公园管理机构同意", "按规定缴纳修复费用"⟩
theorem rule_2e5743afd033_13 (e) :
    evaluate check_2e5743afd033_13 e = .opposed ↔ Violated check_2e5743afd033_13 e :=
  conflict_iff _ _
example : tests check_2e5743afd033_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第二十八条（节选）　因建设施工确需砍伐、移植花木和拆除花坛、花带、草坪、绿篱的，必须报市城市园林绿化行政主管部门批准，并按规定标准补偿。
条件下的两项义务
-/
def check_2e5743afd033_28 : Branch := ⟨.dd, "因建设施工确需砍伐、移植花木和拆除花坛、花带、草坪、绿篱的", "", "报市城市园林绿化行政主管部门批准", "按规定标准补偿"⟩
theorem rule_2e5743afd033_28 (e) :
    evaluate check_2e5743afd033_28 e = .opposed ↔ Violated check_2e5743afd033_28 e :=
  conflict_iff _ _
example : tests check_2e5743afd033_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第二十条（节选）　掘动道路施工结束后，市、区市政工程管理机构应当及时组织修复路面，并保证工程质量。
条件下的两项义务
-/
def check_dacd27a390c5_20 : Branch := ⟨.dd, "掘动道路施工结束后", "市、区市政工程管理机构", "及时组织修复路面", "保证工程质量"⟩
theorem rule_dacd27a390c5_20 (e) :
    evaluate check_dacd27a390c5_20 e = .opposed ↔ Violated check_dacd27a390c5_20 e :=
  conflict_iff _ _
example : tests check_dacd27a390c5_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第三十条（节选）　未经市市政行政主管部门批准，不得加压排放，不得将污水管道与雨水管道相接。
条件下的两项禁止
-/
def check_dacd27a390c5_30 : Branch := ⟨.bb, "未经市市政行政主管部门批准", "", "加压排放", "将污水管道与雨水管道相接"⟩
theorem rule_dacd27a390c5_30 (e) :
    evaluate check_dacd27a390c5_30 e = .opposed ↔ Violated check_dacd27a390c5_30 e :=
  conflict_iff _ _
example : tests check_dacd27a390c5_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第十四条（节选）　建设工程恢复施工时，建设单位应当向发证机关报告；
分句条件义务
-/
def check_3cff60a6dfe5_14 : Branch := ⟨.d, "建设工程恢复施工时", "建设单位", "向发证机关报告", ""⟩
theorem rule_3cff60a6dfe5_14 (e) :
    evaluate check_3cff60a6dfe5_14 e = .opposed ↔ Violated check_3cff60a6dfe5_14 e :=
  conflict_iff _ _
example : tests check_3cff60a6dfe5_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第二十八条（节选）　建设工程开工前，施工总承包单位应当按照规定缴纳工资保证金，存入当地政府指定的监管账户。
分句条件义务
-/
def check_3cff60a6dfe5_28 : Branch := ⟨.d, "建设工程开工前", "施工总承包单位", "按照规定缴纳工资保证金，存入当地政府指定的监管账户", ""⟩
theorem rule_3cff60a6dfe5_28 (e) :
    evaluate check_3cff60a6dfe5_28 e = .opposed ↔ Violated check_3cff60a6dfe5_28 e :=
  conflict_iff _ _
example : tests check_3cff60a6dfe5_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第二十九条（节选）　施工劳务单位应当在其资质等级许可的范围内承揽工程业务，不得承揽主要建筑材料和周转材料的采购、大中型机械设备租用等非劳务作业业务。
义务与禁止
-/
def check_3cff60a6dfe5_29 : Branch := ⟨.db, "", "施工劳务单位", "在其资质等级许可的范围内承揽工程业务", "承揽主要建筑材料和周转材料的采购、大中型机械设备租用等非劳务作业业务"⟩
theorem rule_3cff60a6dfe5_29 (e) :
    evaluate check_3cff60a6dfe5_29 e = .opposed ↔ Violated check_3cff60a6dfe5_29 e :=
  conflict_iff _ _
example : tests check_3cff60a6dfe5_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第十七条（节选）　变更施工企业项目负责人和专职安全生产管理人员的，应当经建设单位和监理单位同意，并到建设工程安全监督管理机构办理变更手续。
条件下的两项义务
-/
def check_679eae8673c3_17 : Branch := ⟨.dd, "变更施工企业项目负责人和专职安全生产管理人员的", "", "经建设单位和监理单位同意", "到建设工程安全监督管理机构办理变更手续"⟩
theorem rule_679eae8673c3_17 (e) :
    evaluate check_679eae8673c3_17 e = .opposed ↔ Violated check_679eae8673c3_17 e :=
  conflict_iff _ _
example : tests check_679eae8673c3_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第八条（节选）　确需调整的，应当按照原批准程序报请批准。
分句条件义务
-/
def check_f317c6cba3f7_8 : Branch := ⟨.d, "确需调整的", "", "按照原批准程序报请批准", ""⟩
theorem rule_f317c6cba3f7_8 (e) :
    evaluate check_f317c6cba3f7_8 e = .opposed ↔ Violated check_f317c6cba3f7_8 e :=
  conflict_iff _ _
example : tests check_f317c6cba3f7_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第二十七条（节选）　户外广告和招牌设施在建设、维护、更新或者拆除期间，应当在施工现场明显位置设置警示标识，采取安全保障措施。
分句条件义务
-/
def check_f317c6cba3f7_27 : Branch := ⟨.d, "户外广告和招牌设施在建设、维护、更新或者拆除期间", "", "在施工现场明显位置设置警示标识，采取安全保障措施", ""⟩
theorem rule_f317c6cba3f7_27 (e) :
    evaluate check_f317c6cba3f7_27 e = .opposed ↔ Violated check_f317c6cba3f7_27 e :=
  conflict_iff _ _
example : tests check_f317c6cba3f7_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第十四条（节选）　进行城市轨道交通等重大基础设施工程建设对相邻房屋可能造成损害的，建设、施工单位应当先行制定专项防护措施；
分句条件义务
-/
def check_46296775661d_14 : Branch := ⟨.d, "进行城市轨道交通等重大基础设施工程建设对相邻房屋可能造成损害的", "建设、施工单位", "先行制定专项防护措施", ""⟩
theorem rule_46296775661d_14 (e) :
    evaluate check_46296775661d_14 e = .opposed ↔ Violated check_46296775661d_14 e :=
  conflict_iff _ _
example : tests check_46296775661d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第十八条（节选）　依法成立的房屋安全鉴定单位在本市从事房屋安全鉴定活动的，市住房保障和房地产管理部门应当将其基本信息纳入市大数据管理平台，并向社会公布。
条件下的两项义务
-/
def check_46296775661d_18 : Branch := ⟨.dd, "依法成立的房屋安全鉴定单位在本市从事房屋安全鉴定活动的", "市住房保障和房地产管理部门", "将其基本信息纳入市大数据管理平台", "向社会公布"⟩
theorem rule_46296775661d_18 (e) :
    evaluate check_46296775661d_18 e = .opposed ↔ Violated check_46296775661d_18 e :=
  conflict_iff _ _
example : tests check_46296775661d_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第二十八条（节选）　房屋出现局部坍塌、随时有坍塌危险等其他可能严重危及公共安全或者人身安全情形的，县（市）、区房屋使用安全管理部门应当及时告知房屋使用人停止使用；
分句条件义务
-/
def check_46296775661d_28 : Branch := ⟨.d, "房屋出现局部坍塌、随时有坍塌危险等其他可能严重危及公共安全或者人身安全情形的", "县（市）、区房屋使用安全管理部门", "及时告知房屋使用人停止使用", ""⟩
theorem rule_46296775661d_28 (e) :
    evaluate check_46296775661d_28 e = .opposed ↔ Violated check_46296775661d_28 e :=
  conflict_iff _ _
example : tests check_46296775661d_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第十五条（节选）　通过没有交通信号灯、交通标志、交通标线或者交通警察指挥的交叉路口时，应当减速慢行，并让行人先行。
条件下的两项义务
-/
def check_e743afd45c70_15 : Branch := ⟨.dd, "通过没有交通信号灯、交通标志、交通标线或者交通警察指挥的交叉路口时", "", "减速慢行", "让行人先行"⟩
theorem rule_e743afd45c70_15 (e) :
    evaluate check_e743afd45c70_15 e = .opposed ↔ Violated check_e743afd45c70_15 e :=
  conflict_iff _ _
example : tests check_e743afd45c70_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第四十一条（节选）　属于违法行为的，应当及时予以制止、报告有关部门，并协助取证。
条件下的两项义务
-/
def check_e743afd45c70_41 : Branch := ⟨.dd, "属于违法行为的", "", "及时予以制止、报告有关部门", "协助取证"⟩
theorem rule_e743afd45c70_41 (e) :
    evaluate check_e743afd45c70_41 e = .opposed ↔ Violated check_e743afd45c70_41 e :=
  conflict_iff _ _
example : tests check_e743afd45c70_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第四十三条（节选）　举报、投诉内容明确具体的，受理举报的行政主管部门应当依法及时处理以及告知举报、投诉人处理结果，并对举报、投诉人身份信息等予以保密。
条件下的两项义务
-/
def check_e743afd45c70_43 : Branch := ⟨.dd, "举报、投诉内容明确具体的", "受理举报的行政主管部门", "依法及时处理以及告知举报、投诉人处理结果", "对举报、投诉人身份信息等予以保密"⟩
theorem rule_e743afd45c70_43 (e) :
    evaluate check_e743afd45c70_43 e = .opposed ↔ Violated check_e743afd45c70_43 e :=
  conflict_iff _ _
example : tests check_e743afd45c70_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第十四条（节选）　机动车维修经营者必须按照许可的维修类别从事机动车维修业务，不得超越许可的维修类别和范围维修机动车辆。
义务与禁止
-/
def check_cb80a7714523_14 : Branch := ⟨.db, "", "机动车维修经营者", "按照许可的维修类别从事机动车维修业务", "超越许可的维修类别和范围维修机动车辆"⟩
theorem rule_cb80a7714523_14 (e) :
    evaluate check_cb80a7714523_14 e = .opposed ↔ Violated check_cb80a7714523_14 e :=
  conflict_iff _ _
example : tests check_cb80a7714523_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第二十二条（节选）　机动车维修经营者未按合同约定时间交付维修车辆的，应当按合同约定支付违约金；
分句条件义务
-/
def check_cb80a7714523_22 : Branch := ⟨.d, "机动车维修经营者未按合同约定时间交付维修车辆的", "", "按合同约定支付违约金", ""⟩
theorem rule_cb80a7714523_22 (e) :
    evaluate check_cb80a7714523_22 e = .opposed ↔ Violated check_cb80a7714523_22 e :=
  conflict_iff _ _
example : tests check_cb80a7714523_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第二十三条（节选）　机动车维修经营者不得制作、悬挂与其经许可的维修类别、范围不符的匾额、标示牌，不得制作、发布与其经许可的维修类别、范围不符的广告、宣传资料。
两项禁止
-/
def check_cb80a7714523_23 : Branch := ⟨.bb, "", "机动车维修经营者", "制作、悬挂与其经许可的维修类别、范围不符的匾额、标示牌", "制作、发布与其经许可的维修类别、范围不符的广告、宣传资料"⟩
theorem rule_cb80a7714523_23 (e) :
    evaluate check_cb80a7714523_23 e = .opposed ↔ Violated check_cb80a7714523_23 e :=
  conflict_iff _ _
example : tests check_cb80a7714523_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第三十条（节选）　不符合排放标准的，不得交付使用。
分句条件禁止
-/
def check_cb80a7714523_30 : Branch := ⟨.b, "不符合排放标准的", "", "交付使用", ""⟩
theorem rule_cb80a7714523_30 (e) :
    evaluate check_cb80a7714523_30 e = .opposed ↔ Violated check_cb80a7714523_30 e :=
  conflict_iff _ _
example : tests check_cb80a7714523_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第二十二条（节选）　水工程出现险情征兆时，工程管理单位应当立即采取抢护措施，并报告上级主管部门；
条件下的两项义务
-/
def check_9eb365395497_22 : Branch := ⟨.dd, "水工程出现险情征兆时", "工程管理单位", "立即采取抢护措施", "报告上级主管部门"⟩
theorem rule_9eb365395497_22 (e) :
    evaluate check_9eb365395497_22 e = .opposed ↔ Violated check_9eb365395497_22 e :=
  conflict_iff _ _
example : tests check_9eb365395497_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第二十六条（节选）　低温红色、暴雪橙色及以上、寒潮橙色及以上预警信号发布后，城市管理、城乡建设、交通运输等部门应当按照各自职责加强道路易结冰路面和建筑、市政工程在建工地的隐患排查，组织力量做好积雪、结冰清除等工作。
分句条件义务
-/
def check_9eb365395497_26 : Branch := ⟨.d, "低温红色、暴雪橙色及以上、寒潮橙色及以上预警信号发布后", "城市管理、城乡建设、交通运输等部门", "按照各自职责加强道路易结冰路面和建筑、市政工程在建工地的隐患排查，组织力量做好积雪、结冰清除等工作", ""⟩
theorem rule_9eb365395497_26 (e) :
    evaluate check_9eb365395497_26 e = .opposed ↔ Violated check_9eb365395497_26 e :=
  conflict_iff _ _
example : tests check_9eb365395497_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第十三条（节选）　在建设农村给水管网时，应当同时建设公共消火栓，并满足消防用水的需要。
条件下的两项义务
-/
def check_7c90de807578_13 : Branch := ⟨.dd, "在建设农村给水管网时", "", "同时建设公共消火栓", "满足消防用水的需要"⟩
theorem rule_7c90de807578_13 (e) :
    evaluate check_7c90de807578_13 e = .opposed ↔ Violated check_7c90de807578_13 e :=
  conflict_iff _ _
example : tests check_7c90de807578_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第三十四条（节选）　接到举报后，湿地保护管理部门应当及时查处，并对举报人的信息予以保密。
条件下的两项义务
-/
def check_2f7b9219ebfa_34 : Branch := ⟨.dd, "接到举报后", "湿地保护管理部门", "及时查处", "对举报人的信息予以保密"⟩
theorem rule_2f7b9219ebfa_34 (e) :
    evaluate check_2f7b9219ebfa_34 e = .opposed ↔ Violated check_2f7b9219ebfa_34 e :=
  conflict_iff _ _
example : tests check_2f7b9219ebfa_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第十条（节选）　燃气工程竣工后，建设单位应当按照国家有关规定组织验收，并报市、县（市、区）燃气行政主管部门备案；
条件下的两项义务
-/
def check_c436ee3d9097_10 : Branch := ⟨.dd, "燃气工程竣工后", "建设单位", "按照国家有关规定组织验收", "报市、县（市、区）燃气行政主管部门备案"⟩
theorem rule_c436ee3d9097_10 (e) :
    evaluate check_c436ee3d9097_10 e = .opposed ↔ Violated check_c436ee3d9097_10 e :=
  conflict_iff _ _
example : tests check_c436ee3d9097_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第四十四条（节选）　未经本人同意，不得将个人信息用于与物业服务与管理无关的事项。
分句条件禁止
-/
def check_b41c2e8766ba_44 : Branch := ⟨.b, "未经本人同意", "", "将个人信息用于与物业服务与管理无关的事项", ""⟩
theorem rule_b41c2e8766ba_44 (e) :
    evaluate check_b41c2e8766ba_44 e = .opposed ↔ Violated check_b41c2e8766ba_44 e :=
  conflict_iff _ _
example : tests check_b41c2e8766ba_44 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第十二条（节选）　承包农村土地按照生态林年度建设计划营造生态林的，市、县（市）、区人民政府应当给予造林补助；
分句条件义务
-/
def check_ffd240a1b87f_12 : Branch := ⟨.d, "承包农村土地按照生态林年度建设计划营造生态林的", "市、县（市）、区人民政府", "给予造林补助", ""⟩
theorem rule_ffd240a1b87f_12 (e) :
    evaluate check_ffd240a1b87f_12 e = .opposed ↔ Violated check_ffd240a1b87f_12 e :=
  conflict_iff _ _
example : tests check_ffd240a1b87f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第二十九条（节选）　确需拆除或者搬迁的，应当按照有关规定给予相应补偿。
分句条件义务
-/
def check_ffd240a1b87f_29 : Branch := ⟨.d, "确需拆除或者搬迁的", "", "按照有关规定给予相应补偿", ""⟩
theorem rule_ffd240a1b87f_29 (e) :
    evaluate check_ffd240a1b87f_29 e = .opposed ↔ Violated check_ffd240a1b87f_29 e :=
  conflict_iff _ _
example : tests check_ffd240a1b87f_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第十条（节选）　探矿权人勘查结束后，应当及时报告市和勘查项目所在地县（市）、区矿产资源主管部门，并按照有关规定向市矿产资源主管部门提供有关地质矿产资料。
条件下的两项义务
-/
def check_6360480652f7_10 : Branch := ⟨.dd, "探矿权人勘查结束后", "", "及时报告市和勘查项目所在地县（市）、区矿产资源主管部门", "按照有关规定向市矿产资源主管部门提供有关地质矿产资料"⟩
theorem rule_6360480652f7_10 (e) :
    evaluate check_6360480652f7_10 e = .opposed ↔ Violated check_6360480652f7_10 e :=
  conflict_iff _ _
example : tests check_6360480652f7_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第十六条（节选）　不能在上述期限内建设的，应当在期满前三十日内向矿产资源主管部门和有关部门说明原因，并办理缓建手续。
条件下的两项义务
-/
def check_6360480652f7_16 : Branch := ⟨.dd, "不能在上述期限内建设的", "", "在期满前三十日内向矿产资源主管部门和有关部门说明原因", "办理缓建手续"⟩
theorem rule_6360480652f7_16 (e) :
    evaluate check_6360480652f7_16 e = .opposed ↔ Violated check_6360480652f7_16 e :=
  conflict_iff _ _
example : tests check_6360480652f7_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第三十一条（节选）　造成损失的，应当及时采取必要的补救措施，并负责赔偿。
条件下的两项义务
-/
def check_6360480652f7_31 : Branch := ⟨.dd, "造成损失的", "", "及时采取必要的补救措施", "负责赔偿"⟩
theorem rule_6360480652f7_31 (e) :
    evaluate check_6360480652f7_31 e = .opposed ↔ Violated check_6360480652f7_31 e :=
  conflict_iff _ _
example : tests check_6360480652f7_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第三十条（节选）　急救医疗车辆在执行紧急任务时，应当按照规定使用警报器、标志灯具；
分句条件义务
-/
def check_1fed1a9eb02e_30 : Branch := ⟨.d, "急救医疗车辆在执行紧急任务时", "", "按照规定使用警报器、标志灯具", ""⟩
theorem rule_1fed1a9eb02e_30 (e) :
    evaluate check_1fed1a9eb02e_30 e = .opposed ↔ Violated check_1fed1a9eb02e_30 e :=
  conflict_iff _ _
example : tests check_1fed1a9eb02e_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第二十二条（节选）　直接取用地表水或地下水的，应当进行水资源论证。
分句条件义务
-/
def check_93431f97273a_22 : Branch := ⟨.d, "直接取用地表水或地下水的", "", "进行水资源论证", ""⟩
theorem rule_93431f97273a_22 (e) :
    evaluate check_93431f97273a_22 e = .opposed ↔ Violated check_93431f97273a_22 e :=
  conflict_iff _ _
example : tests check_93431f97273a_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第二十五条（节选）　不能全部直接回补地下的，应当按规定缴纳水资源费。
分句条件义务
-/
def check_93431f97273a_25 : Branch := ⟨.d, "不能全部直接回补地下的", "", "按规定缴纳水资源费", ""⟩
theorem rule_93431f97273a_25 (e) :
    evaluate check_93431f97273a_25 e = .opposed ↔ Violated check_93431f97273a_25 e :=
  conflict_iff _ _
example : tests check_93431f97273a_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第三十二条（节选）　建设单位为保证生产安全需要疏干排水的，应当编制疏干排水方案，并报节约用水管理机构备案。
条件下的两项义务
-/
def check_93431f97273a_32 : Branch := ⟨.dd, "建设单位为保证生产安全需要疏干排水的", "", "编制疏干排水方案", "报节约用水管理机构备案"⟩
theorem rule_93431f97273a_32 (e) :
    evaluate check_93431f97273a_32 e = .opposed ↔ Violated check_93431f97273a_32 e :=
  conflict_iff _ _
example : tests check_93431f97273a_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第二十一条（节选）　在郑韩故城遗址保护规划区域内从事考古调查、勘探及发掘的，考古发掘单位应当按照《中华人民共和国文物保护法》有关规定履行报批手续，并报新郑市文物行政部门备案。
条件下的两项义务
-/
def check_bfe2488d6c84_21 : Branch := ⟨.dd, "在郑韩故城遗址保护规划区域内从事考古调查、勘探及发掘的", "考古发掘单位", "按照《中华人民共和国文物保护法》有关规定履行报批手续", "报新郑市文物行政部门备案"⟩
theorem rule_bfe2488d6c84_21 (e) :
    evaluate check_bfe2488d6c84_21 e = .opposed ↔ Violated check_bfe2488d6c84_21 e :=
  conflict_iff _ _
example : tests check_bfe2488d6c84_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第十三条（节选）　有关机关或者单位在接到主管机关的通知后，应当认真负责地同申请集会、游行、示威的负责人进行协商，并在推迟日期的三日前将协商结果书面报告主管机关。
条件下的两项义务
-/
def check_7acf1d803c0b_13 : Branch := ⟨.dd, "有关机关或者单位在接到主管机关的通知后", "", "认真负责地同申请集会、游行、示威的负责人进行协商", "在推迟日期的三日前将协商结果书面报告主管机关"⟩
theorem rule_7acf1d803c0b_13 (e) :
    evaluate check_7acf1d803c0b_13 e = .opposed ↔ Violated check_7acf1d803c0b_13 e :=
  conflict_iff _ _
example : tests check_7acf1d803c0b_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第二十一条（节选）　任何单位和个人不得泄漏举报内容，不得打击报复举报人。
两项禁止
-/
def check_16219c7d61df_21 : Branch := ⟨.bb, "", "任何单位和个人", "泄漏举报内容", "打击报复举报人"⟩
theorem rule_16219c7d61df_21 (e) :
    evaluate check_16219c7d61df_21 e = .opposed ↔ Violated check_16219c7d61df_21 e :=
  conflict_iff _ _
example : tests check_16219c7d61df_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
