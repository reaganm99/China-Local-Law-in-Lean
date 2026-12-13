import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五十条（节选）　鼓励支持多元主体在主销市场和“一带一路”沿线等新兴市场布局公共海外仓，推进海外仓数字化、智能化、规模化发展。
地方行动与政策成效分开记录
-/
def check_fdb5285a6d90_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "支持多元主体在主销市场和“一带一路”沿线等新兴市场布局公共海外仓，推进海外仓数字化、智能化、规模化发展"⟩
theorem rule_fdb5285a6d90_50 (e : Evidence) (f : String → Fact) :
    ((review check_fdb5285a6d90_50 e).1 = .recorded ↔
      check_fdb5285a6d90_50.verbs ≠ [] ∧ e.scope check_fdb5285a6d90_50.context = .yes ∧
      e.sameSubject check_fdb5285a6d90_50.subject = .yes ∧
      ∀ v ∈ check_fdb5285a6d90_50.verbs, e.measure v check_fdb5285a6d90_50.subject = .yes) ∧
    review check_fdb5285a6d90_50 {e with outcome := f} = ((review check_fdb5285a6d90_50 e).1, f check_fdb5285a6d90_50.subject) :=
  ⟨recorded_iff check_fdb5285a6d90_50 e, outcome_independent check_fdb5285a6d90_50 e f⟩
example : tests check_fdb5285a6d90_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第十二条（节选）　鼓励在符合条件的水域、岛屿、核心商务区、枢纽港站、园区、景区、城市公园、学校、医疗卫生机构、体育场馆、高层建筑等区域和场所，依法建设低空飞行起降设施。
地方行动与政策成效分开记录
-/
def check_87fabaf35add_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "在符合条件的水域、岛屿、核心商务区、枢纽港站、园区、景区、城市公园、学校、医疗卫生机构、体育场馆、高层建筑等区域和场所，依法建设低空飞行起降设施"⟩
theorem rule_87fabaf35add_12 (e : Evidence) (f : String → Fact) :
    ((review check_87fabaf35add_12 e).1 = .recorded ↔
      check_87fabaf35add_12.verbs ≠ [] ∧ e.scope check_87fabaf35add_12.context = .yes ∧
      e.sameSubject check_87fabaf35add_12.subject = .yes ∧
      ∀ v ∈ check_87fabaf35add_12.verbs, e.measure v check_87fabaf35add_12.subject = .yes) ∧
    review check_87fabaf35add_12 {e with outcome := f} = ((review check_87fabaf35add_12 e).1, f check_87fabaf35add_12.subject) :=
  ⟨recorded_iff check_87fabaf35add_12 e, outcome_independent check_87fabaf35add_12 e f⟩
example : tests check_87fabaf35add_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第十六条（节选）　加强城市慢行系统规划和建设，合理布局公共自行车服务网点，方便公众换乘和使用。
地方行动与政策成效分开记录
-/
def check_2d1b19d5a5cd_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "城市慢行系统规划和建设，合理布局公共自行车服务网点，方便公众换乘和使用"⟩
theorem rule_2d1b19d5a5cd_16 (e : Evidence) (f : String → Fact) :
    ((review check_2d1b19d5a5cd_16 e).1 = .recorded ↔
      check_2d1b19d5a5cd_16.verbs ≠ [] ∧ e.scope check_2d1b19d5a5cd_16.context = .yes ∧
      e.sameSubject check_2d1b19d5a5cd_16.subject = .yes ∧
      ∀ v ∈ check_2d1b19d5a5cd_16.verbs, e.measure v check_2d1b19d5a5cd_16.subject = .yes) ∧
    review check_2d1b19d5a5cd_16 {e with outcome := f} = ((review check_2d1b19d5a5cd_16 e).1, f check_2d1b19d5a5cd_16.subject) :=
  ⟨recorded_iff check_2d1b19d5a5cd_16 e, outcome_independent check_2d1b19d5a5cd_16 e f⟩
example : tests check_2d1b19d5a5cd_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第八条（节选）　鼓励公路行业科学技术创新和先进技术应用，推动公路数字化建设，运用物联网、云计算、大数据等现代信息技术，提高公路出行引导、车路协同、安全监测和风险预警等服务水平。
地方行动与政策成效分开记录
-/
def check_583625fa1c80_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "公路行业科学技术创新和先进技术应用，推动公路数字化建设，运用物联网、云计算、大数据等现代信息技术，提高公路出行引导、车路协同、安全监测和风险预警等服务水平"⟩
theorem rule_583625fa1c80_8 (e : Evidence) (f : String → Fact) :
    ((review check_583625fa1c80_8 e).1 = .recorded ↔
      check_583625fa1c80_8.verbs ≠ [] ∧ e.scope check_583625fa1c80_8.context = .yes ∧
      e.sameSubject check_583625fa1c80_8.subject = .yes ∧
      ∀ v ∈ check_583625fa1c80_8.verbs, e.measure v check_583625fa1c80_8.subject = .yes) ∧
    review check_583625fa1c80_8 {e with outcome := f} = ((review check_583625fa1c80_8 e).1, f check_583625fa1c80_8.subject) :=
  ⟨recorded_iff check_583625fa1c80_8 e, outcome_independent check_583625fa1c80_8 e f⟩
example : tests check_583625fa1c80_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第四十条（节选）　建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，完善党建引领、自治法治德治智治融合、农村集体经济充分发展的现代乡村治理体系，构建共建共治共享的乡村社会治理新格局，建设充满活力、和谐有序的善治乡村。
地方行动与政策成效分开记录
-/
def check_11cef00b7965_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，完善党建引领、自治法治德治智治融合、农村集体经济充分发展的现代乡村治理体系，构建共建共治共享的乡村社会治理新格局，建设充满活力、和谐有序的善治乡村"⟩
theorem rule_11cef00b7965_40 (e : Evidence) (f : String → Fact) :
    ((review check_11cef00b7965_40 e).1 = .recorded ↔
      check_11cef00b7965_40.verbs ≠ [] ∧ e.scope check_11cef00b7965_40.context = .yes ∧
      e.sameSubject check_11cef00b7965_40.subject = .yes ∧
      ∀ v ∈ check_11cef00b7965_40.verbs, e.measure v check_11cef00b7965_40.subject = .yes) ∧
    review check_11cef00b7965_40 {e with outcome := f} = ((review check_11cef00b7965_40 e).1, f check_11cef00b7965_40.subject) :=
  ⟨recorded_iff check_11cef00b7965_40 e, outcome_independent check_11cef00b7965_40 e f⟩
example : tests check_11cef00b7965_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三十四条（节选）　支持有条件的镇卫生院和街道社区卫生服务中心利用现有人员、设施、技术等资源设置护理院，支持在社区依法开设护理站，为居家老年人提供医疗护理、康复指导等服务。
地方行动与政策成效分开记录
-/
def check_61d4f2868fa2_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "有条件的镇卫生院和街道社区卫生服务中心利用现有人员、设施、技术等资源设置护理院，支持在社区依法开设护理站，为居家老年人提供医疗护理、康复指导等服务"⟩
theorem rule_61d4f2868fa2_34 (e : Evidence) (f : String → Fact) :
    ((review check_61d4f2868fa2_34 e).1 = .recorded ↔
      check_61d4f2868fa2_34.verbs ≠ [] ∧ e.scope check_61d4f2868fa2_34.context = .yes ∧
      e.sameSubject check_61d4f2868fa2_34.subject = .yes ∧
      ∀ v ∈ check_61d4f2868fa2_34.verbs, e.measure v check_61d4f2868fa2_34.subject = .yes) ∧
    review check_61d4f2868fa2_34 {e with outcome := f} = ((review check_61d4f2868fa2_34 e).1, f check_61d4f2868fa2_34.subject) :=
  ⟨recorded_iff check_61d4f2868fa2_34 e, outcome_independent check_61d4f2868fa2_34 e f⟩
example : tests check_61d4f2868fa2_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第六条（节选）　市、不设区的市、区总工会设立工会劳动法律监督委员会；
地方行动与政策成效分开记录
-/
def check_1537a836cdbf_6 : Rule :=
  ⟨"市、不设区的市、区总工会", ["设立"], "工会劳动法律监督委员会"⟩
theorem rule_1537a836cdbf_6 (e : Evidence) (f : String → Fact) :
    ((review check_1537a836cdbf_6 e).1 = .recorded ↔
      check_1537a836cdbf_6.verbs ≠ [] ∧ e.scope check_1537a836cdbf_6.context = .yes ∧
      e.sameSubject check_1537a836cdbf_6.subject = .yes ∧
      ∀ v ∈ check_1537a836cdbf_6.verbs, e.measure v check_1537a836cdbf_6.subject = .yes) ∧
    review check_1537a836cdbf_6 {e with outcome := f} = ((review check_1537a836cdbf_6 e).1, f check_1537a836cdbf_6.subject) :=
  ⟨recorded_iff check_1537a836cdbf_6 e, outcome_independent check_1537a836cdbf_6 e f⟩
example : tests check_1537a836cdbf_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第八条（节选）　推行建设工程质量管理信息化，实行数据共享、智慧监管，提高建设工程质量管理现代化水平。
地方行动与政策成效分开记录
-/
def check_baea46f1855e_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "建设工程质量管理信息化，实行数据共享、智慧监管，提高建设工程质量管理现代化水平"⟩
theorem rule_baea46f1855e_8 (e : Evidence) (f : String → Fact) :
    ((review check_baea46f1855e_8 e).1 = .recorded ↔
      check_baea46f1855e_8.verbs ≠ [] ∧ e.scope check_baea46f1855e_8.context = .yes ∧
      e.sameSubject check_baea46f1855e_8.subject = .yes ∧
      ∀ v ∈ check_baea46f1855e_8.verbs, e.measure v check_baea46f1855e_8.subject = .yes) ∧
    review check_baea46f1855e_8 {e with outcome := f} = ((review check_baea46f1855e_8 e).1, f check_baea46f1855e_8.subject) :=
  ⟨recorded_iff check_baea46f1855e_8 e, outcome_independent check_baea46f1855e_8 e f⟩
example : tests check_baea46f1855e_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第十一条（节选）　支持企业、高等学校、科研机构参与建设有关平台，推动获取重大原创科技成果和自主知识产权。
地方行动与政策成效分开记录
-/
def check_0274cc242b2c_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业、高等学校、科研机构参与建设有关平台，推动获取重大原创科技成果和自主知识产权"⟩
theorem rule_0274cc242b2c_11 (e : Evidence) (f : String → Fact) :
    ((review check_0274cc242b2c_11 e).1 = .recorded ↔
      check_0274cc242b2c_11.verbs ≠ [] ∧ e.scope check_0274cc242b2c_11.context = .yes ∧
      e.sameSubject check_0274cc242b2c_11.subject = .yes ∧
      ∀ v ∈ check_0274cc242b2c_11.verbs, e.measure v check_0274cc242b2c_11.subject = .yes) ∧
    review check_0274cc242b2c_11 {e with outcome := f} = ((review check_0274cc242b2c_11 e).1, f check_0274cc242b2c_11.subject) :=
  ⟨recorded_iff check_0274cc242b2c_11 e, outcome_independent check_0274cc242b2c_11 e f⟩
example : tests check_0274cc242b2c_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第七条（节选）　鼓励在生态补偿工作中推行化肥农药减量增效、农田休耕、土壤改良等措施，实施秸秆禁烧，推动秸秆综合利用，提升生态保护成效。
地方行动与政策成效分开记录
-/
def check_1699a8a9a1bc_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "在生态补偿工作中推行化肥农药减量增效、农田休耕、土壤改良等措施，实施秸秆禁烧，推动秸秆综合利用，提升生态保护成效"⟩
theorem rule_1699a8a9a1bc_7 (e : Evidence) (f : String → Fact) :
    ((review check_1699a8a9a1bc_7 e).1 = .recorded ↔
      check_1699a8a9a1bc_7.verbs ≠ [] ∧ e.scope check_1699a8a9a1bc_7.context = .yes ∧
      e.sameSubject check_1699a8a9a1bc_7.subject = .yes ∧
      ∀ v ∈ check_1699a8a9a1bc_7.verbs, e.measure v check_1699a8a9a1bc_7.subject = .yes) ∧
    review check_1699a8a9a1bc_7 {e with outcome := f} = ((review check_1699a8a9a1bc_7 e).1, f check_1699a8a9a1bc_7.subject) :=
  ⟨recorded_iff check_1699a8a9a1bc_7 e, outcome_independent check_1699a8a9a1bc_7 e f⟩
example : tests check_1699a8a9a1bc_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第二十八条（节选）　鼓励社会医疗机构在业务收入中提取一定比例的教育培训经费。
地方行动与政策成效分开记录
-/
def check_ae5cdf40cfd9_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "社会医疗机构在业务收入中提取一定比例的教育培训经费"⟩
theorem rule_ae5cdf40cfd9_28 (e : Evidence) (f : String → Fact) :
    ((review check_ae5cdf40cfd9_28 e).1 = .recorded ↔
      check_ae5cdf40cfd9_28.verbs ≠ [] ∧ e.scope check_ae5cdf40cfd9_28.context = .yes ∧
      e.sameSubject check_ae5cdf40cfd9_28.subject = .yes ∧
      ∀ v ∈ check_ae5cdf40cfd9_28.verbs, e.measure v check_ae5cdf40cfd9_28.subject = .yes) ∧
    review check_ae5cdf40cfd9_28 {e with outcome := f} = ((review check_ae5cdf40cfd9_28 e).1, f check_ae5cdf40cfd9_28.subject) :=
  ⟨recorded_iff check_ae5cdf40cfd9_28 e, outcome_independent check_ae5cdf40cfd9_28 e f⟩
example : tests check_ae5cdf40cfd9_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第十四条（节选）　支持高等学校、科研院所、企业依法开展国际科技合作与交流，积极融入全球创新网络。
地方行动与政策成效分开记录
-/
def check_89eadd110cc4_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "高等学校、科研院所、企业依法开展国际科技合作与交流，积极融入全球创新网络"⟩
theorem rule_89eadd110cc4_14 (e : Evidence) (f : String → Fact) :
    ((review check_89eadd110cc4_14 e).1 = .recorded ↔
      check_89eadd110cc4_14.verbs ≠ [] ∧ e.scope check_89eadd110cc4_14.context = .yes ∧
      e.sameSubject check_89eadd110cc4_14.subject = .yes ∧
      ∀ v ∈ check_89eadd110cc4_14.verbs, e.measure v check_89eadd110cc4_14.subject = .yes) ∧
    review check_89eadd110cc4_14 {e with outcome := f} = ((review check_89eadd110cc4_14 e).1, f check_89eadd110cc4_14.subject) :=
  ⟨recorded_iff check_89eadd110cc4_14 e, outcome_independent check_89eadd110cc4_14 e f⟩
example : tests check_89eadd110cc4_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第二十条（节选）　市、县级市、区人民政府探索长三角区域科技成果转化合作模式，推动技术交易市场互联互通，推进科技成果跨区域转化。
地方行动与政策成效分开记录
-/
def check_89eadd110cc4_20 : Rule :=
  ⟨"市、县级市、区人民政府", ["探索"], "长三角区域科技成果转化合作模式，推动技术交易市场互联互通，推进科技成果跨区域转化"⟩
theorem rule_89eadd110cc4_20 (e : Evidence) (f : String → Fact) :
    ((review check_89eadd110cc4_20 e).1 = .recorded ↔
      check_89eadd110cc4_20.verbs ≠ [] ∧ e.scope check_89eadd110cc4_20.context = .yes ∧
      e.sameSubject check_89eadd110cc4_20.subject = .yes ∧
      ∀ v ∈ check_89eadd110cc4_20.verbs, e.measure v check_89eadd110cc4_20.subject = .yes) ∧
    review check_89eadd110cc4_20 {e with outcome := f} = ((review check_89eadd110cc4_20 e).1, f check_89eadd110cc4_20.subject) :=
  ⟨recorded_iff check_89eadd110cc4_20 e, outcome_independent check_89eadd110cc4_20 e f⟩
example : tests check_89eadd110cc4_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第四十四条（节选）　培育和支持国家、省产业创新中心、技术创新中心、制造业创新中心等技术创新与成果转化类科技创新基地建设，支持其开展共性关键技术和工程化技术研究，推动应用示范、成果转化及产业化，提升自主创新能力。
同一事项的两项地方行动记录
-/
def check_89eadd110cc4_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育", "支持"], "国家、省产业创新中心、技术创新中心、制造业创新中心等技术创新与成果转化类科技创新基地建设，支持其开展共性关键技术和工程化技术研究，推动应用示范、成果转化及产业化，提升自主创新能力"⟩
theorem rule_89eadd110cc4_44 (e : Evidence) (f : String → Fact) :
    ((review check_89eadd110cc4_44 e).1 = .recorded ↔
      check_89eadd110cc4_44.verbs ≠ [] ∧ e.scope check_89eadd110cc4_44.context = .yes ∧
      e.sameSubject check_89eadd110cc4_44.subject = .yes ∧
      ∀ v ∈ check_89eadd110cc4_44.verbs, e.measure v check_89eadd110cc4_44.subject = .yes) ∧
    review check_89eadd110cc4_44 {e with outcome := f} = ((review check_89eadd110cc4_44 e).1, f check_89eadd110cc4_44.subject) :=
  ⟨recorded_iff check_89eadd110cc4_44 e, outcome_independent check_89eadd110cc4_44 e f⟩
example : tests check_89eadd110cc4_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
