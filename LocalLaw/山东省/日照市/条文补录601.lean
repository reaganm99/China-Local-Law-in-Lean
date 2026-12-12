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

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第二十六条（节选）　能够在五个工作日内办理完毕的，应当办理完毕；
分句条件义务
-/
def check_7cec47f9997d_26 : Branch := ⟨.d, "能够在五个工作日内办理完毕的", "", "办理完毕", ""⟩
theorem rule_7cec47f9997d_26 (e) :
    evaluate check_7cec47f9997d_26 e = .opposed ↔ Violated check_7cec47f9997d_26 e :=
  conflict_iff _ _
example : tests check_7cec47f9997d_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第二十七条（节选）　县（区）人民政府在承办热线事项时，不得将县（区）人民政府工作部门职责范围内的热线事项交由乡镇人民政府、街道办事处承担。
分句条件禁止
-/
def check_7cec47f9997d_27 : Branch := ⟨.b, "县（区）人民政府在承办热线事项时", "", "将县（区）人民政府工作部门职责范围内的热线事项交由乡镇人民政府、街道办事处承担", ""⟩
theorem rule_7cec47f9997d_27 (e) :
    evaluate check_7cec47f9997d_27 e = .opposed ↔ Violated check_7cec47f9997d_27 e :=
  conflict_iff _ _
example : tests check_7cec47f9997d_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第十条（节选）　在全民健身周期间，市、县（区）人民政府体育主管部门应当集中组织开展全民健身宣传、展演、竞赛、咨询等主题活动；
分句条件义务
-/
def check_786d8fad970a_10 : Branch := ⟨.d, "在全民健身周期间", "市、县（区）人民政府体育主管部门", "集中组织开展全民健身宣传、展演、竞赛、咨询等主题活动", ""⟩
theorem rule_786d8fad970a_10 (e) :
    evaluate check_786d8fad970a_10 e = .opposed ↔ Violated check_786d8fad970a_10 e :=
  conflict_iff _ _
example : tests check_786d8fad970a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第十五条（节选）　学校应当按照规定开设体育课，不得占用或者变相占用体育课。
义务与禁止
-/
def check_786d8fad970a_15 : Branch := ⟨.db, "", "学校", "按照规定开设体育课", "占用或者变相占用体育课"⟩
theorem rule_786d8fad970a_15 (e) :
    evaluate check_786d8fad970a_15 e = .opposed ↔ Violated check_786d8fad970a_15 e :=
  conflict_iff _ _
example : tests check_786d8fad970a_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第二十条（节选）　任何单位或者个人不得改变住宅小区配套体育设施用途，不得缩小建设规模和降低用地指标。
两项禁止
-/
def check_786d8fad970a_20 : Branch := ⟨.bb, "", "任何单位或者个人", "改变住宅小区配套体育设施用途", "缩小建设规模和降低用地指标"⟩
theorem rule_786d8fad970a_20 (e) :
    evaluate check_786d8fad970a_20 e = .opposed ↔ Violated check_786d8fad970a_20 e :=
  conflict_iff _ _
example : tests check_786d8fad970a_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第二十三条（节选）　学校因特殊原因不能正常对外开放时，应当提前向社会发布公告。
分句条件义务
-/
def check_786d8fad970a_23 : Branch := ⟨.d, "学校因特殊原因不能正常对外开放时", "", "提前向社会发布公告", ""⟩
theorem rule_786d8fad970a_23 (e) :
    evaluate check_786d8fad970a_23 e = .opposed ↔ Violated check_786d8fad970a_23 e :=
  conflict_iff _ _
example : tests check_786d8fad970a_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第二十二条（节选）　任何单位和个人不得侵占公园用地，不得擅自改变用地性质。
两项禁止
-/
def check_d3134a3c0314_22 : Branch := ⟨.bb, "", "任何单位和个人", "侵占公园用地", "擅自改变用地性质"⟩
theorem rule_d3134a3c0314_22 (e) :
    evaluate check_d3134a3c0314_22 e = .opposed ↔ Violated check_d3134a3c0314_22 e :=
  conflict_iff _ _
example : tests check_d3134a3c0314_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第十三条（节选）　设置于建筑的二层以上的，应当设置电梯或无障碍坡道。
分句条件义务
-/
def check_3d1a6aedcaf1_13 : Branch := ⟨.d, "设置于建筑的二层以上的", "", "设置电梯或无障碍坡道", ""⟩
theorem rule_3d1a6aedcaf1_13 (e) :
    evaluate check_3d1a6aedcaf1_13 e = .opposed ↔ Violated check_3d1a6aedcaf1_13 e :=
  conflict_iff _ _
example : tests check_3d1a6aedcaf1_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第十八条（节选）　有关行政主管部门受理或者接到移交的投诉、举报后，应当依法及时处理和告知投诉人、举报人，并为投诉人、举报人保密。
条件下的两项义务
-/
def check_bae0ef3174bd_18 : Branch := ⟨.dd, "有关行政主管部门受理或者接到移交的投诉、举报后", "", "依法及时处理和告知投诉人、举报人", "为投诉人、举报人保密"⟩
theorem rule_bae0ef3174bd_18 (e) :
    evaluate check_bae0ef3174bd_18 e = .opposed ↔ Violated check_bae0ef3174bd_18 e :=
  conflict_iff _ _
example : tests check_bae0ef3174bd_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第十九条（节选）　发现不符合质量安全标准的，应当要求销售者立即停止销售，并向所在地县（区）人民政府农业农村等部门报告。
条件下的两项义务
-/
def check_c8919a5c769c_19 : Branch := ⟨.dd, "发现不符合质量安全标准的", "", "要求销售者立即停止销售", "向所在地县（区）人民政府农业农村等部门报告"⟩
theorem rule_c8919a5c769c_19 (e) :
    evaluate check_c8919a5c769c_19 e = .opposed ↔ Violated check_c8919a5c769c_19 e :=
  conflict_iff _ _
example : tests check_c8919a5c769c_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第二十六条（节选）　通过互联网等信息网络销售的，应当在产品介绍页面显著位置明示日照绿茶防伪溯源专用标识。
分句条件义务
-/
def check_c8919a5c769c_26 : Branch := ⟨.d, "通过互联网等信息网络销售的", "", "在产品介绍页面显著位置明示日照绿茶防伪溯源专用标识", ""⟩
theorem rule_c8919a5c769c_26 (e) :
    evaluate check_c8919a5c769c_26 e = .opposed ↔ Violated check_c8919a5c769c_26 e :=
  conflict_iff _ _
example : tests check_c8919a5c769c_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第十六条（节选）　建筑物改变使用功能需要改变停车位配建标准的，应当按照改变后对应的建设项目停车位配建标准，配建停车场或者增设停车位。
分句条件义务
-/
def check_59751a7ced43_16 : Branch := ⟨.d, "建筑物改变使用功能需要改变停车位配建标准的", "", "按照改变后对应的建设项目停车位配建标准，配建停车场或者增设停车位", ""⟩
theorem rule_59751a7ced43_16 (e) :
    evaluate check_59751a7ced43_16 e = .opposed ↔ Violated check_59751a7ced43_16 e :=
  conflict_iff _ _
example : tests check_59751a7ced43_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二十六条（节选）　实行市场调节价的，停车设施经营者应当依据经营成本和市场供求、竞争状况，遵循合法、公平和诚实信用的原则自主制定。
分句条件义务
-/
def check_59751a7ced43_26 : Branch := ⟨.d, "实行市场调节价的", "停车设施经营者", "依据经营成本和市场供求、竞争状况，遵循合法、公平和诚实信用的原则自主制定", ""⟩
theorem rule_59751a7ced43_26 (e) :
    evaluate check_59751a7ced43_26 e = .opposed ↔ Violated check_59751a7ced43_26 e :=
  conflict_iff _ _
example : tests check_59751a7ced43_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第三十六条（节选）　任何单位和个人不得擅自占用公共场地设置停车设施，不得占用公共停车场或者道路停车泊位从事经营活动。
两项禁止
-/
def check_59751a7ced43_36 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用公共场地设置停车设施", "占用公共停车场或者道路停车泊位从事经营活动"⟩
theorem rule_59751a7ced43_36 (e) :
    evaluate check_59751a7ced43_36 e = .opposed ↔ Violated check_59751a7ced43_36 e :=
  conflict_iff _ _
example : tests check_59751a7ced43_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第八条（节选）　有关部门在编制海洋产业发展规划、养殖水域滩涂规划以及依法审核海洋牧场、海上风电、海上休闲活动等项目的海域使用申请时，应当考虑海上交通安全的需要，并征求同级自然资源和规划部门、交通运输部门、海事管理机构的意见。
条件下的两项义务
-/
def check_7d936bc43c44_8 : Branch := ⟨.dd, "有关部门在编制海洋产业发展规划、养殖水域滩涂规划以及依法审核海洋牧场、海上风电、海上休闲活动等项目的海域使用申请时", "", "考虑海上交通安全的需要", "征求同级自然资源和规划部门、交通运输部门、海事管理机构的意见"⟩
theorem rule_7d936bc43c44_8 (e) :
    evaluate check_7d936bc43c44_8 e = .opposed ↔ Violated check_7d936bc43c44_8 e :=
  conflict_iff _ _
example : tests check_7d936bc43c44_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第三十条（节选）　海上休闲活动经营者应当依法选择符合安全运营标准的海上休闲活动项目，不得将海上休闲活动项目、场所发包或者出租给不具备安全生产条件和相应资质的单位、个人。
义务与禁止
-/
def check_7d936bc43c44_30 : Branch := ⟨.db, "", "海上休闲活动经营者", "依法选择符合安全运营标准的海上休闲活动项目", "将海上休闲活动项目、场所发包或者出租给不具备安全生产条件和相应资质的单位、个人"⟩
theorem rule_7d936bc43c44_30 (e) :
    evaluate check_7d936bc43c44_30 e = .opposed ↔ Violated check_7d936bc43c44_30 e :=
  conflict_iff _ _
example : tests check_7d936bc43c44_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第十九条（节选）　在海洋牧场海域内从事观光、垂钓、娱乐、科普展示等休闲活动的，应当按照规定配备船舶、船员、码头，并采取有效措施保障临时登乘人员安全。
条件下的两项义务
-/
def check_8be92b1744b7_19 : Branch := ⟨.dd, "在海洋牧场海域内从事观光、垂钓、娱乐、科普展示等休闲活动的", "", "按照规定配备船舶、船员、码头", "采取有效措施保障临时登乘人员安全"⟩
theorem rule_8be92b1744b7_19 (e) :
    evaluate check_8be92b1744b7_19 e = .opposed ↔ Violated check_8be92b1744b7_19 e :=
  conflict_iff _ _
example : tests check_8be92b1744b7_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第二十三条（节选）　建设单位已经注销的，前期物业服务人应当报告业主入住情况，并提供有关资料。
条件下的两项义务
-/
def check_72c390d7a7aa_23 : Branch := ⟨.dd, "建设单位已经注销的", "前期物业服务人", "报告业主入住情况", "提供有关资料"⟩
theorem rule_72c390d7a7aa_23 (e) :
    evaluate check_72c390d7a7aa_23 e = .opposed ↔ Violated check_72c390d7a7aa_23 e :=
  conflict_iff _ _
example : tests check_72c390d7a7aa_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第六十一条（节选）　业主长期空置物业的，应当告知物业服务人，并与物业服务人就紧急情况处置等事项签订协议。
条件下的两项义务
-/
def check_72c390d7a7aa_61 : Branch := ⟨.dd, "业主长期空置物业的", "", "告知物业服务人", "与物业服务人就紧急情况处置等事项签订协议"⟩
theorem rule_72c390d7a7aa_61 (e) :
    evaluate check_72c390d7a7aa_61 e = .opposed ↔ Violated check_72c390d7a7aa_61 e :=
  conflict_iff _ _
example : tests check_72c390d7a7aa_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第六十二条（节选）　业主、物业使用人在住宅装饰装修工程开工前，应当告知物业服务人；
分句条件义务
-/
def check_72c390d7a7aa_62 : Branch := ⟨.d, "业主、物业使用人在住宅装饰装修工程开工前", "", "告知物业服务人", ""⟩
theorem rule_72c390d7a7aa_62 (e) :
    evaluate check_72c390d7a7aa_62 e = .opposed ↔ Violated check_72c390d7a7aa_62 e :=
  conflict_iff _ _
example : tests check_72c390d7a7aa_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第六十三条（节选）　业主、物业使用人进行涉及高空作业、有限空间作业、明火作业等特种作业活动的，应当提前告知物业服务人，并提供相关特种作业证件和批准文书。
条件下的两项义务
-/
def check_72c390d7a7aa_63 : Branch := ⟨.dd, "业主、物业使用人进行涉及高空作业、有限空间作业、明火作业等特种作业活动的", "", "提前告知物业服务人", "提供相关特种作业证件和批准文书"⟩
theorem rule_72c390d7a7aa_63 (e) :
    evaluate check_72c390d7a7aa_63 e = .opposed ↔ Violated check_72c390d7a7aa_63 e :=
  conflict_iff _ _
example : tests check_72c390d7a7aa_63 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第十条（节选）　任何单位和个人不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾，不得将园林绿化垃圾、建筑垃圾、工业固体废物、农业固体废物等与生活垃圾混合投放。
两项禁止
-/
def check_39147acbc030_10 : Branch := ⟨.bb, "", "任何单位和个人", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾", "将园林绿化垃圾、建筑垃圾、工业固体废物、农业固体废物等与生活垃圾混合投放"⟩
theorem rule_39147acbc030_10 (e) :
    evaluate check_39147acbc030_10 e = .opposed ↔ Violated check_39147acbc030_10 e :=
  conflict_iff _ _
example : tests check_39147acbc030_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第十五条（节选）　拒不改正的，管理责任人应当向县（区）人民政府城市管理主管部门报告。
分句条件义务
-/
def check_39147acbc030_15 : Branch := ⟨.d, "拒不改正的", "管理责任人", "向县（区）人民政府城市管理主管部门报告", ""⟩
theorem rule_39147acbc030_15 (e) :
    evaluate check_39147acbc030_15 e = .opposed ↔ Violated check_39147acbc030_15 e :=
  conflict_iff _ _
example : tests check_39147acbc030_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第十七条（节选）　拒不改正的，投放管理责任人应当向县（区）人民政府城市管理主管部门报告。
分句条件义务
-/
def check_39147acbc030_17 : Branch := ⟨.d, "拒不改正的", "投放管理责任人", "向县（区）人民政府城市管理主管部门报告", ""⟩
theorem rule_39147acbc030_17 (e) :
    evaluate check_39147acbc030_17 e = .opposed ↔ Violated check_39147acbc030_17 e :=
  conflict_iff _ _
example : tests check_39147acbc030_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二十二条（节选）　市、县（区）人民政府公安机关在划定、调整危险化学品运输车辆通行区域或者指定剧毒化学品运输车辆线路时，应当避开饮用水水源保护区；
分句条件义务
-/
def check_bf14dc861168_22 : Branch := ⟨.d, "市、县（区）人民政府公安机关在划定、调整危险化学品运输车辆通行区域或者指定剧毒化学品运输车辆线路时", "", "避开饮用水水源保护区", ""⟩
theorem rule_bf14dc861168_22 (e) :
    evaluate check_bf14dc861168_22 e = .opposed ↔ Violated check_bf14dc861168_22 e :=
  conflict_iff _ _
example : tests check_bf14dc861168_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二十九条（节选）　饮用水水源受到污染可能威胁供水安全的，市人民政府生态环境部门应当责令有关企事业单位和其他生产经营者采取停止排放水污染物等措施，并通报饮用水供水单位和住房城乡建设、城市管理、疾病预防控制、水利等部门。
条件下的两项义务
-/
def check_bf14dc861168_29 : Branch := ⟨.dd, "饮用水水源受到污染可能威胁供水安全的", "市人民政府生态环境部门", "责令有关企事业单位和其他生产经营者采取停止排放水污染物等措施", "通报饮用水供水单位和住房城乡建设、城市管理、疾病预防控制、水利等部门"⟩
theorem rule_bf14dc861168_29 (e) :
    evaluate check_bf14dc861168_29 e = .opposed ↔ Violated check_bf14dc861168_29 e :=
  conflict_iff _ _
example : tests check_bf14dc861168_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
