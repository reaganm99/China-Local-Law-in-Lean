import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第五条（节选）　本省推动建立中医药事业融入长江三角洲区域一体化发展机制，在中医药标准体系建设和质量管理、人才培养、科学研究、健康服务、文化传播以及产业发展等方面开展合作。
地方行动与政策成效分开记录
-/
def check_baf7d672ccde_5 : Rule :=
  ⟨"本省", ["推动"], "建立中医药事业融入长江三角洲区域一体化发展机制，在中医药标准体系建设和质量管理、人才培养、科学研究、健康服务、文化传播以及产业发展等方面开展合作"⟩
theorem rule_baf7d672ccde_5 (e : Evidence) (f : String → Fact) :
    ((review check_baf7d672ccde_5 e).1 = .recorded ↔
      check_baf7d672ccde_5.verbs ≠ [] ∧ e.scope check_baf7d672ccde_5.context = .yes ∧
      e.sameSubject check_baf7d672ccde_5.subject = .yes ∧
      ∀ v ∈ check_baf7d672ccde_5.verbs, e.measure v check_baf7d672ccde_5.subject = .yes) ∧
    review check_baf7d672ccde_5 {e with outcome := f} = ((review check_baf7d672ccde_5 e).1, f check_baf7d672ccde_5.subject) :=
  ⟨recorded_iff check_baf7d672ccde_5 e, outcome_independent check_baf7d672ccde_5 e f⟩
example : tests check_baf7d672ccde_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第四十一条（节选）　鼓励商业保险公司提供中医药特色保险产品和服务。
地方行动与政策成效分开记录
-/
def check_baf7d672ccde_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "商业保险公司提供中医药特色保险产品和服务"⟩
theorem rule_baf7d672ccde_41 (e : Evidence) (f : String → Fact) :
    ((review check_baf7d672ccde_41 e).1 = .recorded ↔
      check_baf7d672ccde_41.verbs ≠ [] ∧ e.scope check_baf7d672ccde_41.context = .yes ∧
      e.sameSubject check_baf7d672ccde_41.subject = .yes ∧
      ∀ v ∈ check_baf7d672ccde_41.verbs, e.measure v check_baf7d672ccde_41.subject = .yes) ∧
    review check_baf7d672ccde_41 {e with outcome := f} = ((review check_baf7d672ccde_41 e).1, f check_baf7d672ccde_41.subject) :=
  ⟨recorded_iff check_baf7d672ccde_41 e, outcome_independent check_baf7d672ccde_41 e f⟩
example : tests check_baf7d672ccde_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第三十三条（节选）　建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治、智治相结合的乡村社会治理体系，健全常态化管理和应急管理动态衔接的基层治理机制，构建网格化管理、精细化服务、信息化支撑、开放共享的基层管理服务平台，提高乡村治理社会化、法治化、智能化、专业化水平。
地方行动与政策成效分开记录
-/
def check_5ed8b659626d_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治、智治相结合的乡村社会治理体系，健全常态化管理和应急管理动态衔接的基层治理机制，构建网格化管理、精细化服务、信息化支撑、开放共享的基层管理服务平台，提高乡村治理社会化、法治化、智能化、专业化水平"⟩
theorem rule_5ed8b659626d_33 (e : Evidence) (f : String → Fact) :
    ((review check_5ed8b659626d_33 e).1 = .recorded ↔
      check_5ed8b659626d_33.verbs ≠ [] ∧ e.scope check_5ed8b659626d_33.context = .yes ∧
      e.sameSubject check_5ed8b659626d_33.subject = .yes ∧
      ∀ v ∈ check_5ed8b659626d_33.verbs, e.measure v check_5ed8b659626d_33.subject = .yes) ∧
    review check_5ed8b659626d_33 {e with outcome := f} = ((review check_5ed8b659626d_33 e).1, f check_5ed8b659626d_33.subject) :=
  ⟨recorded_iff check_5ed8b659626d_33 e, outcome_independent check_5ed8b659626d_33 e f⟩
example : tests check_5ed8b659626d_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第五十八条（节选）　鼓励金融机构加快金融产品和服务数字化转型，拓展数字支付应用场景，推广移动支付、数字人民币、生物识别支付等数字支付手段，促进数字支付方式互联互通。
地方行动与政策成效分开记录
-/
def check_fd3f4ddfd8a6_58 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "金融机构加快金融产品和服务数字化转型，拓展数字支付应用场景，推广移动支付、数字人民币、生物识别支付等数字支付手段，促进数字支付方式互联互通"⟩
theorem rule_fd3f4ddfd8a6_58 (e : Evidence) (f : String → Fact) :
    ((review check_fd3f4ddfd8a6_58 e).1 = .recorded ↔
      check_fd3f4ddfd8a6_58.verbs ≠ [] ∧ e.scope check_fd3f4ddfd8a6_58.context = .yes ∧
      e.sameSubject check_fd3f4ddfd8a6_58.subject = .yes ∧
      ∀ v ∈ check_fd3f4ddfd8a6_58.verbs, e.measure v check_fd3f4ddfd8a6_58.subject = .yes) ∧
    review check_fd3f4ddfd8a6_58 {e with outcome := f} = ((review check_fd3f4ddfd8a6_58 e).1, f check_fd3f4ddfd8a6_58.subject) :=
  ⟨recorded_iff check_fd3f4ddfd8a6_58 e, outcome_independent check_fd3f4ddfd8a6_58 e f⟩
example : tests check_fd3f4ddfd8a6_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第十一条（节选）　本省支持长三角生态绿色一体化发展示范区以及其他有条件的地区先行拓展长三角政务服务“一网通办”服务范围，创新服务模式，打造政务服务跨省通办最佳体验地。
地方行动与政策成效分开记录
-/
def check_37a56fd84efd_11 : Rule :=
  ⟨"本省", ["支持"], "长三角生态绿色一体化发展示范区以及其他有条件的地区先行拓展长三角政务服务“一网通办”服务范围，创新服务模式，打造政务服务跨省通办最佳体验地"⟩
theorem rule_37a56fd84efd_11 (e : Evidence) (f : String → Fact) :
    ((review check_37a56fd84efd_11 e).1 = .recorded ↔
      check_37a56fd84efd_11.verbs ≠ [] ∧ e.scope check_37a56fd84efd_11.context = .yes ∧
      e.sameSubject check_37a56fd84efd_11.subject = .yes ∧
      ∀ v ∈ check_37a56fd84efd_11.verbs, e.measure v check_37a56fd84efd_11.subject = .yes) ∧
    review check_37a56fd84efd_11 {e with outcome := f} = ((review check_37a56fd84efd_11 e).1, f check_37a56fd84efd_11.subject) :=
  ⟨recorded_iff check_37a56fd84efd_11 e, outcome_independent check_37a56fd84efd_11 e f⟩
example : tests check_37a56fd84efd_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第十二条（节选）　省政务服务主管部门与上海市、江苏省、安徽省政务服务主管部门加强长三角政务服务“一网通办”运行效能监测，持续提升服务质效。
地方行动与政策成效分开记录
-/
def check_37a56fd84efd_12 : Rule :=
  ⟨"省政务服务主管部门与上海市、江苏省、安徽省政务服务主管部门", ["加强"], "长三角政务服务“一网通办”运行效能监测，持续提升服务质效"⟩
theorem rule_37a56fd84efd_12 (e : Evidence) (f : String → Fact) :
    ((review check_37a56fd84efd_12 e).1 = .recorded ↔
      check_37a56fd84efd_12.verbs ≠ [] ∧ e.scope check_37a56fd84efd_12.context = .yes ∧
      e.sameSubject check_37a56fd84efd_12.subject = .yes ∧
      ∀ v ∈ check_37a56fd84efd_12.verbs, e.measure v check_37a56fd84efd_12.subject = .yes) ∧
    review check_37a56fd84efd_12 {e with outcome := f} = ((review check_37a56fd84efd_12 e).1, f check_37a56fd84efd_12.subject) :=
  ⟨recorded_iff check_37a56fd84efd_12 e, outcome_independent check_37a56fd84efd_12 e f⟩
example : tests check_37a56fd84efd_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第十四条（节选）　省政务服务主管部门与上海市、江苏省、安徽省政务服务主管部门加强定期交流，开展联合培训；
地方行动与政策成效分开记录
-/
def check_37a56fd84efd_14 : Rule :=
  ⟨"省政务服务主管部门与上海市、江苏省、安徽省政务服务主管部门", ["加强"], "定期交流，开展联合培训"⟩
theorem rule_37a56fd84efd_14 (e : Evidence) (f : String → Fact) :
    ((review check_37a56fd84efd_14 e).1 = .recorded ↔
      check_37a56fd84efd_14.verbs ≠ [] ∧ e.scope check_37a56fd84efd_14.context = .yes ∧
      e.sameSubject check_37a56fd84efd_14.subject = .yes ∧
      ∀ v ∈ check_37a56fd84efd_14.verbs, e.measure v check_37a56fd84efd_14.subject = .yes) ∧
    review check_37a56fd84efd_14 {e with outcome := f} = ((review check_37a56fd84efd_14 e).1, f check_37a56fd84efd_14.subject) :=
  ⟨recorded_iff check_37a56fd84efd_14 e, outcome_independent check_37a56fd84efd_14 e f⟩
example : tests check_37a56fd84efd_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第三十九条（节选）　支持嘉善县与青浦区、吴江区以“一区多园”模式建设跨区域高新技术产业开发区，创建国家高新技术产业开发区。
地方行动与政策成效分开记录
-/
def check_e6b96dfa6709_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "嘉善县与青浦区、吴江区以“一区多园”模式建设跨区域高新技术产业开发区，创建国家高新技术产业开发区"⟩
theorem rule_e6b96dfa6709_39 (e : Evidence) (f : String → Fact) :
    ((review check_e6b96dfa6709_39 e).1 = .recorded ↔
      check_e6b96dfa6709_39.verbs ≠ [] ∧ e.scope check_e6b96dfa6709_39.context = .yes ∧
      e.sameSubject check_e6b96dfa6709_39.subject = .yes ∧
      ∀ v ∈ check_e6b96dfa6709_39.verbs, e.measure v check_e6b96dfa6709_39.subject = .yes) ∧
    review check_e6b96dfa6709_39 {e with outcome := f} = ((review check_e6b96dfa6709_39 e).1, f check_e6b96dfa6709_39.subject) :=
  ⟨recorded_iff check_e6b96dfa6709_39 e, outcome_independent check_e6b96dfa6709_39 e f⟩
example : tests check_e6b96dfa6709_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第十七条（节选）　鼓励规模农业生产经营者与小农户建立联结机制，辐射带动小农户共同做好统防统治工作。
地方行动与政策成效分开记录
-/
def check_25fcea670052_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "规模农业生产经营者与小农户建立联结机制，辐射带动小农户共同做好统防统治工作"⟩
theorem rule_25fcea670052_17 (e : Evidence) (f : String → Fact) :
    ((review check_25fcea670052_17 e).1 = .recorded ↔
      check_25fcea670052_17.verbs ≠ [] ∧ e.scope check_25fcea670052_17.context = .yes ∧
      e.sameSubject check_25fcea670052_17.subject = .yes ∧
      ∀ v ∈ check_25fcea670052_17.verbs, e.measure v check_25fcea670052_17.subject = .yes) ∧
    review check_25fcea670052_17 {e with outcome := f} = ((review check_25fcea670052_17 e).1, f check_25fcea670052_17.subject) :=
  ⟨recorded_iff check_25fcea670052_17 e, outcome_independent check_25fcea670052_17 e f⟩
example : tests check_25fcea670052_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第八条（节选）　本省依法建立健全以基本医疗保险为主体，大病保险为延伸，医疗救助为托底，商业健康保险、职工互助医疗和医疗慈善服务等为补充的多层次医疗保障体系。
地方行动与政策成效分开记录
-/
def check_52971fd3a364_8 : Rule :=
  ⟨"本省依法", ["建立健全"], "以基本医疗保险为主体，大病保险为延伸，医疗救助为托底，商业健康保险、职工互助医疗和医疗慈善服务等为补充的多层次医疗保障体系"⟩
theorem rule_52971fd3a364_8 (e : Evidence) (f : String → Fact) :
    ((review check_52971fd3a364_8 e).1 = .recorded ↔
      check_52971fd3a364_8.verbs ≠ [] ∧ e.scope check_52971fd3a364_8.context = .yes ∧
      e.sameSubject check_52971fd3a364_8.subject = .yes ∧
      ∀ v ∈ check_52971fd3a364_8.verbs, e.measure v check_52971fd3a364_8.subject = .yes) ∧
    review check_52971fd3a364_8 {e with outcome := f} = ((review check_52971fd3a364_8 e).1, f check_52971fd3a364_8.subject) :=
  ⟨recorded_iff check_52971fd3a364_8 e, outcome_independent check_52971fd3a364_8 e f⟩
example : tests check_52971fd3a364_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第四十四条（节选）　鼓励和支持中医医疗机构参与基本医疗保险定点服务，将符合条件的中医医疗服务项目和中药饮片依法纳入基本医疗保险支付范围，提供符合中医药服务特点的支付方式。
同一事项的两项地方行动记录
-/
def check_52971fd3a364_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "中医医疗机构参与基本医疗保险定点服务，将符合条件的中医医疗服务项目和中药饮片依法纳入基本医疗保险支付范围，提供符合中医药服务特点的支付方式"⟩
theorem rule_52971fd3a364_44 (e : Evidence) (f : String → Fact) :
    ((review check_52971fd3a364_44 e).1 = .recorded ↔
      check_52971fd3a364_44.verbs ≠ [] ∧ e.scope check_52971fd3a364_44.context = .yes ∧
      e.sameSubject check_52971fd3a364_44.subject = .yes ∧
      ∀ v ∈ check_52971fd3a364_44.verbs, e.measure v check_52971fd3a364_44.subject = .yes) ∧
    review check_52971fd3a364_44 {e with outcome := f} = ((review check_52971fd3a364_44 e).1, f check_52971fd3a364_44.subject) :=
  ⟨recorded_iff check_52971fd3a364_44 e, outcome_independent check_52971fd3a364_44 e f⟩
example : tests check_52971fd3a364_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第二十八条（节选）　鼓励采用清洁环保的先进发电技术开发利用城乡生活垃圾的生物质能。
地方行动与政策成效分开记录
-/
def check_b1a3141355f3_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "采用清洁环保的先进发电技术开发利用城乡生活垃圾的生物质能"⟩
theorem rule_b1a3141355f3_28 (e : Evidence) (f : String → Fact) :
    ((review check_b1a3141355f3_28 e).1 = .recorded ↔
      check_b1a3141355f3_28.verbs ≠ [] ∧ e.scope check_b1a3141355f3_28.context = .yes ∧
      e.sameSubject check_b1a3141355f3_28.subject = .yes ∧
      ∀ v ∈ check_b1a3141355f3_28.verbs, e.measure v check_b1a3141355f3_28.subject = .yes) ∧
    review check_b1a3141355f3_28 {e with outcome := f} = ((review check_b1a3141355f3_28 e).1, f check_b1a3141355f3_28.subject) :=
  ⟨recorded_iff check_b1a3141355f3_28 e, outcome_independent check_b1a3141355f3_28 e f⟩
example : tests check_b1a3141355f3_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第十二条（节选）　上级土地管理部门发现下级人民政府实施违法、不当的土地行政行为，应督促其纠正。
地方行动与政策成效分开记录
-/
def check_148161758c79_12 : Rule :=
  ⟨"上级土地管理部门发现下级人民政府", ["实施"], "违法、不当的土地行政行为，应督促其纠正"⟩
theorem rule_148161758c79_12 (e : Evidence) (f : String → Fact) :
    ((review check_148161758c79_12 e).1 = .recorded ↔
      check_148161758c79_12.verbs ≠ [] ∧ e.scope check_148161758c79_12.context = .yes ∧
      e.sameSubject check_148161758c79_12.subject = .yes ∧
      ∀ v ∈ check_148161758c79_12.verbs, e.measure v check_148161758c79_12.subject = .yes) ∧
    review check_148161758c79_12 {e with outcome := f} = ((review check_148161758c79_12 e).1, f check_148161758c79_12.subject) :=
  ⟨recorded_iff check_148161758c79_12 e, outcome_independent check_148161758c79_12 e f⟩
example : tests check_148161758c79_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第十三条（节选）　土地管理部门发现本级人民政府实施违法、不当的土地行政行为，应及时向本级人民政府提出，并向上级人民政府及其土地管理部门报告。
地方行动与政策成效分开记录
-/
def check_148161758c79_13 : Rule :=
  ⟨"土地管理部门发现本级人民政府", ["实施"], "违法、不当的土地行政行为，应及时向本级人民政府提出，并向上级人民政府及其土地管理部门报告"⟩
theorem rule_148161758c79_13 (e : Evidence) (f : String → Fact) :
    ((review check_148161758c79_13 e).1 = .recorded ↔
      check_148161758c79_13.verbs ≠ [] ∧ e.scope check_148161758c79_13.context = .yes ∧
      e.sameSubject check_148161758c79_13.subject = .yes ∧
      ∀ v ∈ check_148161758c79_13.verbs, e.measure v check_148161758c79_13.subject = .yes) ∧
    review check_148161758c79_13 {e with outcome := f} = ((review check_148161758c79_13 e).1, f check_148161758c79_13.subject) :=
  ⟨recorded_iff check_148161758c79_13 e, outcome_independent check_148161758c79_13 e f⟩
example : tests check_148161758c79_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第四条（节选）　提倡十八周岁至五十五周岁的健康公民自愿献血；
地方行动与政策成效分开记录
-/
def check_652dc64df345_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["提倡"], "十八周岁至五十五周岁的健康公民自愿献血"⟩
theorem rule_652dc64df345_4 (e : Evidence) (f : String → Fact) :
    ((review check_652dc64df345_4 e).1 = .recorded ↔
      check_652dc64df345_4.verbs ≠ [] ∧ e.scope check_652dc64df345_4.context = .yes ∧
      e.sameSubject check_652dc64df345_4.subject = .yes ∧
      ∀ v ∈ check_652dc64df345_4.verbs, e.measure v check_652dc64df345_4.subject = .yes) ∧
    review check_652dc64df345_4 {e with outcome := f} = ((review check_652dc64df345_4 e).1, f check_652dc64df345_4.subject) :=
  ⟨recorded_iff check_652dc64df345_4 e, outcome_independent check_652dc64df345_4 e f⟩
example : tests check_652dc64df345_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三十二条（节选）　推广使用国家统一的建设工程合同示范文本。
地方行动与政策成效分开记录
-/
def check_f1f575bc8621_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "使用国家统一的建设工程合同示范文本"⟩
theorem rule_f1f575bc8621_32 (e : Evidence) (f : String → Fact) :
    ((review check_f1f575bc8621_32 e).1 = .recorded ↔
      check_f1f575bc8621_32.verbs ≠ [] ∧ e.scope check_f1f575bc8621_32.context = .yes ∧
      e.sameSubject check_f1f575bc8621_32.subject = .yes ∧
      ∀ v ∈ check_f1f575bc8621_32.verbs, e.measure v check_f1f575bc8621_32.subject = .yes) ∧
    review check_f1f575bc8621_32 {e with outcome := f} = ((review check_f1f575bc8621_32 e).1, f check_f1f575bc8621_32.subject) :=
  ⟨recorded_iff check_f1f575bc8621_32 e, outcome_independent check_f1f575bc8621_32 e f⟩
example : tests check_f1f575bc8621_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三十五条（节选）　实行建筑企业资质审查制度。
地方行动与政策成效分开记录
-/
def check_f1f575bc8621_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "建筑企业资质审查制度"⟩
theorem rule_f1f575bc8621_35 (e : Evidence) (f : String → Fact) :
    ((review check_f1f575bc8621_35 e).1 = .recorded ↔
      check_f1f575bc8621_35.verbs ≠ [] ∧ e.scope check_f1f575bc8621_35.context = .yes ∧
      e.sameSubject check_f1f575bc8621_35.subject = .yes ∧
      ∀ v ∈ check_f1f575bc8621_35.verbs, e.measure v check_f1f575bc8621_35.subject = .yes) ∧
    review check_f1f575bc8621_35 {e with outcome := f} = ((review check_f1f575bc8621_35 e).1, f check_f1f575bc8621_35.subject) :=
  ⟨recorded_iff check_f1f575bc8621_35 e, outcome_independent check_f1f575bc8621_35 e f⟩
example : tests check_f1f575bc8621_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第二十八条（节选）　逐步推行火化区内提倡遗体在乡村公益性墓地深埋，地面不留水泥、石块等建筑的坟头。
地方行动与政策成效分开记录
-/
def check_a5d48e7916ba_28 : Rule :=
  ⟨"逐步", ["推行"], "火化区内提倡遗体在乡村公益性墓地深埋，地面不留水泥、石块等建筑的坟头"⟩
theorem rule_a5d48e7916ba_28 (e : Evidence) (f : String → Fact) :
    ((review check_a5d48e7916ba_28 e).1 = .recorded ↔
      check_a5d48e7916ba_28.verbs ≠ [] ∧ e.scope check_a5d48e7916ba_28.context = .yes ∧
      e.sameSubject check_a5d48e7916ba_28.subject = .yes ∧
      ∀ v ∈ check_a5d48e7916ba_28.verbs, e.measure v check_a5d48e7916ba_28.subject = .yes) ∧
    review check_a5d48e7916ba_28 {e with outcome := f} = ((review check_a5d48e7916ba_28 e).1, f check_a5d48e7916ba_28.subject) :=
  ⟨recorded_iff check_a5d48e7916ba_28 e, outcome_independent check_a5d48e7916ba_28 e f⟩
example : tests check_a5d48e7916ba_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第十一条（节选）　支持和鼓励民营资本依法参与国有企业混合所有制改革；
同一事项的两项地方行动记录
-/
def check_e1daa62f07b2_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持", "鼓励"], "民营资本依法参与国有企业混合所有制改革"⟩
theorem rule_e1daa62f07b2_11 (e : Evidence) (f : String → Fact) :
    ((review check_e1daa62f07b2_11 e).1 = .recorded ↔
      check_e1daa62f07b2_11.verbs ≠ [] ∧ e.scope check_e1daa62f07b2_11.context = .yes ∧
      e.sameSubject check_e1daa62f07b2_11.subject = .yes ∧
      ∀ v ∈ check_e1daa62f07b2_11.verbs, e.measure v check_e1daa62f07b2_11.subject = .yes) ∧
    review check_e1daa62f07b2_11 {e with outcome := f} = ((review check_e1daa62f07b2_11 e).1, f check_e1daa62f07b2_11.subject) :=
  ⟨recorded_iff check_e1daa62f07b2_11 e, outcome_independent check_e1daa62f07b2_11 e f⟩
example : tests check_e1daa62f07b2_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第六条（节选）　鼓励和支持气象科学技术研究、气象科学知识普及，培养气象人才，推广先进的气象科学技术，保护气象科技成果，加强气象合作与交流，发展气象信息产业，提高气象工作水平。
同一事项的两项地方行动记录
-/
def check_7934e130489a_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "气象科学技术研究、气象科学知识普及，培养气象人才，推广先进的气象科学技术，保护气象科技成果，加强气象合作与交流，发展气象信息产业，提高气象工作水平"⟩
theorem rule_7934e130489a_6 (e : Evidence) (f : String → Fact) :
    ((review check_7934e130489a_6 e).1 = .recorded ↔
      check_7934e130489a_6.verbs ≠ [] ∧ e.scope check_7934e130489a_6.context = .yes ∧
      e.sameSubject check_7934e130489a_6.subject = .yes ∧
      ∀ v ∈ check_7934e130489a_6.verbs, e.measure v check_7934e130489a_6.subject = .yes) ∧
    review check_7934e130489a_6 {e with outcome := f} = ((review check_7934e130489a_6 e).1, f check_7934e130489a_6.subject) :=
  ⟨recorded_iff check_7934e130489a_6 e, outcome_independent check_7934e130489a_6 e f⟩
example : tests check_7934e130489a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第四十九条（节选）　建立健全生态产品价值考核机制。
地方行动与政策成效分开记录
-/
def check_2f965052cd82_49 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "生态产品价值考核机制"⟩
theorem rule_2f965052cd82_49 (e : Evidence) (f : String → Fact) :
    ((review check_2f965052cd82_49 e).1 = .recorded ↔
      check_2f965052cd82_49.verbs ≠ [] ∧ e.scope check_2f965052cd82_49.context = .yes ∧
      e.sameSubject check_2f965052cd82_49.subject = .yes ∧
      ∀ v ∈ check_2f965052cd82_49.verbs, e.measure v check_2f965052cd82_49.subject = .yes) ∧
    review check_2f965052cd82_49 {e with outcome := f} = ((review check_2f965052cd82_49 e).1, f check_2f965052cd82_49.subject) :=
  ⟨recorded_iff check_2f965052cd82_49 e, outcome_independent check_2f965052cd82_49 e f⟩
example : tests check_2f965052cd82_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第六十二条（节选）　实行领导干部自然资源资产离任审计制度。
地方行动与政策成效分开记录
-/
def check_2f965052cd82_62 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "领导干部自然资源资产离任审计制度"⟩
theorem rule_2f965052cd82_62 (e : Evidence) (f : String → Fact) :
    ((review check_2f965052cd82_62 e).1 = .recorded ↔
      check_2f965052cd82_62.verbs ≠ [] ∧ e.scope check_2f965052cd82_62.context = .yes ∧
      e.sameSubject check_2f965052cd82_62.subject = .yes ∧
      ∀ v ∈ check_2f965052cd82_62.verbs, e.measure v check_2f965052cd82_62.subject = .yes) ∧
    review check_2f965052cd82_62 {e with outcome := f} = ((review check_2f965052cd82_62 e).1, f check_2f965052cd82_62.subject) :=
  ⟨recorded_iff check_2f965052cd82_62 e, outcome_independent check_2f965052cd82_62 e f⟩
example : tests check_2f965052cd82_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第三十一条（节选）　鼓励勤劳致富，促进就业创业，引导劳动者通过劳动增加收入，保障机会公平，消除影响平等就业的不合理限制和就业歧视。
地方行动与政策成效分开记录
-/
def check_968e59c30dc9_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "勤劳致富，促进就业创业，引导劳动者通过劳动增加收入，保障机会公平，消除影响平等就业的不合理限制和就业歧视"⟩
theorem rule_968e59c30dc9_31 (e : Evidence) (f : String → Fact) :
    ((review check_968e59c30dc9_31 e).1 = .recorded ↔
      check_968e59c30dc9_31.verbs ≠ [] ∧ e.scope check_968e59c30dc9_31.context = .yes ∧
      e.sameSubject check_968e59c30dc9_31.subject = .yes ∧
      ∀ v ∈ check_968e59c30dc9_31.verbs, e.measure v check_968e59c30dc9_31.subject = .yes) ∧
    review check_968e59c30dc9_31 {e with outcome := f} = ((review check_968e59c30dc9_31 e).1, f check_968e59c30dc9_31.subject) :=
  ⟨recorded_iff check_968e59c30dc9_31 e, outcome_independent check_968e59c30dc9_31 e f⟩
example : tests check_968e59c30dc9_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
