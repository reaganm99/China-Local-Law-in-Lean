import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第二条（节选）　市人民政府设立宁波保税区管理委员会（以下简称保税区管委会），作为其派出机构，管理保税区的行政事务。
地方行动与政策成效分开记录
-/
def check_c92b2b524862_2 : Rule :=
  ⟨"市人民政府", ["设立"], "宁波保税区管理委员会（以下简称保税区管委会），作为其派出机构，管理保税区的行政事务"⟩
theorem rule_c92b2b524862_2 (e : Evidence) (f : String → Fact) :
    ((review check_c92b2b524862_2 e).1 = .recorded ↔
      check_c92b2b524862_2.verbs ≠ [] ∧ e.scope check_c92b2b524862_2.context = .yes ∧
      e.sameSubject check_c92b2b524862_2.subject = .yes ∧
      ∀ v ∈ check_c92b2b524862_2.verbs, e.measure v check_c92b2b524862_2.subject = .yes) ∧
    review check_c92b2b524862_2 {e with outcome := f} = ((review check_c92b2b524862_2 e).1, f check_c92b2b524862_2.subject) :=
  ⟨recorded_iff check_c92b2b524862_2 e, outcome_independent check_c92b2b524862_2 e f⟩
example : tests check_c92b2b524862_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第十条（节选）　高新区重点发展研发设计、软件与服务外包等高新技术服务业和新能源与节能、半导体与光电、新材料等高新技术制造业，以及其他智力密集型产业和新兴产业。
地方行动与政策成效分开记录
-/
def check_97021d2cfcef_10 : Rule :=
  ⟨"高新区重点", ["发展"], "研发设计、软件与服务外包等高新技术服务业和新能源与节能、半导体与光电、新材料等高新技术制造业，以及其他智力密集型产业和新兴产业"⟩
theorem rule_97021d2cfcef_10 (e : Evidence) (f : String → Fact) :
    ((review check_97021d2cfcef_10 e).1 = .recorded ↔
      check_97021d2cfcef_10.verbs ≠ [] ∧ e.scope check_97021d2cfcef_10.context = .yes ∧
      e.sameSubject check_97021d2cfcef_10.subject = .yes ∧
      ∀ v ∈ check_97021d2cfcef_10.verbs, e.measure v check_97021d2cfcef_10.subject = .yes) ∧
    review check_97021d2cfcef_10 {e with outcome := f} = ((review check_97021d2cfcef_10 e).1, f check_97021d2cfcef_10.subject) :=
  ⟨recorded_iff check_97021d2cfcef_10 e, outcome_independent check_97021d2cfcef_10 e f⟩
example : tests check_97021d2cfcef_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第十九条（节选）　鼓励和支持高等院校、科研机构、企业研发中心、科技和人才中介服务等机构入驻高新区；
同一事项的两项地方行动记录
-/
def check_97021d2cfcef_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "高等院校、科研机构、企业研发中心、科技和人才中介服务等机构入驻高新区"⟩
theorem rule_97021d2cfcef_19 (e : Evidence) (f : String → Fact) :
    ((review check_97021d2cfcef_19 e).1 = .recorded ↔
      check_97021d2cfcef_19.verbs ≠ [] ∧ e.scope check_97021d2cfcef_19.context = .yes ∧
      e.sameSubject check_97021d2cfcef_19.subject = .yes ∧
      ∀ v ∈ check_97021d2cfcef_19.verbs, e.measure v check_97021d2cfcef_19.subject = .yes) ∧
    review check_97021d2cfcef_19 {e with outcome := f} = ((review check_97021d2cfcef_19 e).1, f check_97021d2cfcef_19.subject) :=
  ⟨recorded_iff check_97021d2cfcef_19 e, outcome_independent check_97021d2cfcef_19 e f⟩
example : tests check_97021d2cfcef_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第六条（节选）　开发区设立宁波大榭开发区管理委员会（以下简称开发区管委会），代表市人民政府行使管理职权。
地方行动与政策成效分开记录
-/
def check_aaf19dfc6b17_6 : Rule :=
  ⟨"开发区", ["设立"], "宁波大榭开发区管理委员会（以下简称开发区管委会），代表市人民政府行使管理职权"⟩
theorem rule_aaf19dfc6b17_6 (e : Evidence) (f : String → Fact) :
    ((review check_aaf19dfc6b17_6 e).1 = .recorded ↔
      check_aaf19dfc6b17_6.verbs ≠ [] ∧ e.scope check_aaf19dfc6b17_6.context = .yes ∧
      e.sameSubject check_aaf19dfc6b17_6.subject = .yes ∧
      ∀ v ∈ check_aaf19dfc6b17_6.verbs, e.measure v check_aaf19dfc6b17_6.subject = .yes) ∧
    review check_aaf19dfc6b17_6 {e with outcome := f} = ((review check_aaf19dfc6b17_6 e).1, f check_aaf19dfc6b17_6.subject) :=
  ⟨recorded_iff check_aaf19dfc6b17_6 e, outcome_independent check_aaf19dfc6b17_6 e f⟩
example : tests check_aaf19dfc6b17_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第四条（节选）　鼓励企业对积极探索、研究、开发技术秘密以及在技术秘密保护工作中表现优异的员工给予奖励或者合理的报酬。
地方行动与政策成效分开记录
-/
def check_5bdcca577067_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "企业对积极探索、研究、开发技术秘密以及在技术秘密保护工作中表现优异的员工给予奖励或者合理的报酬"⟩
theorem rule_5bdcca577067_4 (e : Evidence) (f : String → Fact) :
    ((review check_5bdcca577067_4 e).1 = .recorded ↔
      check_5bdcca577067_4.verbs ≠ [] ∧ e.scope check_5bdcca577067_4.context = .yes ∧
      e.sameSubject check_5bdcca577067_4.subject = .yes ∧
      ∀ v ∈ check_5bdcca577067_4.verbs, e.measure v check_5bdcca577067_4.subject = .yes) ∧
    review check_5bdcca577067_4 {e with outcome := f} = ((review check_5bdcca577067_4 e).1, f check_5bdcca577067_4.subject) :=
  ⟨recorded_iff check_5bdcca577067_4 e, outcome_independent check_5bdcca577067_4 e f⟩
example : tests check_5bdcca577067_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第八十五条（节选）　区（县、市）物业主管部门、镇（乡）人民政府、街道办事处探索建立住宅小区物业管理星级评定、奖励基金、以奖代补等机制，鼓励和支持业主委员会、物业服务企业创新物业管理方式，提高物业服务水平。
地方行动与政策成效分开记录
-/
def check_b4d71d310d83_85 : Rule :=
  ⟨"区（县、市）物业主管部门、镇（乡）人民政府、街道办事处", ["探索"], "建立住宅小区物业管理星级评定、奖励基金、以奖代补等机制，鼓励和支持业主委员会、物业服务企业创新物业管理方式，提高物业服务水平"⟩
theorem rule_b4d71d310d83_85 (e : Evidence) (f : String → Fact) :
    ((review check_b4d71d310d83_85 e).1 = .recorded ↔
      check_b4d71d310d83_85.verbs ≠ [] ∧ e.scope check_b4d71d310d83_85.context = .yes ∧
      e.sameSubject check_b4d71d310d83_85.subject = .yes ∧
      ∀ v ∈ check_b4d71d310d83_85.verbs, e.measure v check_b4d71d310d83_85.subject = .yes) ∧
    review check_b4d71d310d83_85 {e with outcome := f} = ((review check_b4d71d310d83_85 e).1, f check_b4d71d310d83_85.subject) :=
  ⟨recorded_iff check_b4d71d310d83_85 e, outcome_independent check_b4d71d310d83_85 e f⟩
example : tests check_b4d71d310d83_85 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第六条（节选）　市人民政府设立城市更新专家委员会（以下简称专家委员会），为编制、实施城市更新专项规划、片区策划和项目实施方案等工作提供咨询意见。
地方行动与政策成效分开记录
-/
def check_f29068d5e79f_6 : Rule :=
  ⟨"市人民政府", ["设立"], "城市更新专家委员会（以下简称专家委员会），为编制、实施城市更新专项规划、片区策划和项目实施方案等工作提供咨询意见"⟩
theorem rule_f29068d5e79f_6 (e : Evidence) (f : String → Fact) :
    ((review check_f29068d5e79f_6 e).1 = .recorded ↔
      check_f29068d5e79f_6.verbs ≠ [] ∧ e.scope check_f29068d5e79f_6.context = .yes ∧
      e.sameSubject check_f29068d5e79f_6.subject = .yes ∧
      ∀ v ∈ check_f29068d5e79f_6.verbs, e.measure v check_f29068d5e79f_6.subject = .yes) ∧
    review check_f29068d5e79f_6 {e with outcome := f} = ((review check_f29068d5e79f_6 e).1, f check_f29068d5e79f_6.subject) :=
  ⟨recorded_iff check_f29068d5e79f_6 e, outcome_independent check_f29068d5e79f_6 e f⟩
example : tests check_f29068d5e79f_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第二十七条（节选）　鼓励医疗机构和社会力量依法开设护理站等专业机构，为居家老年人提供医疗护理、康复指导等服务。
地方行动与政策成效分开记录
-/
def check_ee6df81f37b6_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "医疗机构和社会力量依法开设护理站等专业机构，为居家老年人提供医疗护理、康复指导等服务"⟩
theorem rule_ee6df81f37b6_27 (e : Evidence) (f : String → Fact) :
    ((review check_ee6df81f37b6_27 e).1 = .recorded ↔
      check_ee6df81f37b6_27.verbs ≠ [] ∧ e.scope check_ee6df81f37b6_27.context = .yes ∧
      e.sameSubject check_ee6df81f37b6_27.subject = .yes ∧
      ∀ v ∈ check_ee6df81f37b6_27.verbs, e.measure v check_ee6df81f37b6_27.subject = .yes) ∧
    review check_ee6df81f37b6_27 {e with outcome := f} = ((review check_ee6df81f37b6_27 e).1, f check_ee6df81f37b6_27.subject) :=
  ⟨recorded_iff check_ee6df81f37b6_27 e, outcome_independent check_ee6df81f37b6_27 e f⟩
example : tests check_ee6df81f37b6_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第四十五条（节选）　鼓励区（县、市）人民政府围绕区域产业发展需求，开展创新区（县、市）建设，优化创新创业生态，集聚创新创业资源，通过打造科创街区、科创走廊、创业园区等创新高地，促进区域经济转型升级和高质量发展，并采取跨区域建设科创飞地等方式，辐射提升所在县域以及周边区域创新能力。
地方行动与政策成效分开记录
-/
def check_934c12544aa9_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "区（县、市）人民政府围绕区域产业发展需求，开展创新区（县、市）建设，优化创新创业生态，集聚创新创业资源，通过打造科创街区、科创走廊、创业园区等创新高地，促进区域经济转型升级和高质量发展，并采取跨区域建设科创飞地等方式，辐射提升所在县域以及周边区域创新能力"⟩
theorem rule_934c12544aa9_45 (e : Evidence) (f : String → Fact) :
    ((review check_934c12544aa9_45 e).1 = .recorded ↔
      check_934c12544aa9_45.verbs ≠ [] ∧ e.scope check_934c12544aa9_45.context = .yes ∧
      e.sameSubject check_934c12544aa9_45.subject = .yes ∧
      ∀ v ∈ check_934c12544aa9_45.verbs, e.measure v check_934c12544aa9_45.subject = .yes) ∧
    review check_934c12544aa9_45 {e with outcome := f} = ((review check_934c12544aa9_45 e).1, f check_934c12544aa9_45.subject) :=
  ⟨recorded_iff check_934c12544aa9_45 e, outcome_independent check_934c12544aa9_45 e f⟩
example : tests check_934c12544aa9_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第八条（节选）　鼓励职业院校与农业企业和装备制造、港口物流等特色优势行业企业开展技术培训、科技推广、创新平台建设等方面合作，推进农业产业化发展和传统产业转型升级。
地方行动与政策成效分开记录
-/
def check_e16403980e23_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "职业院校与农业企业和装备制造、港口物流等特色优势行业企业开展技术培训、科技推广、创新平台建设等方面合作，推进农业产业化发展和传统产业转型升级"⟩
theorem rule_e16403980e23_8 (e : Evidence) (f : String → Fact) :
    ((review check_e16403980e23_8 e).1 = .recorded ↔
      check_e16403980e23_8.verbs ≠ [] ∧ e.scope check_e16403980e23_8.context = .yes ∧
      e.sameSubject check_e16403980e23_8.subject = .yes ∧
      ∀ v ∈ check_e16403980e23_8.verbs, e.measure v check_e16403980e23_8.subject = .yes) ∧
    review check_e16403980e23_8 {e with outcome := f} = ((review check_e16403980e23_8 e).1, f check_e16403980e23_8.subject) :=
  ⟨recorded_iff check_e16403980e23_8 e, outcome_independent check_e16403980e23_8 e f⟩
example : tests check_e16403980e23_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第三十二条（节选）　鼓励和支持开发应用太阳能、风能、地热能、生物质能、潮汐能等新能源和可再生能源。
同一事项的两项地方行动记录
-/
def check_1787aa1f89ec_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "开发应用太阳能、风能、地热能、生物质能、潮汐能等新能源和可再生能源"⟩
theorem rule_1787aa1f89ec_32 (e : Evidence) (f : String → Fact) :
    ((review check_1787aa1f89ec_32 e).1 = .recorded ↔
      check_1787aa1f89ec_32.verbs ≠ [] ∧ e.scope check_1787aa1f89ec_32.context = .yes ∧
      e.sameSubject check_1787aa1f89ec_32.subject = .yes ∧
      ∀ v ∈ check_1787aa1f89ec_32.verbs, e.measure v check_1787aa1f89ec_32.subject = .yes) ∧
    review check_1787aa1f89ec_32 {e with outcome := f} = ((review check_1787aa1f89ec_32 e).1, f check_1787aa1f89ec_32.subject) :=
  ⟨recorded_iff check_1787aa1f89ec_32 e, outcome_independent check_1787aa1f89ec_32 e f⟩
example : tests check_1787aa1f89ec_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第十九条（节选）　新区鼓励引导各类社会资本参与开发建设，建立新型的多元化、可持续的投融资体制。
地方行动与政策成效分开记录
-/
def check_434b2668630b_19 : Rule :=
  ⟨"新区", ["鼓励"], "引导各类社会资本参与开发建设，建立新型的多元化、可持续的投融资体制"⟩
theorem rule_434b2668630b_19 (e : Evidence) (f : String → Fact) :
    ((review check_434b2668630b_19 e).1 = .recorded ↔
      check_434b2668630b_19.verbs ≠ [] ∧ e.scope check_434b2668630b_19.context = .yes ∧
      e.sameSubject check_434b2668630b_19.subject = .yes ∧
      ∀ v ∈ check_434b2668630b_19.verbs, e.measure v check_434b2668630b_19.subject = .yes) ∧
    review check_434b2668630b_19 {e with outcome := f} = ((review check_434b2668630b_19 e).1, f check_434b2668630b_19.subject) :=
  ⟨recorded_iff check_434b2668630b_19 e, outcome_independent check_434b2668630b_19 e f⟩
example : tests check_434b2668630b_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
