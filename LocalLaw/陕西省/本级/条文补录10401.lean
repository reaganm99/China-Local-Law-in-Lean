import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二十八条（节选）　支持符合条件的民营资本和外国资本在自贸试验区内设立独资或者合资法人金融机构总部、分支机构以及各类基金管理公司，支持符合条件的发起人在自贸试验区内设立金融租赁、汽车金融、消费金融和企业集团财务公司等非银行金融机构。
工作措施与目标分列核对
-/
def check_614625c854e5_28 : Rule :=
  ⟨"", ["支持"], "符合条件的民营资本和外国资本在自贸试验区内设立独资或者合资法人金融机构总部、分支机构以及各类基金管理公司，支持符合条件的发起人在自贸试验区内设立金融租赁、汽车金融、消费金融和企业集团财务公司等非银行金融机构"⟩
theorem rule_614625c854e5_28 (e : Evidence) (f : String → Fact) :
    ((review check_614625c854e5_28 e).1 = .recorded ↔
      check_614625c854e5_28.verbs ≠ [] ∧ e.scope check_614625c854e5_28.context = .yes ∧
      e.sameSubject check_614625c854e5_28.subject = .yes ∧
      ∀ v ∈ check_614625c854e5_28.verbs, e.measure v check_614625c854e5_28.subject = .yes) ∧
    review check_614625c854e5_28 {e with outcome := f} = ((review check_614625c854e5_28 e).1, f check_614625c854e5_28.subject) :=
  ⟨recorded_iff check_614625c854e5_28 e, outcome_independent check_614625c854e5_28 e f⟩
example : tests check_614625c854e5_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第三十八条（节选）　自贸试验区应当发挥中欧班列（西安）国际运输功能，支持其提升运营规模、效率和质量。
工作措施与目标分列核对
-/
def check_614625c854e5_38 : Rule :=
  ⟨"自贸试验区应当", ["发挥"], "中欧班列（西安）国际运输功能，支持其提升运营规模、效率和质量"⟩
theorem rule_614625c854e5_38 (e : Evidence) (f : String → Fact) :
    ((review check_614625c854e5_38 e).1 = .recorded ↔
      check_614625c854e5_38.verbs ≠ [] ∧ e.scope check_614625c854e5_38.context = .yes ∧
      e.sameSubject check_614625c854e5_38.subject = .yes ∧
      ∀ v ∈ check_614625c854e5_38.verbs, e.measure v check_614625c854e5_38.subject = .yes) ∧
    review check_614625c854e5_38 {e with outcome := f} = ((review check_614625c854e5_38 e).1, f check_614625c854e5_38.subject) :=
  ⟨recorded_iff check_614625c854e5_38 e, outcome_independent check_614625c854e5_38 e f⟩
example : tests check_614625c854e5_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六十四条（节选）　自贸试验区实行公平审查制度，依法保护自贸试验区内各类市场主体的平等地位和发展权利。
工作措施与目标分列核对
-/
def check_614625c854e5_64 : Rule :=
  ⟨"自贸试验区", ["实行"], "公平审查制度，依法保护自贸试验区内各类市场主体的平等地位和发展权利"⟩
theorem rule_614625c854e5_64 (e : Evidence) (f : String → Fact) :
    ((review check_614625c854e5_64 e).1 = .recorded ↔
      check_614625c854e5_64.verbs ≠ [] ∧ e.scope check_614625c854e5_64.context = .yes ∧
      e.sameSubject check_614625c854e5_64.subject = .yes ∧
      ∀ v ∈ check_614625c854e5_64.verbs, e.measure v check_614625c854e5_64.subject = .yes) ∧
    review check_614625c854e5_64 {e with outcome := f} = ((review check_614625c854e5_64 e).1, f check_614625c854e5_64.subject) :=
  ⟨recorded_iff check_614625c854e5_64 e, outcome_independent check_614625c854e5_64 e f⟩
example : tests check_614625c854e5_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第九条（节选）　鼓励支持单位和个人将发明创造及时申请中国以及外国专利。
工作措施与目标分列核对
-/
def check_f7f5119d8a14_9 : Rule :=
  ⟨"", ["鼓励"], "支持单位和个人将发明创造及时申请中国以及外国专利"⟩
theorem rule_f7f5119d8a14_9 (e : Evidence) (f : String → Fact) :
    ((review check_f7f5119d8a14_9 e).1 = .recorded ↔
      check_f7f5119d8a14_9.verbs ≠ [] ∧ e.scope check_f7f5119d8a14_9.context = .yes ∧
      e.sameSubject check_f7f5119d8a14_9.subject = .yes ∧
      ∀ v ∈ check_f7f5119d8a14_9.verbs, e.measure v check_f7f5119d8a14_9.subject = .yes) ∧
    review check_f7f5119d8a14_9 {e with outcome := f} = ((review check_f7f5119d8a14_9 e).1, f check_f7f5119d8a14_9.subject) :=
  ⟨recorded_iff check_f7f5119d8a14_9 e, outcome_independent check_f7f5119d8a14_9 e f⟩
example : tests check_f7f5119d8a14_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第三十三条（节选）　财政、税务部门依法实施财务监督和税收征管，指导、帮助个体工商户和私营企业建立健全财务会计制度，培训财会管理人员，扶持其发展生产经营。
工作措施与目标分列核对
-/
def check_2b3f3302ce0d_33 : Rule :=
  ⟨"财政、税务部门依法", ["实施"], "财务监督和税收征管，指导、帮助个体工商户和私营企业建立健全财务会计制度，培训财会管理人员，扶持其发展生产经营"⟩
theorem rule_2b3f3302ce0d_33 (e : Evidence) (f : String → Fact) :
    ((review check_2b3f3302ce0d_33 e).1 = .recorded ↔
      check_2b3f3302ce0d_33.verbs ≠ [] ∧ e.scope check_2b3f3302ce0d_33.context = .yes ∧
      e.sameSubject check_2b3f3302ce0d_33.subject = .yes ∧
      ∀ v ∈ check_2b3f3302ce0d_33.verbs, e.measure v check_2b3f3302ce0d_33.subject = .yes) ∧
    review check_2b3f3302ce0d_33 {e with outcome := f} = ((review check_2b3f3302ce0d_33 e).1, f check_2b3f3302ce0d_33.subject) :=
  ⟨recorded_iff check_2b3f3302ce0d_33 e, outcome_independent check_2b3f3302ce0d_33 e f⟩
example : tests check_2b3f3302ce0d_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第三条（节选）　乡镇人民代表大会实行民主集中制原则，集体行使职权。
工作措施与目标分列核对
-/
def check_3a51a5bc3d4f_3 : Rule :=
  ⟨"乡镇人民代表大会", ["实行"], "民主集中制原则，集体行使职权"⟩
theorem rule_3a51a5bc3d4f_3 (e : Evidence) (f : String → Fact) :
    ((review check_3a51a5bc3d4f_3 e).1 = .recorded ↔
      check_3a51a5bc3d4f_3.verbs ≠ [] ∧ e.scope check_3a51a5bc3d4f_3.context = .yes ∧
      e.sameSubject check_3a51a5bc3d4f_3.subject = .yes ∧
      ∀ v ∈ check_3a51a5bc3d4f_3.verbs, e.measure v check_3a51a5bc3d4f_3.subject = .yes) ∧
    review check_3a51a5bc3d4f_3 {e with outcome := f} = ((review check_3a51a5bc3d4f_3 e).1, f check_3a51a5bc3d4f_3.subject) :=
  ⟨recorded_iff check_3a51a5bc3d4f_3 e, outcome_independent check_3a51a5bc3d4f_3 e f⟩
example : tests check_3a51a5bc3d4f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第四条（节选）　哲学社会科学工作主管部门统筹哲学社会科学队伍和研究力量，组织实施发展规划，管理社会科学基金，加强有组织科研，推动哲学社会科学协同创新。
工作措施与目标分列核对
-/
def check_e73d1826ba70_4 : Rule :=
  ⟨"哲学社会科学工作主管部门", ["统筹"], "哲学社会科学队伍和研究力量，组织实施发展规划，管理社会科学基金，加强有组织科研，推动哲学社会科学协同创新"⟩
theorem rule_e73d1826ba70_4 (e : Evidence) (f : String → Fact) :
    ((review check_e73d1826ba70_4 e).1 = .recorded ↔
      check_e73d1826ba70_4.verbs ≠ [] ∧ e.scope check_e73d1826ba70_4.context = .yes ∧
      e.sameSubject check_e73d1826ba70_4.subject = .yes ∧
      ∀ v ∈ check_e73d1826ba70_4.verbs, e.measure v check_e73d1826ba70_4.subject = .yes) ∧
    review check_e73d1826ba70_4 {e with outcome := f} = ((review check_e73d1826ba70_4 e).1, f check_e73d1826ba70_4.subject) :=
  ⟨recorded_iff check_e73d1826ba70_4 e, outcome_independent check_e73d1826ba70_4 e f⟩
example : tests check_e73d1826ba70_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第十八条（节选）　省人民政府统筹地方金融发展与稳定，落实国家重大战略决策和本省有关部署，推动普惠金融、绿色金融、科创金融等融合发展，促进地方金融区域协同发展和交流合作，增强金融服务实体经济能力。
工作措施与目标分列核对
-/
def check_7c3dff007c0a_18 : Rule :=
  ⟨"省人民政府", ["统筹"], "地方金融发展与稳定，落实国家重大战略决策和本省有关部署，推动普惠金融、绿色金融、科创金融等融合发展，促进地方金融区域协同发展和交流合作，增强金融服务实体经济能力"⟩
theorem rule_7c3dff007c0a_18 (e : Evidence) (f : String → Fact) :
    ((review check_7c3dff007c0a_18 e).1 = .recorded ↔
      check_7c3dff007c0a_18.verbs ≠ [] ∧ e.scope check_7c3dff007c0a_18.context = .yes ∧
      e.sameSubject check_7c3dff007c0a_18.subject = .yes ∧
      ∀ v ∈ check_7c3dff007c0a_18.verbs, e.measure v check_7c3dff007c0a_18.subject = .yes) ∧
    review check_7c3dff007c0a_18 {e with outcome := f} = ((review check_7c3dff007c0a_18 e).1, f check_7c3dff007c0a_18.subject) :=
  ⟨recorded_iff check_7c3dff007c0a_18 e, outcome_independent check_7c3dff007c0a_18 e f⟩
example : tests check_7c3dff007c0a_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第三十二条（节选）　鼓励社会资金投资建设公共停车场，鼓励综合利用地下空间等建设公共停车场，推广应用智能化、信息化手段管理停车场。
工作措施与目标分列核对
-/
def check_36bb073df22f_32 : Rule :=
  ⟨"", ["鼓励"], "社会资金投资建设公共停车场，鼓励综合利用地下空间等建设公共停车场，推广应用智能化、信息化手段管理停车场"⟩
theorem rule_36bb073df22f_32 (e : Evidence) (f : String → Fact) :
    ((review check_36bb073df22f_32 e).1 = .recorded ↔
      check_36bb073df22f_32.verbs ≠ [] ∧ e.scope check_36bb073df22f_32.context = .yes ∧
      e.sameSubject check_36bb073df22f_32.subject = .yes ∧
      ∀ v ∈ check_36bb073df22f_32.verbs, e.measure v check_36bb073df22f_32.subject = .yes) ∧
    review check_36bb073df22f_32 {e with outcome := f} = ((review check_36bb073df22f_32 e).1, f check_36bb073df22f_32.subject) :=
  ⟨recorded_iff check_36bb073df22f_32 e, outcome_independent check_36bb073df22f_32 e f⟩
example : tests check_36bb073df22f_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第十条（节选）　政府鼓励支持地下管线科学技术研究和创新，推广新技术、新材料和新工艺，提高地下管线的规划、建设和管理水平。
工作措施与目标分列核对
-/
def check_9243aba48f93_10 : Rule :=
  ⟨"政府", ["鼓励"], "支持地下管线科学技术研究和创新，推广新技术、新材料和新工艺，提高地下管线的规划、建设和管理水平"⟩
theorem rule_9243aba48f93_10 (e : Evidence) (f : String → Fact) :
    ((review check_9243aba48f93_10 e).1 = .recorded ↔
      check_9243aba48f93_10.verbs ≠ [] ∧ e.scope check_9243aba48f93_10.context = .yes ∧
      e.sameSubject check_9243aba48f93_10.subject = .yes ∧
      ∀ v ∈ check_9243aba48f93_10.verbs, e.measure v check_9243aba48f93_10.subject = .yes) ∧
    review check_9243aba48f93_10 {e with outcome := f} = ((review check_9243aba48f93_10 e).1, f check_9243aba48f93_10.subject) :=
  ⟨recorded_iff check_9243aba48f93_10 e, outcome_independent check_9243aba48f93_10 e f⟩
example : tests check_9243aba48f93_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第三十五条（节选）　县级以上人民政府采取有利于煤炭清洁利用、能源转化的经济、技术政策和措施，鼓励坑口发电和煤层气、煤矸石、粉煤灰、炉渣资源的综合利用。
工作措施与目标分列核对
-/
def check_580eaeaf8397_35 : Rule :=
  ⟨"县级以上人民政府", ["采取"], "有利于煤炭清洁利用、能源转化的经济、技术政策和措施，鼓励坑口发电和煤层气、煤矸石、粉煤灰、炉渣资源的综合利用"⟩
theorem rule_580eaeaf8397_35 (e : Evidence) (f : String → Fact) :
    ((review check_580eaeaf8397_35 e).1 = .recorded ↔
      check_580eaeaf8397_35.verbs ≠ [] ∧ e.scope check_580eaeaf8397_35.context = .yes ∧
      e.sameSubject check_580eaeaf8397_35.subject = .yes ∧
      ∀ v ∈ check_580eaeaf8397_35.verbs, e.measure v check_580eaeaf8397_35.subject = .yes) ∧
    review check_580eaeaf8397_35 {e with outcome := f} = ((review check_580eaeaf8397_35 e).1, f check_580eaeaf8397_35.subject) :=
  ⟨recorded_iff check_580eaeaf8397_35 e, outcome_independent check_580eaeaf8397_35 e f⟩
example : tests check_580eaeaf8397_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第三十二条（节选）　鼓励和引导民间资本、境外资本建立各类风险投资机构，为中小企业技术创新、科技成果转化提供资金支持。
两项措施逐项核对
-/
def check_4bdb5d66fb2b_32 : Rule :=
  ⟨"", ["鼓励", "引导"], "民间资本、境外资本建立各类风险投资机构，为中小企业技术创新、科技成果转化提供资金支持"⟩
theorem rule_4bdb5d66fb2b_32 (e : Evidence) (f : String → Fact) :
    ((review check_4bdb5d66fb2b_32 e).1 = .recorded ↔
      check_4bdb5d66fb2b_32.verbs ≠ [] ∧ e.scope check_4bdb5d66fb2b_32.context = .yes ∧
      e.sameSubject check_4bdb5d66fb2b_32.subject = .yes ∧
      ∀ v ∈ check_4bdb5d66fb2b_32.verbs, e.measure v check_4bdb5d66fb2b_32.subject = .yes) ∧
    review check_4bdb5d66fb2b_32 {e with outcome := f} = ((review check_4bdb5d66fb2b_32 e).1, f check_4bdb5d66fb2b_32.subject) :=
  ⟨recorded_iff check_4bdb5d66fb2b_32 e, outcome_independent check_4bdb5d66fb2b_32 e f⟩
example : tests check_4bdb5d66fb2b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第三十九条（节选）　县级以上有关部门支持中小企业取得质量管理体系认证、环境管理体系认证、测量管理体系认证和产品认证等标准认证，提升市场竞争力。
工作措施与目标分列核对
-/
def check_4bdb5d66fb2b_39 : Rule :=
  ⟨"县级以上有关部门", ["支持"], "中小企业取得质量管理体系认证、环境管理体系认证、测量管理体系认证和产品认证等标准认证，提升市场竞争力"⟩
theorem rule_4bdb5d66fb2b_39 (e : Evidence) (f : String → Fact) :
    ((review check_4bdb5d66fb2b_39 e).1 = .recorded ↔
      check_4bdb5d66fb2b_39.verbs ≠ [] ∧ e.scope check_4bdb5d66fb2b_39.context = .yes ∧
      e.sameSubject check_4bdb5d66fb2b_39.subject = .yes ∧
      ∀ v ∈ check_4bdb5d66fb2b_39.verbs, e.measure v check_4bdb5d66fb2b_39.subject = .yes) ∧
    review check_4bdb5d66fb2b_39 {e with outcome := f} = ((review check_4bdb5d66fb2b_39 e).1, f check_4bdb5d66fb2b_39.subject) :=
  ⟨recorded_iff check_4bdb5d66fb2b_39 e, outcome_independent check_4bdb5d66fb2b_39 e f⟩
example : tests check_4bdb5d66fb2b_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第二十八条（节选）　鼓励和支持妇女创新创业创造，依法保障妇女在创业过程中的政策支持、职业发展、技能培训等方面的合法权益。
两项措施逐项核对
-/
def check_14f4b20b85f3_28 : Rule :=
  ⟨"", ["鼓励", "支持"], "妇女创新创业创造，依法保障妇女在创业过程中的政策支持、职业发展、技能培训等方面的合法权益"⟩
theorem rule_14f4b20b85f3_28 (e : Evidence) (f : String → Fact) :
    ((review check_14f4b20b85f3_28 e).1 = .recorded ↔
      check_14f4b20b85f3_28.verbs ≠ [] ∧ e.scope check_14f4b20b85f3_28.context = .yes ∧
      e.sameSubject check_14f4b20b85f3_28.subject = .yes ∧
      ∀ v ∈ check_14f4b20b85f3_28.verbs, e.measure v check_14f4b20b85f3_28.subject = .yes) ∧
    review check_14f4b20b85f3_28 {e with outcome := f} = ((review check_14f4b20b85f3_28 e).1, f check_14f4b20b85f3_28.subject) :=
  ⟨recorded_iff check_14f4b20b85f3_28 e, outcome_independent check_14f4b20b85f3_28 e f⟩
example : tests check_14f4b20b85f3_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第二十九条（节选）　鼓励依法设立家庭教育基金会或者家庭教育专项基金，支持家庭教育事业发展。
工作措施与目标分列核对
-/
def check_46d9e6c60d7d_29 : Rule :=
  ⟨"", ["鼓励"], "依法设立家庭教育基金会或者家庭教育专项基金，支持家庭教育事业发展"⟩
theorem rule_46d9e6c60d7d_29 (e : Evidence) (f : String → Fact) :
    ((review check_46d9e6c60d7d_29 e).1 = .recorded ↔
      check_46d9e6c60d7d_29.verbs ≠ [] ∧ e.scope check_46d9e6c60d7d_29.context = .yes ∧
      e.sameSubject check_46d9e6c60d7d_29.subject = .yes ∧
      ∀ v ∈ check_46d9e6c60d7d_29.verbs, e.measure v check_46d9e6c60d7d_29.subject = .yes) ∧
    review check_46d9e6c60d7d_29 {e with outcome := f} = ((review check_46d9e6c60d7d_29 e).1, f check_46d9e6c60d7d_29.subject) :=
  ⟨recorded_iff check_46d9e6c60d7d_29 e, outcome_independent check_46d9e6c60d7d_29 e f⟩
example : tests check_46d9e6c60d7d_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第三十六条（节选）　鼓励爱国主义教育基地、博物馆、科技馆、美术馆等公共场馆利用各自优势设计符合未成年人认知特点的教育活动，为其思想教育、社会实践、职业体验等提供支持。
工作措施与目标分列核对
-/
def check_22c5cd8c48b6_36 : Rule :=
  ⟨"", ["鼓励"], "爱国主义教育基地、博物馆、科技馆、美术馆等公共场馆利用各自优势设计符合未成年人认知特点的教育活动，为其思想教育、社会实践、职业体验等提供支持"⟩
theorem rule_22c5cd8c48b6_36 (e : Evidence) (f : String → Fact) :
    ((review check_22c5cd8c48b6_36 e).1 = .recorded ↔
      check_22c5cd8c48b6_36.verbs ≠ [] ∧ e.scope check_22c5cd8c48b6_36.context = .yes ∧
      e.sameSubject check_22c5cd8c48b6_36.subject = .yes ∧
      ∀ v ∈ check_22c5cd8c48b6_36.verbs, e.measure v check_22c5cd8c48b6_36.subject = .yes) ∧
    review check_22c5cd8c48b6_36 {e with outcome := f} = ((review check_22c5cd8c48b6_36 e).1, f check_22c5cd8c48b6_36.subject) :=
  ⟨recorded_iff check_22c5cd8c48b6_36 e, outcome_independent check_22c5cd8c48b6_36 e f⟩
example : tests check_22c5cd8c48b6_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第三十条（节选）　村民委员会实行少数服从多数的民主决策机制和公开透明的原则，建立健全各种工作制度。
工作措施与目标分列核对
-/
def check_30bb1f1dd100_30 : Rule :=
  ⟨"村民委员会", ["实行"], "少数服从多数的民主决策机制和公开透明的原则，建立健全各种工作制度"⟩
theorem rule_30bb1f1dd100_30 (e : Evidence) (f : String → Fact) :
    ((review check_30bb1f1dd100_30 e).1 = .recorded ↔
      check_30bb1f1dd100_30.verbs ≠ [] ∧ e.scope check_30bb1f1dd100_30.context = .yes ∧
      e.sameSubject check_30bb1f1dd100_30.subject = .yes ∧
      ∀ v ∈ check_30bb1f1dd100_30.verbs, e.measure v check_30bb1f1dd100_30.subject = .yes) ∧
    review check_30bb1f1dd100_30 {e with outcome := f} = ((review check_30bb1f1dd100_30 e).1, f check_30bb1f1dd100_30.subject) :=
  ⟨recorded_iff check_30bb1f1dd100_30 e, outcome_independent check_30bb1f1dd100_30 e f⟩
example : tests check_30bb1f1dd100_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第三十条（节选）　政府鼓励、支持用人单位聘用残疾大学生以及有一定技能的二级以上残疾人。
两项措施逐项核对
-/
def check_bed25dc007e5_30 : Rule :=
  ⟨"政府", ["鼓励", "支持"], "用人单位聘用残疾大学生以及有一定技能的二级以上残疾人"⟩
theorem rule_bed25dc007e5_30 (e : Evidence) (f : String → Fact) :
    ((review check_bed25dc007e5_30 e).1 = .recorded ↔
      check_bed25dc007e5_30.verbs ≠ [] ∧ e.scope check_bed25dc007e5_30.context = .yes ∧
      e.sameSubject check_bed25dc007e5_30.subject = .yes ∧
      ∀ v ∈ check_bed25dc007e5_30.verbs, e.measure v check_bed25dc007e5_30.subject = .yes) ∧
    review check_bed25dc007e5_30 {e with outcome := f} = ((review check_bed25dc007e5_30 e).1, f check_bed25dc007e5_30.subject) :=
  ⟨recorded_iff check_bed25dc007e5_30 e, outcome_independent check_bed25dc007e5_30 e f⟩
example : tests check_bed25dc007e5_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第四十一条（节选）　鼓励民营经济组织高层次人才申报国家和省级人才计划，支持民营经济组织引进海内外高层次科技人才、高技能人才和创新创业急需人才。
工作措施与目标分列核对
-/
def check_5824505e4a11_41 : Rule :=
  ⟨"", ["鼓励"], "民营经济组织高层次人才申报国家和省级人才计划，支持民营经济组织引进海内外高层次科技人才、高技能人才和创新创业急需人才"⟩
theorem rule_5824505e4a11_41 (e : Evidence) (f : String → Fact) :
    ((review check_5824505e4a11_41 e).1 = .recorded ↔
      check_5824505e4a11_41.verbs ≠ [] ∧ e.scope check_5824505e4a11_41.context = .yes ∧
      e.sameSubject check_5824505e4a11_41.subject = .yes ∧
      ∀ v ∈ check_5824505e4a11_41.verbs, e.measure v check_5824505e4a11_41.subject = .yes) ∧
    review check_5824505e4a11_41 {e with outcome := f} = ((review check_5824505e4a11_41 e).1, f check_5824505e4a11_41.subject) :=
  ⟨recorded_iff check_5824505e4a11_41 e, outcome_independent check_5824505e4a11_41 e f⟩
example : tests check_5824505e4a11_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第五十七条（节选）　支持民营资本服务经济社会发展，完善资本行为制度规则，依法规范和引导民营资本健康发展，维护社会主义市场经济秩序和社会公共利益。
工作措施与目标分列核对
-/
def check_5824505e4a11_57 : Rule :=
  ⟨"", ["支持"], "民营资本服务经济社会发展，完善资本行为制度规则，依法规范和引导民营资本健康发展，维护社会主义市场经济秩序和社会公共利益"⟩
theorem rule_5824505e4a11_57 (e : Evidence) (f : String → Fact) :
    ((review check_5824505e4a11_57 e).1 = .recorded ↔
      check_5824505e4a11_57.verbs ≠ [] ∧ e.scope check_5824505e4a11_57.context = .yes ∧
      e.sameSubject check_5824505e4a11_57.subject = .yes ∧
      ∀ v ∈ check_5824505e4a11_57.verbs, e.measure v check_5824505e4a11_57.subject = .yes) ∧
    review check_5824505e4a11_57 {e with outcome := f} = ((review check_5824505e4a11_57 e).1, f check_5824505e4a11_57.subject) :=
  ⟨recorded_iff check_5824505e4a11_57 e, outcome_independent check_5824505e4a11_57 e f⟩
example : tests check_5824505e4a11_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第五十条（节选）　县级以上人力资源和社会保障行政部门建立就业困难人员信息数据库，规范就业困难人员申报认定程序，建立台账，开展多种形式的就业服务，帮助就业困难人员实现就业。
工作措施与目标分列核对
-/
def check_561be661a124_50 : Rule :=
  ⟨"县级以上人力资源和社会保障行政部门", ["建立"], "就业困难人员信息数据库，规范就业困难人员申报认定程序，建立台账，开展多种形式的就业服务，帮助就业困难人员实现就业"⟩
theorem rule_561be661a124_50 (e : Evidence) (f : String → Fact) :
    ((review check_561be661a124_50 e).1 = .recorded ↔
      check_561be661a124_50.verbs ≠ [] ∧ e.scope check_561be661a124_50.context = .yes ∧
      e.sameSubject check_561be661a124_50.subject = .yes ∧
      ∀ v ∈ check_561be661a124_50.verbs, e.measure v check_561be661a124_50.subject = .yes) ∧
    review check_561be661a124_50 {e with outcome := f} = ((review check_561be661a124_50 e).1, f check_561be661a124_50.subject) :=
  ⟨recorded_iff check_561be661a124_50 e, outcome_independent check_561be661a124_50 e f⟩
example : tests check_561be661a124_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第四十六条（节选）　县级以上人民政府及其相关部门支持行业协会、生产经营者建立废物信息交流平台，及时发布企业副产品和废物产生、原辅材料供需信息，促进废物交换以及资源循环再生和综合利用。
工作措施与目标分列核对
-/
def check_3d8e0b707c23_46 : Rule :=
  ⟨"县级以上人民政府及其相关部门", ["支持"], "行业协会、生产经营者建立废物信息交流平台，及时发布企业副产品和废物产生、原辅材料供需信息，促进废物交换以及资源循环再生和综合利用"⟩
theorem rule_3d8e0b707c23_46 (e : Evidence) (f : String → Fact) :
    ((review check_3d8e0b707c23_46 e).1 = .recorded ↔
      check_3d8e0b707c23_46.verbs ≠ [] ∧ e.scope check_3d8e0b707c23_46.context = .yes ∧
      e.sameSubject check_3d8e0b707c23_46.subject = .yes ∧
      ∀ v ∈ check_3d8e0b707c23_46.verbs, e.measure v check_3d8e0b707c23_46.subject = .yes) ∧
    review check_3d8e0b707c23_46 {e with outcome := f} = ((review check_3d8e0b707c23_46 e).1, f check_3d8e0b707c23_46.subject) :=
  ⟨recorded_iff check_3d8e0b707c23_46 e, outcome_independent check_3d8e0b707c23_46 e f⟩
example : tests check_3d8e0b707c23_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第七条（节选）　县级以上人民政府鼓励和支持社会力量、民间资本参与水土流失预防和治理，在资金、技术、税收等方面予以扶持，保障水土流失预防和治理参与人的合法权益。
两项措施逐项核对
-/
def check_882d21ad74e2_7 : Rule :=
  ⟨"县级以上人民政府", ["鼓励", "支持"], "社会力量、民间资本参与水土流失预防和治理，在资金、技术、税收等方面予以扶持，保障水土流失预防和治理参与人的合法权益"⟩
theorem rule_882d21ad74e2_7 (e : Evidence) (f : String → Fact) :
    ((review check_882d21ad74e2_7 e).1 = .recorded ↔
      check_882d21ad74e2_7.verbs ≠ [] ∧ e.scope check_882d21ad74e2_7.context = .yes ∧
      e.sameSubject check_882d21ad74e2_7.subject = .yes ∧
      ∀ v ∈ check_882d21ad74e2_7.verbs, e.measure v check_882d21ad74e2_7.subject = .yes) ∧
    review check_882d21ad74e2_7 {e with outcome := f} = ((review check_882d21ad74e2_7 e).1, f check_882d21ad74e2_7.subject) :=
  ⟨recorded_iff check_882d21ad74e2_7 e, outcome_independent check_882d21ad74e2_7 e f⟩
example : tests check_882d21ad74e2_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第六条（节选）　鼓励机关、群团组织、企业事业单位、社会组织和公民参与和支持科学技术进步活动，营造有利于科技创新的社会环境，形成尊重劳动、尊重知识、尊重人才、尊重创造、崇尚科学的社会风尚。
工作措施与目标分列核对
-/
def check_44af9bd304ee_6 : Rule :=
  ⟨"", ["鼓励"], "机关、群团组织、企业事业单位、社会组织和公民参与和支持科学技术进步活动，营造有利于科技创新的社会环境，形成尊重劳动、尊重知识、尊重人才、尊重创造、崇尚科学的社会风尚"⟩
theorem rule_44af9bd304ee_6 (e : Evidence) (f : String → Fact) :
    ((review check_44af9bd304ee_6 e).1 = .recorded ↔
      check_44af9bd304ee_6.verbs ≠ [] ∧ e.scope check_44af9bd304ee_6.context = .yes ∧
      e.sameSubject check_44af9bd304ee_6.subject = .yes ∧
      ∀ v ∈ check_44af9bd304ee_6.verbs, e.measure v check_44af9bd304ee_6.subject = .yes) ∧
    review check_44af9bd304ee_6 {e with outcome := f} = ((review check_44af9bd304ee_6 e).1, f check_44af9bd304ee_6.subject) :=
  ⟨recorded_iff check_44af9bd304ee_6 e, outcome_independent check_44af9bd304ee_6 e f⟩
example : tests check_44af9bd304ee_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第五十三条（节选）　本省加强科技法治化建设和科研作风学风建设，建立和完善科研诚信制度和科技监督体系，健全科技伦理治理体制，营造良好科技创新环境。
工作措施与目标分列核对
-/
def check_44af9bd304ee_53 : Rule :=
  ⟨"本省", ["加强"], "科技法治化建设和科研作风学风建设，建立和完善科研诚信制度和科技监督体系，健全科技伦理治理体制，营造良好科技创新环境"⟩
theorem rule_44af9bd304ee_53 (e : Evidence) (f : String → Fact) :
    ((review check_44af9bd304ee_53 e).1 = .recorded ↔
      check_44af9bd304ee_53.verbs ≠ [] ∧ e.scope check_44af9bd304ee_53.context = .yes ∧
      e.sameSubject check_44af9bd304ee_53.subject = .yes ∧
      ∀ v ∈ check_44af9bd304ee_53.verbs, e.measure v check_44af9bd304ee_53.subject = .yes) ∧
    review check_44af9bd304ee_53 {e with outcome := f} = ((review check_44af9bd304ee_53 e).1, f check_44af9bd304ee_53.subject) :=
  ⟨recorded_iff check_44af9bd304ee_53 e, outcome_independent check_44af9bd304ee_53 e f⟩
example : tests check_44af9bd304ee_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第二十五条（节选）　鼓励支持采用现代科技、信息技术等创新文物展示方式，增强互动性和体验性，利用博物馆资源开展教育教学研学等社会实践活动，发挥文物的公共文化服务和社会教育功能。
工作措施与目标分列核对
-/
def check_b8971c3d0208_25 : Rule :=
  ⟨"", ["鼓励"], "支持采用现代科技、信息技术等创新文物展示方式，增强互动性和体验性，利用博物馆资源开展教育教学研学等社会实践活动，发挥文物的公共文化服务和社会教育功能"⟩
theorem rule_b8971c3d0208_25 (e : Evidence) (f : String → Fact) :
    ((review check_b8971c3d0208_25 e).1 = .recorded ↔
      check_b8971c3d0208_25.verbs ≠ [] ∧ e.scope check_b8971c3d0208_25.context = .yes ∧
      e.sameSubject check_b8971c3d0208_25.subject = .yes ∧
      ∀ v ∈ check_b8971c3d0208_25.verbs, e.measure v check_b8971c3d0208_25.subject = .yes) ∧
    review check_b8971c3d0208_25 {e with outcome := f} = ((review check_b8971c3d0208_25 e).1, f check_b8971c3d0208_25.subject) :=
  ⟨recorded_iff check_b8971c3d0208_25 e, outcome_independent check_b8971c3d0208_25 e f⟩
example : tests check_b8971c3d0208_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第七条（节选）　本省实行食盐定点生产制度。
工作措施与目标分列核对
-/
def check_3dbf31db2e1d_7 : Rule :=
  ⟨"本省", ["实行"], "食盐定点生产制度"⟩
theorem rule_3dbf31db2e1d_7 (e : Evidence) (f : String → Fact) :
    ((review check_3dbf31db2e1d_7 e).1 = .recorded ↔
      check_3dbf31db2e1d_7.verbs ≠ [] ∧ e.scope check_3dbf31db2e1d_7.context = .yes ∧
      e.sameSubject check_3dbf31db2e1d_7.subject = .yes ∧
      ∀ v ∈ check_3dbf31db2e1d_7.verbs, e.measure v check_3dbf31db2e1d_7.subject = .yes) ∧
    review check_3dbf31db2e1d_7 {e with outcome := f} = ((review check_3dbf31db2e1d_7 e).1, f check_3dbf31db2e1d_7.subject) :=
  ⟨recorded_iff check_3dbf31db2e1d_7 e, outcome_independent check_3dbf31db2e1d_7 e f⟩
example : tests check_3dbf31db2e1d_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
