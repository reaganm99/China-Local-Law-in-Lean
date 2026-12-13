import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第八条（节选）　自贸试验区建立鼓励改革创新的容错纠错机制。
工作措施与目标分列核对
-/
def check_91637a509686_8 : Rule :=
  ⟨"自贸试验区", ["建立"], "鼓励改革创新的容错纠错机制"⟩
theorem rule_91637a509686_8 (e : Evidence) (f : String → Fact) :
    ((review check_91637a509686_8 e).1 = .recorded ↔
      check_91637a509686_8.verbs ≠ [] ∧ e.scope check_91637a509686_8.context = .yes ∧
      e.sameSubject check_91637a509686_8.subject = .yes ∧
      ∀ v ∈ check_91637a509686_8.verbs, e.measure v check_91637a509686_8.subject = .yes) ∧
    review check_91637a509686_8 {e with outcome := f} = ((review check_91637a509686_8 e).1, f check_91637a509686_8.subject) :=
  ⟨recorded_iff check_91637a509686_8 e, outcome_independent check_91637a509686_8 e f⟩
example : tests check_91637a509686_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第二十四条（节选）　鼓励企业、事业单位、社会团体和专利工作者与国（境）外有关组织或者个人在专利的创造、运用、保护和管理等方面依法开展合作与交流，支持引进国（境）外专利工作高层次人才。
工作措施与目标分列核对
-/
def check_8db0bf5a8a17_24 : Rule :=
  ⟨"", ["鼓励"], "企业、事业单位、社会团体和专利工作者与国（境）外有关组织或者个人在专利的创造、运用、保护和管理等方面依法开展合作与交流，支持引进国（境）外专利工作高层次人才"⟩
theorem rule_8db0bf5a8a17_24 (e : Evidence) (f : String → Fact) :
    ((review check_8db0bf5a8a17_24 e).1 = .recorded ↔
      check_8db0bf5a8a17_24.verbs ≠ [] ∧ e.scope check_8db0bf5a8a17_24.context = .yes ∧
      e.sameSubject check_8db0bf5a8a17_24.subject = .yes ∧
      ∀ v ∈ check_8db0bf5a8a17_24.verbs, e.measure v check_8db0bf5a8a17_24.subject = .yes) ∧
    review check_8db0bf5a8a17_24 {e with outcome := f} = ((review check_8db0bf5a8a17_24 e).1, f check_8db0bf5a8a17_24.subject) :=
  ⟨recorded_iff check_8db0bf5a8a17_24 e, outcome_independent check_8db0bf5a8a17_24 e f⟩
example : tests check_8db0bf5a8a17_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第二十条（节选）　鼓励保险机构建立符合中小企业发展特点的保险服务体系，开展贷款保证保险、保单质押贷款、信用保险项下融资业务等更灵活的贷款保证保险业务，为中小企业融资提供增信支持。
工作措施与目标分列核对
-/
def check_4c7f832d92d2_20 : Rule :=
  ⟨"", ["鼓励"], "保险机构建立符合中小企业发展特点的保险服务体系，开展贷款保证保险、保单质押贷款、信用保险项下融资业务等更灵活的贷款保证保险业务，为中小企业融资提供增信支持"⟩
theorem rule_4c7f832d92d2_20 (e : Evidence) (f : String → Fact) :
    ((review check_4c7f832d92d2_20 e).1 = .recorded ↔
      check_4c7f832d92d2_20.verbs ≠ [] ∧ e.scope check_4c7f832d92d2_20.context = .yes ∧
      e.sameSubject check_4c7f832d92d2_20.subject = .yes ∧
      ∀ v ∈ check_4c7f832d92d2_20.verbs, e.measure v check_4c7f832d92d2_20.subject = .yes) ∧
    review check_4c7f832d92d2_20 {e with outcome := f} = ((review check_4c7f832d92d2_20 e).1, f check_4c7f832d92d2_20.subject) :=
  ⟨recorded_iff check_4c7f832d92d2_20 e, outcome_independent check_4c7f832d92d2_20 e f⟩
example : tests check_4c7f832d92d2_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第三十条（节选）　鼓励和支持大型企业与中小企业以市场配置资源为基础，建立稳定的原材料供应、生产、销售、服务外包、技术开发和技术改造等方面的协作关系，引导中小企业与大型企业协作配套与协同创新，促进中小企业的产品和服务进入大型企业产业链、供应链。
两项措施逐项核对
-/
def check_4c7f832d92d2_30 : Rule :=
  ⟨"", ["鼓励", "支持"], "大型企业与中小企业以市场配置资源为基础，建立稳定的原材料供应、生产、销售、服务外包、技术开发和技术改造等方面的协作关系，引导中小企业与大型企业协作配套与协同创新，促进中小企业的产品和服务进入大型企业产业链、供应链"⟩
theorem rule_4c7f832d92d2_30 (e : Evidence) (f : String → Fact) :
    ((review check_4c7f832d92d2_30 e).1 = .recorded ↔
      check_4c7f832d92d2_30.verbs ≠ [] ∧ e.scope check_4c7f832d92d2_30.context = .yes ∧
      e.sameSubject check_4c7f832d92d2_30.subject = .yes ∧
      ∀ v ∈ check_4c7f832d92d2_30.verbs, e.measure v check_4c7f832d92d2_30.subject = .yes) ∧
    review check_4c7f832d92d2_30 {e with outcome := f} = ((review check_4c7f832d92d2_30 e).1, f check_4c7f832d92d2_30.subject) :=
  ⟨recorded_iff check_4c7f832d92d2_30 e, outcome_independent check_4c7f832d92d2_30 e f⟩
example : tests check_4c7f832d92d2_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第十一条（节选）　省人大常委会支持省人民政府、省高级人民法院和省人民检察院以多种形式加强与省人大代表的联系。
工作措施与目标分列核对
-/
def check_801d57c97d13_11 : Rule :=
  ⟨"省人大常委会", ["支持"], "省人民政府、省高级人民法院和省人民检察院以多种形式加强与省人大代表的联系"⟩
theorem rule_801d57c97d13_11 (e : Evidence) (f : String → Fact) :
    ((review check_801d57c97d13_11 e).1 = .recorded ↔
      check_801d57c97d13_11.verbs ≠ [] ∧ e.scope check_801d57c97d13_11.context = .yes ∧
      e.sameSubject check_801d57c97d13_11.subject = .yes ∧
      ∀ v ∈ check_801d57c97d13_11.verbs, e.measure v check_801d57c97d13_11.subject = .yes) ∧
    review check_801d57c97d13_11 {e with outcome := f} = ((review check_801d57c97d13_11 e).1, f check_801d57c97d13_11.subject) :=
  ⟨recorded_iff check_801d57c97d13_11 e, outcome_independent check_801d57c97d13_11 e f⟩
example : tests check_801d57c97d13_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第十二条（节选）　省人大常委会支持州（市）、县（市、区）人大常委会采取多种形式加强与本选举单位选出的省人大代表的联系。
工作措施与目标分列核对
-/
def check_801d57c97d13_12 : Rule :=
  ⟨"省人大常委会", ["支持"], "州（市）、县（市、区）人大常委会采取多种形式加强与本选举单位选出的省人大代表的联系"⟩
theorem rule_801d57c97d13_12 (e : Evidence) (f : String → Fact) :
    ((review check_801d57c97d13_12 e).1 = .recorded ↔
      check_801d57c97d13_12.verbs ≠ [] ∧ e.scope check_801d57c97d13_12.context = .yes ∧
      e.sameSubject check_801d57c97d13_12.subject = .yes ∧
      ∀ v ∈ check_801d57c97d13_12.verbs, e.measure v check_801d57c97d13_12.subject = .yes) ∧
    review check_801d57c97d13_12 {e with outcome := f} = ((review check_801d57c97d13_12 e).1, f check_801d57c97d13_12.subject) :=
  ⟨recorded_iff check_801d57c97d13_12 e, outcome_independent check_801d57c97d13_12 e f⟩
example : tests check_801d57c97d13_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第二十条（节选）　县级以上人民政府应当规范设立政务服务中心，统筹乡镇（街道）、村（社区）便民服务中心（站）建设，优化提升一站式服务功能。
工作措施与目标分列核对
-/
def check_dbcf27b4b922_20 : Rule :=
  ⟨"县级以上人民政府应当", ["规范"], "设立政务服务中心，统筹乡镇（街道）、村（社区）便民服务中心（站）建设，优化提升一站式服务功能"⟩
theorem rule_dbcf27b4b922_20 (e : Evidence) (f : String → Fact) :
    ((review check_dbcf27b4b922_20 e).1 = .recorded ↔
      check_dbcf27b4b922_20.verbs ≠ [] ∧ e.scope check_dbcf27b4b922_20.context = .yes ∧
      e.sameSubject check_dbcf27b4b922_20.subject = .yes ∧
      ∀ v ∈ check_dbcf27b4b922_20.verbs, e.measure v check_dbcf27b4b922_20.subject = .yes) ∧
    review check_dbcf27b4b922_20 {e with outcome := f} = ((review check_dbcf27b4b922_20 e).1, f check_dbcf27b4b922_20.subject) :=
  ⟨recorded_iff check_dbcf27b4b922_20 e, outcome_independent check_dbcf27b4b922_20 e f⟩
example : tests check_dbcf27b4b922_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第十二条（节选）　各级科学技术协会积极组织会员单位和广大科技人员开展科学普及、技术培训、技术咨询和技术服务等活动。
工作措施与目标分列核对
-/
def check_7a5747c9611a_12 : Rule :=
  ⟨"各级科学技术协会积极", ["组织"], "会员单位和广大科技人员开展科学普及、技术培训、技术咨询和技术服务等活动"⟩
theorem rule_7a5747c9611a_12 (e : Evidence) (f : String → Fact) :
    ((review check_7a5747c9611a_12 e).1 = .recorded ↔
      check_7a5747c9611a_12.verbs ≠ [] ∧ e.scope check_7a5747c9611a_12.context = .yes ∧
      e.sameSubject check_7a5747c9611a_12.subject = .yes ∧
      ∀ v ∈ check_7a5747c9611a_12.verbs, e.measure v check_7a5747c9611a_12.subject = .yes) ∧
    review check_7a5747c9611a_12 {e with outcome := f} = ((review check_7a5747c9611a_12 e).1, f check_7a5747c9611a_12.subject) :=
  ⟨recorded_iff check_7a5747c9611a_12 e, outcome_independent check_7a5747c9611a_12 e f⟩
example : tests check_7a5747c9611a_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第二十八条（节选）　省人民政府和民族自治地方人民政府支持各级科学技术协会和有关社会团体在民族自治地方开展科学普及和技术培训等项工作。
工作措施与目标分列核对
-/
def check_7a5747c9611a_28 : Rule :=
  ⟨"省人民政府和民族自治地方人民政府", ["支持"], "各级科学技术协会和有关社会团体在民族自治地方开展科学普及和技术培训等项工作"⟩
theorem rule_7a5747c9611a_28 (e : Evidence) (f : String → Fact) :
    ((review check_7a5747c9611a_28 e).1 = .recorded ↔
      check_7a5747c9611a_28.verbs ≠ [] ∧ e.scope check_7a5747c9611a_28.context = .yes ∧
      e.sameSubject check_7a5747c9611a_28.subject = .yes ∧
      ∀ v ∈ check_7a5747c9611a_28.verbs, e.measure v check_7a5747c9611a_28.subject = .yes) ∧
    review check_7a5747c9611a_28 {e with outcome := f} = ((review check_7a5747c9611a_28 e).1, f check_7a5747c9611a_28.subject) :=
  ⟨recorded_iff check_7a5747c9611a_28 e, outcome_independent check_7a5747c9611a_28 e f⟩
example : tests check_7a5747c9611a_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第三十条（节选）　省人民政府及其有关部门制定优惠政策，采取有效措施，鼓励和支持科技人员到民族自治地方开展多种形式的技术经济活动。
工作措施与目标分列核对
-/
def check_7a5747c9611a_30 : Rule :=
  ⟨"省人民政府及其有关部门", ["制定"], "优惠政策，采取有效措施，鼓励和支持科技人员到民族自治地方开展多种形式的技术经济活动"⟩
theorem rule_7a5747c9611a_30 (e : Evidence) (f : String → Fact) :
    ((review check_7a5747c9611a_30 e).1 = .recorded ↔
      check_7a5747c9611a_30.verbs ≠ [] ∧ e.scope check_7a5747c9611a_30.context = .yes ∧
      e.sameSubject check_7a5747c9611a_30.subject = .yes ∧
      ∀ v ∈ check_7a5747c9611a_30.verbs, e.measure v check_7a5747c9611a_30.subject = .yes) ∧
    review check_7a5747c9611a_30 {e with outcome := f} = ((review check_7a5747c9611a_30 e).1, f check_7a5747c9611a_30.subject) :=
  ⟨recorded_iff check_7a5747c9611a_30 e, outcome_independent check_7a5747c9611a_30 e f⟩
example : tests check_7a5747c9611a_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第四十二条（节选）　省人民政府及其有关部门组织和支持发达地区同民族自治地方开展科学技术合作与交流，提高民族自治地方生产技术和经营管理水平。
两项措施逐项核对
-/
def check_7a5747c9611a_42 : Rule :=
  ⟨"省人民政府及其有关部门", ["组织", "支持"], "发达地区同民族自治地方开展科学技术合作与交流，提高民族自治地方生产技术和经营管理水平"⟩
theorem rule_7a5747c9611a_42 (e : Evidence) (f : String → Fact) :
    ((review check_7a5747c9611a_42 e).1 = .recorded ↔
      check_7a5747c9611a_42.verbs ≠ [] ∧ e.scope check_7a5747c9611a_42.context = .yes ∧
      e.sameSubject check_7a5747c9611a_42.subject = .yes ∧
      ∀ v ∈ check_7a5747c9611a_42.verbs, e.measure v check_7a5747c9611a_42.subject = .yes) ∧
    review check_7a5747c9611a_42 {e with outcome := f} = ((review check_7a5747c9611a_42 e).1, f check_7a5747c9611a_42.subject) :=
  ⟨recorded_iff check_7a5747c9611a_42 e, outcome_independent check_7a5747c9611a_42 e f⟩
example : tests check_7a5747c9611a_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第四十六条（节选）　省人民政府及其有关部门支持民族自治地方同外国官方、民间及国际组织之间开展科学技术合作与交流，同周边国家和地区建立多种形式的经济技术合作关系。
工作措施与目标分列核对
-/
def check_7a5747c9611a_46 : Rule :=
  ⟨"省人民政府及其有关部门", ["支持"], "民族自治地方同外国官方、民间及国际组织之间开展科学技术合作与交流，同周边国家和地区建立多种形式的经济技术合作关系"⟩
theorem rule_7a5747c9611a_46 (e : Evidence) (f : String → Fact) :
    ((review check_7a5747c9611a_46 e).1 = .recorded ↔
      check_7a5747c9611a_46.verbs ≠ [] ∧ e.scope check_7a5747c9611a_46.context = .yes ∧
      e.sameSubject check_7a5747c9611a_46.subject = .yes ∧
      ∀ v ∈ check_7a5747c9611a_46.verbs, e.measure v check_7a5747c9611a_46.subject = .yes) ∧
    review check_7a5747c9611a_46 {e with outcome := f} = ((review check_7a5747c9611a_46 e).1, f check_7a5747c9611a_46.subject) :=
  ⟨recorded_iff check_7a5747c9611a_46 e, outcome_independent check_7a5747c9611a_46 e f⟩
example : tests check_7a5747c9611a_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第十六条（节选）　鼓励和支持公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施，鼓励公民、法人和其他组织依法参与公共文化设施的运营和管理。
两项措施逐项核对
-/
def check_e2cb45fe740c_16 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施，鼓励公民、法人和其他组织依法参与公共文化设施的运营和管理"⟩
theorem rule_e2cb45fe740c_16 (e : Evidence) (f : String → Fact) :
    ((review check_e2cb45fe740c_16 e).1 = .recorded ↔
      check_e2cb45fe740c_16.verbs ≠ [] ∧ e.scope check_e2cb45fe740c_16.context = .yes ∧
      e.sameSubject check_e2cb45fe740c_16.subject = .yes ∧
      ∀ v ∈ check_e2cb45fe740c_16.verbs, e.measure v check_e2cb45fe740c_16.subject = .yes) ∧
    review check_e2cb45fe740c_16 {e with outcome := f} = ((review check_e2cb45fe740c_16 e).1, f check_e2cb45fe740c_16.subject) :=
  ⟨recorded_iff check_e2cb45fe740c_16 e, outcome_independent check_e2cb45fe740c_16 e f⟩
example : tests check_e2cb45fe740c_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第五十条（节选）　鼓励和引导公民、法人和其他组织践行生态文明理念，自觉增强生态保护和公共卫生安全意识，在衣、食、住、行、游等方面倡导文明健康、绿色环保的生活方式和消费方式。
两项措施逐项核对
-/
def check_289c28b8adbc_50 : Rule :=
  ⟨"", ["鼓励", "引导"], "公民、法人和其他组织践行生态文明理念，自觉增强生态保护和公共卫生安全意识，在衣、食、住、行、游等方面倡导文明健康、绿色环保的生活方式和消费方式"⟩
theorem rule_289c28b8adbc_50 (e : Evidence) (f : String → Fact) :
    ((review check_289c28b8adbc_50 e).1 = .recorded ↔
      check_289c28b8adbc_50.verbs ≠ [] ∧ e.scope check_289c28b8adbc_50.context = .yes ∧
      e.sameSubject check_289c28b8adbc_50.subject = .yes ∧
      ∀ v ∈ check_289c28b8adbc_50.verbs, e.measure v check_289c28b8adbc_50.subject = .yes) ∧
    review check_289c28b8adbc_50 {e with outcome := f} = ((review check_289c28b8adbc_50 e).1, f check_289c28b8adbc_50.subject) :=
  ⟨recorded_iff check_289c28b8adbc_50 e, outcome_independent check_289c28b8adbc_50 e f⟩
example : tests check_289c28b8adbc_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第八条（节选）　政府建立规范化的劳动力市场，鼓励发展多种类型的职业介绍机构和职业培训机构，逐步推行劳动预备制度和职业资格制度。
工作措施与目标分列核对
-/
def check_1a799242c1e6_8 : Rule :=
  ⟨"政府", ["建立"], "规范化的劳动力市场，鼓励发展多种类型的职业介绍机构和职业培训机构，逐步推行劳动预备制度和职业资格制度"⟩
theorem rule_1a799242c1e6_8 (e : Evidence) (f : String → Fact) :
    ((review check_1a799242c1e6_8 e).1 = .recorded ↔
      check_1a799242c1e6_8.verbs ≠ [] ∧ e.scope check_1a799242c1e6_8.context = .yes ∧
      e.sameSubject check_1a799242c1e6_8.subject = .yes ∧
      ∀ v ∈ check_1a799242c1e6_8.verbs, e.measure v check_1a799242c1e6_8.subject = .yes) ∧
    review check_1a799242c1e6_8 {e with outcome := f} = ((review check_1a799242c1e6_8 e).1, f check_1a799242c1e6_8.subject) :=
  ⟨recorded_iff check_1a799242c1e6_8 e, outcome_independent check_1a799242c1e6_8 e f⟩
example : tests check_1a799242c1e6_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第二条（节选）　本省各级人民代表大会常务委员会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_82e591382a37_2 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_82e591382a37_2 (e : Evidence) (f : String → Fact) :
    ((review check_82e591382a37_2 e).1 = .recorded ↔
      check_82e591382a37_2.verbs ≠ [] ∧ e.scope check_82e591382a37_2.context = .yes ∧
      e.sameSubject check_82e591382a37_2.subject = .yes ∧
      ∀ v ∈ check_82e591382a37_2.verbs, e.measure v check_82e591382a37_2.subject = .yes) ∧
    review check_82e591382a37_2 {e with outcome := f} = ((review check_82e591382a37_2 e).1, f check_82e591382a37_2.subject) :=
  ⟨recorded_iff check_82e591382a37_2 e, outcome_independent check_82e591382a37_2 e f⟩
example : tests check_82e591382a37_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第五十七条（节选）　乡（镇）的人民代表大会和县（市、区）人民代表大会常务委员会在街道设立的工作机构开展备案审查工作，参照适用本条例的有关规定。
工作措施与目标分列核对
-/
def check_82e591382a37_57 : Rule :=
  ⟨"乡（镇）的人民代表大会和县（市、区）人民代表大会常务委员会在街道设立的工作机构", ["开展"], "备案审查工作，参照适用本条例的有关规定"⟩
theorem rule_82e591382a37_57 (e : Evidence) (f : String → Fact) :
    ((review check_82e591382a37_57 e).1 = .recorded ↔
      check_82e591382a37_57.verbs ≠ [] ∧ e.scope check_82e591382a37_57.context = .yes ∧
      e.sameSubject check_82e591382a37_57.subject = .yes ∧
      ∀ v ∈ check_82e591382a37_57.verbs, e.measure v check_82e591382a37_57.subject = .yes) ∧
    review check_82e591382a37_57 {e with outcome := f} = ((review check_82e591382a37_57 e).1, f check_82e591382a37_57.subject) :=
  ⟨recorded_iff check_82e591382a37_57 e, outcome_independent check_82e591382a37_57 e f⟩
example : tests check_82e591382a37_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第九条（节选）　鼓励非师范专业的大中专学生通过测试取得普通话水平等级证书。
工作措施与目标分列核对
-/
def check_9425964b76fa_9 : Rule :=
  ⟨"", ["鼓励"], "非师范专业的大中专学生通过测试取得普通话水平等级证书"⟩
theorem rule_9425964b76fa_9 (e : Evidence) (f : String → Fact) :
    ((review check_9425964b76fa_9 e).1 = .recorded ↔
      check_9425964b76fa_9.verbs ≠ [] ∧ e.scope check_9425964b76fa_9.context = .yes ∧
      e.sameSubject check_9425964b76fa_9.subject = .yes ∧
      ∀ v ∈ check_9425964b76fa_9.verbs, e.measure v check_9425964b76fa_9.subject = .yes) ∧
    review check_9425964b76fa_9 {e with outcome := f} = ((review check_9425964b76fa_9 e).1, f check_9425964b76fa_9.subject) :=
  ⟨recorded_iff check_9425964b76fa_9 e, outcome_independent check_9425964b76fa_9 e f⟩
example : tests check_9425964b76fa_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第十二条（节选）　城市人民政府鼓励中级以上职称的专业技术人员到本行政区域内的民族贫困地区工作。
工作措施与目标分列核对
-/
def check_68a1d5296313_12 : Rule :=
  ⟨"城市人民政府", ["鼓励"], "中级以上职称的专业技术人员到本行政区域内的民族贫困地区工作"⟩
theorem rule_68a1d5296313_12 (e : Evidence) (f : String → Fact) :
    ((review check_68a1d5296313_12 e).1 = .recorded ↔
      check_68a1d5296313_12.verbs ≠ [] ∧ e.scope check_68a1d5296313_12.context = .yes ∧
      e.sameSubject check_68a1d5296313_12.subject = .yes ∧
      ∀ v ∈ check_68a1d5296313_12.verbs, e.measure v check_68a1d5296313_12.subject = .yes) ∧
    review check_68a1d5296313_12 {e with outcome := f} = ((review check_68a1d5296313_12 e).1, f check_68a1d5296313_12.subject) :=
  ⟨recorded_iff check_68a1d5296313_12 e, outcome_independent check_68a1d5296313_12 e f⟩
example : tests check_68a1d5296313_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第二十一条（节选）　城市人民政府鼓励开展少数民族传统体育活动。
工作措施与目标分列核对
-/
def check_68a1d5296313_21 : Rule :=
  ⟨"城市人民政府", ["鼓励"], "开展少数民族传统体育活动"⟩
theorem rule_68a1d5296313_21 (e : Evidence) (f : String → Fact) :
    ((review check_68a1d5296313_21 e).1 = .recorded ↔
      check_68a1d5296313_21.verbs ≠ [] ∧ e.scope check_68a1d5296313_21.context = .yes ∧
      e.sameSubject check_68a1d5296313_21.subject = .yes ∧
      ∀ v ∈ check_68a1d5296313_21.verbs, e.measure v check_68a1d5296313_21.subject = .yes) ∧
    review check_68a1d5296313_21 {e with outcome := f} = ((review check_68a1d5296313_21 e).1, f check_68a1d5296313_21.subject) :=
  ⟨recorded_iff check_68a1d5296313_21 e, outcome_independent check_68a1d5296313_21 e f⟩
example : tests check_68a1d5296313_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第六条（节选）　常务委员会加强人大监督与其他监督形式的衔接配合和协调联动，推进监督工作贯通协调，形成监督合力。
工作措施与目标分列核对
-/
def check_3bc990566fe4_6 : Rule :=
  ⟨"常务委员会", ["加强"], "人大监督与其他监督形式的衔接配合和协调联动，推进监督工作贯通协调，形成监督合力"⟩
theorem rule_3bc990566fe4_6 (e : Evidence) (f : String → Fact) :
    ((review check_3bc990566fe4_6 e).1 = .recorded ↔
      check_3bc990566fe4_6.verbs ≠ [] ∧ e.scope check_3bc990566fe4_6.context = .yes ∧
      e.sameSubject check_3bc990566fe4_6.subject = .yes ∧
      ∀ v ∈ check_3bc990566fe4_6.verbs, e.measure v check_3bc990566fe4_6.subject = .yes) ∧
    review check_3bc990566fe4_6 {e with outcome := f} = ((review check_3bc990566fe4_6 e).1, f check_3bc990566fe4_6.subject) :=
  ⟨recorded_iff check_3bc990566fe4_6 e, outcome_independent check_3bc990566fe4_6 e f⟩
example : tests check_3bc990566fe4_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第十条（节选）　省人民政府统筹领导抚仙湖保护工作，建立健全相应的议事协调机制，综合协调解决抚仙湖保护的重大问题，加强监督检查，督促省级有关部门、玉溪市人民政府以及抚仙湖流域内各级人民政府落实抚仙湖保护相关工作。
工作措施与目标分列核对
-/
def check_825220ef7a38_10 : Rule :=
  ⟨"省人民政府", ["统筹"], "领导抚仙湖保护工作，建立健全相应的议事协调机制，综合协调解决抚仙湖保护的重大问题，加强监督检查，督促省级有关部门、玉溪市人民政府以及抚仙湖流域内各级人民政府落实抚仙湖保护相关工作"⟩
theorem rule_825220ef7a38_10 (e : Evidence) (f : String → Fact) :
    ((review check_825220ef7a38_10 e).1 = .recorded ↔
      check_825220ef7a38_10.verbs ≠ [] ∧ e.scope check_825220ef7a38_10.context = .yes ∧
      e.sameSubject check_825220ef7a38_10.subject = .yes ∧
      ∀ v ∈ check_825220ef7a38_10.verbs, e.measure v check_825220ef7a38_10.subject = .yes) ∧
    review check_825220ef7a38_10 {e with outcome := f} = ((review check_825220ef7a38_10 e).1, f check_825220ef7a38_10.subject) :=
  ⟨recorded_iff check_825220ef7a38_10 e, outcome_independent check_825220ef7a38_10 e f⟩
example : tests check_825220ef7a38_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第十条（节选）　省人民政府统筹领导星云湖保护工作，建立健全相应的议事协调机制，综合协调处理星云湖保护的重大问题，加强监督检查，督促省级有关部门、玉溪市人民政府及星云湖流域内各级人民政府落实星云湖保护工作。
工作措施与目标分列核对
-/
def check_ca9129c41251_10 : Rule :=
  ⟨"省人民政府", ["统筹"], "领导星云湖保护工作，建立健全相应的议事协调机制，综合协调处理星云湖保护的重大问题，加强监督检查，督促省级有关部门、玉溪市人民政府及星云湖流域内各级人民政府落实星云湖保护工作"⟩
theorem rule_ca9129c41251_10 (e : Evidence) (f : String → Fact) :
    ((review check_ca9129c41251_10 e).1 = .recorded ↔
      check_ca9129c41251_10.verbs ≠ [] ∧ e.scope check_ca9129c41251_10.context = .yes ∧
      e.sameSubject check_ca9129c41251_10.subject = .yes ∧
      ∀ v ∈ check_ca9129c41251_10.verbs, e.measure v check_ca9129c41251_10.subject = .yes) ∧
    review check_ca9129c41251_10 {e with outcome := f} = ((review check_ca9129c41251_10 e).1, f check_ca9129c41251_10.subject) :=
  ⟨recorded_iff check_ca9129c41251_10 e, outcome_independent check_ca9129c41251_10 e f⟩
example : tests check_ca9129c41251_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第四十条（节选）　提倡使用太阳能等可再生能源，倡导低碳生活方式，鼓励生产、使用环保材料。
工作措施与目标分列核对
-/
def check_9374027db797_40 : Rule :=
  ⟨"", ["提倡"], "使用太阳能等可再生能源，倡导低碳生活方式，鼓励生产、使用环保材料"⟩
theorem rule_9374027db797_40 (e : Evidence) (f : String → Fact) :
    ((review check_9374027db797_40 e).1 = .recorded ↔
      check_9374027db797_40.verbs ≠ [] ∧ e.scope check_9374027db797_40.context = .yes ∧
      e.sameSubject check_9374027db797_40.subject = .yes ∧
      ∀ v ∈ check_9374027db797_40.verbs, e.measure v check_9374027db797_40.subject = .yes) ∧
    review check_9374027db797_40 {e with outcome := f} = ((review check_9374027db797_40 e).1, f check_9374027db797_40.subject) :=
  ⟨recorded_iff check_9374027db797_40 e, outcome_independent check_9374027db797_40 e f⟩
example : tests check_9374027db797_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第十条（节选）　省人民政府统筹领导杞麓湖保护工作，建立健全相应的议事协调机制，综合协调解决杞麓湖保护的重大问题，加强监督检查，督促省级有关部门、玉溪市人民政府以及杞麓湖流域内各级人民政府落实杞麓湖保护相关工作。
工作措施与目标分列核对
-/
def check_3987c82b6028_10 : Rule :=
  ⟨"省人民政府", ["统筹"], "领导杞麓湖保护工作，建立健全相应的议事协调机制，综合协调解决杞麓湖保护的重大问题，加强监督检查，督促省级有关部门、玉溪市人民政府以及杞麓湖流域内各级人民政府落实杞麓湖保护相关工作"⟩
theorem rule_3987c82b6028_10 (e : Evidence) (f : String → Fact) :
    ((review check_3987c82b6028_10 e).1 = .recorded ↔
      check_3987c82b6028_10.verbs ≠ [] ∧ e.scope check_3987c82b6028_10.context = .yes ∧
      e.sameSubject check_3987c82b6028_10.subject = .yes ∧
      ∀ v ∈ check_3987c82b6028_10.verbs, e.measure v check_3987c82b6028_10.subject = .yes) ∧
    review check_3987c82b6028_10 {e with outcome := f} = ((review check_3987c82b6028_10 e).1, f check_3987c82b6028_10.subject) :=
  ⟨recorded_iff check_3987c82b6028_10 e, outcome_independent check_3987c82b6028_10 e f⟩
example : tests check_3987c82b6028_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第十七条（节选）　县级以上人民政府建立以国民经济和社会发展规划为统领，以国土空间规划为基础，以专项规划、区域规划为支撑的规划体系，充分发挥规划对推进杞麓湖流域生态环境保护和绿色发展的引领、指导和约束作用。
工作措施与目标分列核对
-/
def check_3987c82b6028_17 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "以国民经济和社会发展规划为统领，以国土空间规划为基础，以专项规划、区域规划为支撑的规划体系，充分发挥规划对推进杞麓湖流域生态环境保护和绿色发展的引领、指导和约束作用"⟩
theorem rule_3987c82b6028_17 (e : Evidence) (f : String → Fact) :
    ((review check_3987c82b6028_17 e).1 = .recorded ↔
      check_3987c82b6028_17.verbs ≠ [] ∧ e.scope check_3987c82b6028_17.context = .yes ∧
      e.sameSubject check_3987c82b6028_17.subject = .yes ∧
      ∀ v ∈ check_3987c82b6028_17.verbs, e.measure v check_3987c82b6028_17.subject = .yes) ∧
    review check_3987c82b6028_17 {e with outcome := f} = ((review check_3987c82b6028_17 e).1, f check_3987c82b6028_17.subject) :=
  ⟨recorded_iff check_3987c82b6028_17 e, outcome_independent check_3987c82b6028_17 e f⟩
example : tests check_3987c82b6028_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第七条（节选）　鼓励和支持社会力量通过依法兴办实体、捐献、资助、志愿服务以及开展科学研究、技术创新合作和科技成果推广等形式，参与和支持档案事业发展。
两项措施逐项核对
-/
def check_771023c484ae_7 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量通过依法兴办实体、捐献、资助、志愿服务以及开展科学研究、技术创新合作和科技成果推广等形式，参与和支持档案事业发展"⟩
theorem rule_771023c484ae_7 (e : Evidence) (f : String → Fact) :
    ((review check_771023c484ae_7 e).1 = .recorded ↔
      check_771023c484ae_7.verbs ≠ [] ∧ e.scope check_771023c484ae_7.context = .yes ∧
      e.sameSubject check_771023c484ae_7.subject = .yes ∧
      ∀ v ∈ check_771023c484ae_7.verbs, e.measure v check_771023c484ae_7.subject = .yes) ∧
    review check_771023c484ae_7 {e with outcome := f} = ((review check_771023c484ae_7 e).1, f check_771023c484ae_7.subject) :=
  ⟨recorded_iff check_771023c484ae_7 e, outcome_independent check_771023c484ae_7 e f⟩
example : tests check_771023c484ae_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第二十五条（节选）　省气象主管部门实施对气象行业的技术监督。
工作措施与目标分列核对
-/
def check_c062fce615cc_25 : Rule :=
  ⟨"省气象主管部门", ["实施"], "对气象行业的技术监督"⟩
theorem rule_c062fce615cc_25 (e : Evidence) (f : String → Fact) :
    ((review check_c062fce615cc_25 e).1 = .recorded ↔
      check_c062fce615cc_25.verbs ≠ [] ∧ e.scope check_c062fce615cc_25.context = .yes ∧
      e.sameSubject check_c062fce615cc_25.subject = .yes ∧
      ∀ v ∈ check_c062fce615cc_25.verbs, e.measure v check_c062fce615cc_25.subject = .yes) ∧
    review check_c062fce615cc_25 {e with outcome := f} = ((review check_c062fce615cc_25 e).1, f check_c062fce615cc_25.subject) :=
  ⟨recorded_iff check_c062fce615cc_25 e, outcome_independent check_c062fce615cc_25 e f⟩
example : tests check_c062fce615cc_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第三十五条（节选）　省人民政府测绘地理信息主管部门制定全省永久性测量标志的普查规划和维修规划。
工作措施与目标分列核对
-/
def check_b472300564e1_35 : Rule :=
  ⟨"省人民政府测绘地理信息主管部门", ["制定"], "全省永久性测量标志的普查规划和维修规划"⟩
theorem rule_b472300564e1_35 (e : Evidence) (f : String → Fact) :
    ((review check_b472300564e1_35 e).1 = .recorded ↔
      check_b472300564e1_35.verbs ≠ [] ∧ e.scope check_b472300564e1_35.context = .yes ∧
      e.sameSubject check_b472300564e1_35.subject = .yes ∧
      ∀ v ∈ check_b472300564e1_35.verbs, e.measure v check_b472300564e1_35.subject = .yes) ∧
    review check_b472300564e1_35 {e with outcome := f} = ((review check_b472300564e1_35 e).1, f check_b472300564e1_35.subject) :=
  ⟨recorded_iff check_b472300564e1_35 e, outcome_independent check_b472300564e1_35 e f⟩
example : tests check_b472300564e1_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第五十七条（节选）　县级以上人民政府推进绿色金融发展，鼓励和引导社会资本参与生态环境保护，建立健全多元化生态环境保护投融资机制，推行有利于生态环境保护的经济、技术政策和措施。
工作措施与目标分列核对
-/
def check_7c44ac69deaa_57 : Rule :=
  ⟨"县级以上人民政府", ["推进"], "绿色金融发展，鼓励和引导社会资本参与生态环境保护，建立健全多元化生态环境保护投融资机制，推行有利于生态环境保护的经济、技术政策和措施"⟩
theorem rule_7c44ac69deaa_57 (e : Evidence) (f : String → Fact) :
    ((review check_7c44ac69deaa_57 e).1 = .recorded ↔
      check_7c44ac69deaa_57.verbs ≠ [] ∧ e.scope check_7c44ac69deaa_57.context = .yes ∧
      e.sameSubject check_7c44ac69deaa_57.subject = .yes ∧
      ∀ v ∈ check_7c44ac69deaa_57.verbs, e.measure v check_7c44ac69deaa_57.subject = .yes) ∧
    review check_7c44ac69deaa_57 {e with outcome := f} = ((review check_7c44ac69deaa_57 e).1, f check_7c44ac69deaa_57.subject) :=
  ⟨recorded_iff check_7c44ac69deaa_57 e, outcome_independent check_7c44ac69deaa_57 e f⟩
example : tests check_7c44ac69deaa_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第四十五条（节选）　鼓励高等学校开设信用管理相关专业，培养信用服务专业人才，支持市场信用服务机构引进人才，推动企业、高等学校、科研机构开展产学研合作，促进人才培养、技术创新、产业发展融合。
工作措施与目标分列核对
-/
def check_646339c1cae0_45 : Rule :=
  ⟨"", ["鼓励"], "高等学校开设信用管理相关专业，培养信用服务专业人才，支持市场信用服务机构引进人才，推动企业、高等学校、科研机构开展产学研合作，促进人才培养、技术创新、产业发展融合"⟩
theorem rule_646339c1cae0_45 (e : Evidence) (f : String → Fact) :
    ((review check_646339c1cae0_45 e).1 = .recorded ↔
      check_646339c1cae0_45.verbs ≠ [] ∧ e.scope check_646339c1cae0_45.context = .yes ∧
      e.sameSubject check_646339c1cae0_45.subject = .yes ∧
      ∀ v ∈ check_646339c1cae0_45.verbs, e.measure v check_646339c1cae0_45.subject = .yes) ∧
    review check_646339c1cae0_45 {e with outcome := f} = ((review check_646339c1cae0_45 e).1, f check_646339c1cae0_45.subject) :=
  ⟨recorded_iff check_646339c1cae0_45 e, outcome_independent check_646339c1cae0_45 e f⟩
example : tests check_646339c1cae0_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第四条（节选）　省、州（市）人民政府组织制定科学技术发展规划，建立和完善科学技术进步工作的协调机制，研究解决科学技术进步工作中的重大问题，促进科学技术进步与经济社会协调发展。
工作措施与目标分列核对
-/
def check_44be6c3b5df0_4 : Rule :=
  ⟨"省、州（市）人民政府", ["组织"], "制定科学技术发展规划，建立和完善科学技术进步工作的协调机制，研究解决科学技术进步工作中的重大问题，促进科学技术进步与经济社会协调发展"⟩
theorem rule_44be6c3b5df0_4 (e : Evidence) (f : String → Fact) :
    ((review check_44be6c3b5df0_4 e).1 = .recorded ↔
      check_44be6c3b5df0_4.verbs ≠ [] ∧ e.scope check_44be6c3b5df0_4.context = .yes ∧
      e.sameSubject check_44be6c3b5df0_4.subject = .yes ∧
      ∀ v ∈ check_44be6c3b5df0_4.verbs, e.measure v check_44be6c3b5df0_4.subject = .yes) ∧
    review check_44be6c3b5df0_4 {e with outcome := f} = ((review check_44be6c3b5df0_4 e).1, f check_44be6c3b5df0_4.subject) :=
  ⟨recorded_iff check_44be6c3b5df0_4 e, outcome_independent check_44be6c3b5df0_4 e f⟩
example : tests check_44be6c3b5df0_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第十条（节选）　省人民政府统筹领导程海保护工作，建立健全相应的议事协调机制，综合协调处理程海保护的重大问题，加强监督检查，督促省级有关部门、丽江市人民政府落实程海保护相关工作。
工作措施与目标分列核对
-/
def check_aa0082819e1f_10 : Rule :=
  ⟨"省人民政府", ["统筹"], "领导程海保护工作，建立健全相应的议事协调机制，综合协调处理程海保护的重大问题，加强监督检查，督促省级有关部门、丽江市人民政府落实程海保护相关工作"⟩
theorem rule_aa0082819e1f_10 (e : Evidence) (f : String → Fact) :
    ((review check_aa0082819e1f_10 e).1 = .recorded ↔
      check_aa0082819e1f_10.verbs ≠ [] ∧ e.scope check_aa0082819e1f_10.context = .yes ∧
      e.sameSubject check_aa0082819e1f_10.subject = .yes ∧
      ∀ v ∈ check_aa0082819e1f_10.verbs, e.measure v check_aa0082819e1f_10.subject = .yes) ∧
    review check_aa0082819e1f_10 {e with outcome := f} = ((review check_aa0082819e1f_10 e).1, f check_aa0082819e1f_10.subject) :=
  ⟨recorded_iff check_aa0082819e1f_10 e, outcome_independent check_aa0082819e1f_10 e f⟩
example : tests check_aa0082819e1f_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第十一条（节选）　省人民政府统筹领导阳宗海保护和管理工作，建立健全阳宗海保护的综合协调机制、生态产品价值实现机制和生态保护补偿机制，处理有关阳宗海保护、管理的重大问题，做好监督检查工作。
工作措施与目标分列核对
-/
def check_a6c1c93fcfac_11 : Rule :=
  ⟨"省人民政府", ["统筹"], "领导阳宗海保护和管理工作，建立健全阳宗海保护的综合协调机制、生态产品价值实现机制和生态保护补偿机制，处理有关阳宗海保护、管理的重大问题，做好监督检查工作"⟩
theorem rule_a6c1c93fcfac_11 (e : Evidence) (f : String → Fact) :
    ((review check_a6c1c93fcfac_11 e).1 = .recorded ↔
      check_a6c1c93fcfac_11.verbs ≠ [] ∧ e.scope check_a6c1c93fcfac_11.context = .yes ∧
      e.sameSubject check_a6c1c93fcfac_11.subject = .yes ∧
      ∀ v ∈ check_a6c1c93fcfac_11.verbs, e.measure v check_a6c1c93fcfac_11.subject = .yes) ∧
    review check_a6c1c93fcfac_11 {e with outcome := f} = ((review check_a6c1c93fcfac_11 e).1, f check_a6c1c93fcfac_11.subject) :=
  ⟨recorded_iff check_a6c1c93fcfac_11 e, outcome_independent check_a6c1c93fcfac_11 e f⟩
example : tests check_a6c1c93fcfac_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
