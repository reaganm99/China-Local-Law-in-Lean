import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二十四条（节选）　推动检测维修、生物医药、软件信息、管理咨询、数据服务、文化创意等服务外包业务发展。
地方行动与政策成效分开记录
-/
def check_717d784f77f3_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "检测维修、生物医药、软件信息、管理咨询、数据服务、文化创意等服务外包业务发展"⟩
theorem rule_717d784f77f3_24 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_24 e).1 = .recorded ↔
      check_717d784f77f3_24.verbs ≠ [] ∧ e.scope check_717d784f77f3_24.context = .yes ∧
      e.sameSubject check_717d784f77f3_24.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_24.verbs, e.measure v check_717d784f77f3_24.subject = .yes) ∧
    review check_717d784f77f3_24 {e with outcome := f} = ((review check_717d784f77f3_24 e).1, f check_717d784f77f3_24.subject) :=
  ⟨recorded_iff check_717d784f77f3_24 e, outcome_independent check_717d784f77f3_24 e f⟩
example : tests check_717d784f77f3_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第三十四条（节选）　省级以下国有创投企业实行国有资产评估报告事后备案制，简化其股权投资退出程序。
地方行动与政策成效分开记录
-/
def check_717d784f77f3_34 : Rule :=
  ⟨"省级以下国有创投企业", ["实行"], "国有资产评估报告事后备案制，简化其股权投资退出程序"⟩
theorem rule_717d784f77f3_34 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_34 e).1 = .recorded ↔
      check_717d784f77f3_34.verbs ≠ [] ∧ e.scope check_717d784f77f3_34.context = .yes ∧
      e.sameSubject check_717d784f77f3_34.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_34.verbs, e.measure v check_717d784f77f3_34.subject = .yes) ∧
    review check_717d784f77f3_34 {e with outcome := f} = ((review check_717d784f77f3_34 e).1, f check_717d784f77f3_34.subject) :=
  ⟨recorded_iff check_717d784f77f3_34 e, outcome_independent check_717d784f77f3_34 e f⟩
example : tests check_717d784f77f3_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第四十一条（节选）　建立便利化的知识产权公共服务平台，发展知识产权服务业。
地方行动与政策成效分开记录
-/
def check_717d784f77f3_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "便利化的知识产权公共服务平台，发展知识产权服务业"⟩
theorem rule_717d784f77f3_41 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_41 e).1 = .recorded ↔
      check_717d784f77f3_41.verbs ≠ [] ∧ e.scope check_717d784f77f3_41.context = .yes ∧
      e.sameSubject check_717d784f77f3_41.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_41.verbs, e.measure v check_717d784f77f3_41.subject = .yes) ∧
    review check_717d784f77f3_41 {e with outcome := f} = ((review check_717d784f77f3_41 e).1, f check_717d784f77f3_41.subject) :=
  ⟨recorded_iff check_717d784f77f3_41 e, outcome_independent check_717d784f77f3_41 e f⟩
example : tests check_717d784f77f3_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第十七条（节选）　加快沿海经济带资本市场发展，健全金融市场体系，优化金融运行环境，鼓励金融机构进行金融产品、技术、服务、组织形式等方面的创新。
地方行动与政策成效分开记录
-/
def check_0021bdbda01c_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "沿海经济带资本市场发展，健全金融市场体系，优化金融运行环境，鼓励金融机构进行金融产品、技术、服务、组织形式等方面的创新"⟩
theorem rule_0021bdbda01c_17 (e : Evidence) (f : String → Fact) :
    ((review check_0021bdbda01c_17 e).1 = .recorded ↔
      check_0021bdbda01c_17.verbs ≠ [] ∧ e.scope check_0021bdbda01c_17.context = .yes ∧
      e.sameSubject check_0021bdbda01c_17.subject = .yes ∧
      ∀ v ∈ check_0021bdbda01c_17.verbs, e.measure v check_0021bdbda01c_17.subject = .yes) ∧
    review check_0021bdbda01c_17 {e with outcome := f} = ((review check_0021bdbda01c_17 e).1, f check_0021bdbda01c_17.subject) :=
  ⟨recorded_iff check_0021bdbda01c_17 e, outcome_independent check_0021bdbda01c_17 e f⟩
example : tests check_0021bdbda01c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第九条（节选）　支持社会力量举办中医医疗机构，支持有资质的中医专业技术人员开办中医门诊部、中医诊所。
地方行动与政策成效分开记录
-/
def check_83c1cf6cfbdb_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "社会力量举办中医医疗机构，支持有资质的中医专业技术人员开办中医门诊部、中医诊所"⟩
theorem rule_83c1cf6cfbdb_9 (e : Evidence) (f : String → Fact) :
    ((review check_83c1cf6cfbdb_9 e).1 = .recorded ↔
      check_83c1cf6cfbdb_9.verbs ≠ [] ∧ e.scope check_83c1cf6cfbdb_9.context = .yes ∧
      e.sameSubject check_83c1cf6cfbdb_9.subject = .yes ∧
      ∀ v ∈ check_83c1cf6cfbdb_9.verbs, e.measure v check_83c1cf6cfbdb_9.subject = .yes) ∧
    review check_83c1cf6cfbdb_9 {e with outcome := f} = ((review check_83c1cf6cfbdb_9 e).1, f check_83c1cf6cfbdb_9.subject) :=
  ⟨recorded_iff check_83c1cf6cfbdb_9 e, outcome_independent check_83c1cf6cfbdb_9 e f⟩
example : tests check_83c1cf6cfbdb_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第十六条（节选）　支持中医重点专科建设，合理布局中医重点专科资源，在骨伤、肛肠、儿科、皮肤科、妇科、针灸、推拿和心脑血管病、脾胃病、肾病等领域打造中医优势专科群，对重点专科在科学研究、人才培养、设施设备投入等方面予以扶持。
地方行动与政策成效分开记录
-/
def check_83c1cf6cfbdb_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "中医重点专科建设，合理布局中医重点专科资源，在骨伤、肛肠、儿科、皮肤科、妇科、针灸、推拿和心脑血管病、脾胃病、肾病等领域打造中医优势专科群，对重点专科在科学研究、人才培养、设施设备投入等方面予以扶持"⟩
theorem rule_83c1cf6cfbdb_16 (e : Evidence) (f : String → Fact) :
    ((review check_83c1cf6cfbdb_16 e).1 = .recorded ↔
      check_83c1cf6cfbdb_16.verbs ≠ [] ∧ e.scope check_83c1cf6cfbdb_16.context = .yes ∧
      e.sameSubject check_83c1cf6cfbdb_16.subject = .yes ∧
      ∀ v ∈ check_83c1cf6cfbdb_16.verbs, e.measure v check_83c1cf6cfbdb_16.subject = .yes) ∧
    review check_83c1cf6cfbdb_16 {e with outcome := f} = ((review check_83c1cf6cfbdb_16 e).1, f check_83c1cf6cfbdb_16.subject) :=
  ⟨recorded_iff check_83c1cf6cfbdb_16 e, outcome_independent check_83c1cf6cfbdb_16 e f⟩
example : tests check_83c1cf6cfbdb_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第四十条（节选）　支持企业、医疗机构、高等学校、科研机构等协同创新，以产业链、服务链布局创新链，完善中医药产学研一体化创新模式，自主研发或者基于中医药经典名方、验方、秘方开发中药新药，加大中成药二次开发力度，培育具有竞争力的中药品牌。
地方行动与政策成效分开记录
-/
def check_83c1cf6cfbdb_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业、医疗机构、高等学校、科研机构等协同创新，以产业链、服务链布局创新链，完善中医药产学研一体化创新模式，自主研发或者基于中医药经典名方、验方、秘方开发中药新药，加大中成药二次开发力度，培育具有竞争力的中药品牌"⟩
theorem rule_83c1cf6cfbdb_40 (e : Evidence) (f : String → Fact) :
    ((review check_83c1cf6cfbdb_40 e).1 = .recorded ↔
      check_83c1cf6cfbdb_40.verbs ≠ [] ∧ e.scope check_83c1cf6cfbdb_40.context = .yes ∧
      e.sameSubject check_83c1cf6cfbdb_40.subject = .yes ∧
      ∀ v ∈ check_83c1cf6cfbdb_40.verbs, e.measure v check_83c1cf6cfbdb_40.subject = .yes) ∧
    review check_83c1cf6cfbdb_40 {e with outcome := f} = ((review check_83c1cf6cfbdb_40 e).1, f check_83c1cf6cfbdb_40.subject) :=
  ⟨recorded_iff check_83c1cf6cfbdb_40 e, outcome_independent check_83c1cf6cfbdb_40 e f⟩
example : tests check_83c1cf6cfbdb_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第三十四条（节选）　建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，完善自治、法治、德治相结合的乡村社会治理体系，构建共建共治共享的社会治理格局，建设充满活力、和谐有序的善治乡村。
地方行动与政策成效分开记录
-/
def check_eb0bbe4c8b6d_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，完善自治、法治、德治相结合的乡村社会治理体系，构建共建共治共享的社会治理格局，建设充满活力、和谐有序的善治乡村"⟩
theorem rule_eb0bbe4c8b6d_34 (e : Evidence) (f : String → Fact) :
    ((review check_eb0bbe4c8b6d_34 e).1 = .recorded ↔
      check_eb0bbe4c8b6d_34.verbs ≠ [] ∧ e.scope check_eb0bbe4c8b6d_34.context = .yes ∧
      e.sameSubject check_eb0bbe4c8b6d_34.subject = .yes ∧
      ∀ v ∈ check_eb0bbe4c8b6d_34.verbs, e.measure v check_eb0bbe4c8b6d_34.subject = .yes) ∧
    review check_eb0bbe4c8b6d_34 {e with outcome := f} = ((review check_eb0bbe4c8b6d_34 e).1, f check_eb0bbe4c8b6d_34.subject) :=
  ⟨recorded_iff check_eb0bbe4c8b6d_34 e, outcome_independent check_eb0bbe4c8b6d_34 e f⟩
example : tests check_eb0bbe4c8b6d_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志、保障人民权益。
地方行动与政策成效分开记录
-/
def check_fce6857bffaa_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志、保障人民权益"⟩
theorem rule_fce6857bffaa_3 (e : Evidence) (f : String → Fact) :
    ((review check_fce6857bffaa_3 e).1 = .recorded ↔
      check_fce6857bffaa_3.verbs ≠ [] ∧ e.scope check_fce6857bffaa_3.context = .yes ∧
      e.sameSubject check_fce6857bffaa_3.subject = .yes ∧
      ∀ v ∈ check_fce6857bffaa_3.verbs, e.measure v check_fce6857bffaa_3.subject = .yes) ∧
    review check_fce6857bffaa_3 {e with outcome := f} = ((review check_fce6857bffaa_3 e).1, f check_fce6857bffaa_3.subject) :=
  ⟨recorded_iff check_fce6857bffaa_3 e, outcome_independent check_fce6857bffaa_3 e f⟩
example : tests check_fce6857bffaa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_43e1d2b81e64_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_43e1d2b81e64_3 (e : Evidence) (f : String → Fact) :
    ((review check_43e1d2b81e64_3 e).1 = .recorded ↔
      check_43e1d2b81e64_3.verbs ≠ [] ∧ e.scope check_43e1d2b81e64_3.context = .yes ∧
      e.sameSubject check_43e1d2b81e64_3.subject = .yes ∧
      ∀ v ∈ check_43e1d2b81e64_3.verbs, e.measure v check_43e1d2b81e64_3.subject = .yes) ∧
    review check_43e1d2b81e64_3 {e with outcome := f} = ((review check_43e1d2b81e64_3 e).1, f check_43e1d2b81e64_3.subject) :=
  ⟨recorded_iff check_43e1d2b81e64_3 e, outcome_independent check_43e1d2b81e64_3 e f⟩
example : tests check_43e1d2b81e64_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第十八条（节选）　积极推动建立项目管家制度，及时协调并帮助解决项目报批、建设和生产经营中的相关问题，帮助企业在项目实施过程中提高办事效率。
地方行动与政策成效分开记录
-/
def check_40647c718fb4_18 : Rule :=
  ⟨"积极", ["推动"], "建立项目管家制度，及时协调并帮助解决项目报批、建设和生产经营中的相关问题，帮助企业在项目实施过程中提高办事效率"⟩
theorem rule_40647c718fb4_18 (e : Evidence) (f : String → Fact) :
    ((review check_40647c718fb4_18 e).1 = .recorded ↔
      check_40647c718fb4_18.verbs ≠ [] ∧ e.scope check_40647c718fb4_18.context = .yes ∧
      e.sameSubject check_40647c718fb4_18.subject = .yes ∧
      ∀ v ∈ check_40647c718fb4_18.verbs, e.measure v check_40647c718fb4_18.subject = .yes) ∧
    review check_40647c718fb4_18 {e with outcome := f} = ((review check_40647c718fb4_18 e).1, f check_40647c718fb4_18.subject) :=
  ⟨recorded_iff check_40647c718fb4_18 e, outcome_independent check_40647c718fb4_18 e f⟩
example : tests check_40647c718fb4_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第二十条（节选）　进一步提升服务效能，提高网上办理比例，推动一般事项不见面、复杂事项一次办，方便企业和公众办事创业。
地方行动与政策成效分开记录
-/
def check_40647c718fb4_20 : Rule :=
  ⟨"进一步", ["提升"], "服务效能，提高网上办理比例，推动一般事项不见面、复杂事项一次办，方便企业和公众办事创业"⟩
theorem rule_40647c718fb4_20 (e : Evidence) (f : String → Fact) :
    ((review check_40647c718fb4_20 e).1 = .recorded ↔
      check_40647c718fb4_20.verbs ≠ [] ∧ e.scope check_40647c718fb4_20.context = .yes ∧
      e.sameSubject check_40647c718fb4_20.subject = .yes ∧
      ∀ v ∈ check_40647c718fb4_20.verbs, e.measure v check_40647c718fb4_20.subject = .yes) ∧
    review check_40647c718fb4_20 {e with outcome := f} = ((review check_40647c718fb4_20 e).1, f check_40647c718fb4_20.subject) :=
  ⟨recorded_iff check_40647c718fb4_20 e, outcome_independent check_40647c718fb4_20 e f⟩
example : tests check_40647c718fb4_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第五条（节选）　实行地名申请、登记和审核、批准制度。
地方行动与政策成效分开记录
-/
def check_30a7c90e68c7_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "地名申请、登记和审核、批准制度"⟩
theorem rule_30a7c90e68c7_5 (e : Evidence) (f : String → Fact) :
    ((review check_30a7c90e68c7_5 e).1 = .recorded ↔
      check_30a7c90e68c7_5.verbs ≠ [] ∧ e.scope check_30a7c90e68c7_5.context = .yes ∧
      e.sameSubject check_30a7c90e68c7_5.subject = .yes ∧
      ∀ v ∈ check_30a7c90e68c7_5.verbs, e.measure v check_30a7c90e68c7_5.subject = .yes) ∧
    review check_30a7c90e68c7_5 {e with outcome := f} = ((review check_30a7c90e68c7_5 e).1, f check_30a7c90e68c7_5.subject) :=
  ⟨recorded_iff check_30a7c90e68c7_5 e, outcome_independent check_30a7c90e68c7_5 e f⟩
example : tests check_30a7c90e68c7_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三十二条（节选）　建立政府投入、社会举办者投入、家庭合理分担的学前教育投入保障机制。
地方行动与政策成效分开记录
-/
def check_c9f258317277_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "政府投入、社会举办者投入、家庭合理分担的学前教育投入保障机制"⟩
theorem rule_c9f258317277_32 (e : Evidence) (f : String → Fact) :
    ((review check_c9f258317277_32 e).1 = .recorded ↔
      check_c9f258317277_32.verbs ≠ [] ∧ e.scope check_c9f258317277_32.context = .yes ∧
      e.sameSubject check_c9f258317277_32.subject = .yes ∧
      ∀ v ∈ check_c9f258317277_32.verbs, e.measure v check_c9f258317277_32.subject = .yes) ∧
    review check_c9f258317277_32 {e with outcome := f} = ((review check_c9f258317277_32 e).1, f check_c9f258317277_32.subject) :=
  ⟨recorded_iff check_c9f258317277_32 e, outcome_independent check_c9f258317277_32 e f⟩
example : tests check_c9f258317277_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第十七条（节选）　建立体现增加知识价值的收入分配机制，对从事基础性研究、农业和社会公益研究等研发周期较长的人员，收入分配实行分类调节，通过优化工资结构，稳步提高基本工资收入，加大对重大科技创新成果的绩效奖励力度，建立健全后续科技成果转化收益反馈机制。
地方行动与政策成效分开记录
-/
def check_41c39ffe8a20_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "体现增加知识价值的收入分配机制，对从事基础性研究、农业和社会公益研究等研发周期较长的人员，收入分配实行分类调节，通过优化工资结构，稳步提高基本工资收入，加大对重大科技创新成果的绩效奖励力度，建立健全后续科技成果转化收益反馈机制"⟩
theorem rule_41c39ffe8a20_17 (e : Evidence) (f : String → Fact) :
    ((review check_41c39ffe8a20_17 e).1 = .recorded ↔
      check_41c39ffe8a20_17.verbs ≠ [] ∧ e.scope check_41c39ffe8a20_17.context = .yes ∧
      e.sameSubject check_41c39ffe8a20_17.subject = .yes ∧
      ∀ v ∈ check_41c39ffe8a20_17.verbs, e.measure v check_41c39ffe8a20_17.subject = .yes) ∧
    review check_41c39ffe8a20_17 {e with outcome := f} = ((review check_41c39ffe8a20_17 e).1, f check_41c39ffe8a20_17.subject) :=
  ⟨recorded_iff check_41c39ffe8a20_17 e, outcome_independent check_41c39ffe8a20_17 e f⟩
example : tests check_41c39ffe8a20_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第四条（节选）　市、县人民政府在卫生行政部门设立无偿献血办事机构，负责本行政区域内的献血日常工作。
地方行动与政策成效分开记录
-/
def check_cb6714bc0a13_4 : Rule :=
  ⟨"市、县人民政府在卫生行政部门", ["设立"], "无偿献血办事机构，负责本行政区域内的献血日常工作"⟩
theorem rule_cb6714bc0a13_4 (e : Evidence) (f : String → Fact) :
    ((review check_cb6714bc0a13_4 e).1 = .recorded ↔
      check_cb6714bc0a13_4.verbs ≠ [] ∧ e.scope check_cb6714bc0a13_4.context = .yes ∧
      e.sameSubject check_cb6714bc0a13_4.subject = .yes ∧
      ∀ v ∈ check_cb6714bc0a13_4.verbs, e.measure v check_cb6714bc0a13_4.subject = .yes) ∧
    review check_cb6714bc0a13_4 {e with outcome := f} = ((review check_cb6714bc0a13_4 e).1, f check_cb6714bc0a13_4.subject) :=
  ⟨recorded_iff check_cb6714bc0a13_4 e, outcome_independent check_cb6714bc0a13_4 e f⟩
example : tests check_cb6714bc0a13_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第八条（节选）　加强农业科学技术研究开发和推广应用。
地方行动与政策成效分开记录
-/
def check_6624395082bc_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "农业科学技术研究开发和推广应用"⟩
theorem rule_6624395082bc_8 (e : Evidence) (f : String → Fact) :
    ((review check_6624395082bc_8 e).1 = .recorded ↔
      check_6624395082bc_8.verbs ≠ [] ∧ e.scope check_6624395082bc_8.context = .yes ∧
      e.sameSubject check_6624395082bc_8.subject = .yes ∧
      ∀ v ∈ check_6624395082bc_8.verbs, e.measure v check_6624395082bc_8.subject = .yes) ∧
    review check_6624395082bc_8 {e with outcome := f} = ((review check_6624395082bc_8 e).1, f check_6624395082bc_8.subject) :=
  ⟨recorded_iff check_6624395082bc_8 e, outcome_independent check_6624395082bc_8 e f⟩
example : tests check_6624395082bc_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第十条（节选）　加强农业技术推广服务。
地方行动与政策成效分开记录
-/
def check_6624395082bc_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "农业技术推广服务"⟩
theorem rule_6624395082bc_10 (e : Evidence) (f : String → Fact) :
    ((review check_6624395082bc_10 e).1 = .recorded ↔
      check_6624395082bc_10.verbs ≠ [] ∧ e.scope check_6624395082bc_10.context = .yes ∧
      e.sameSubject check_6624395082bc_10.subject = .yes ∧
      ∀ v ∈ check_6624395082bc_10.verbs, e.measure v check_6624395082bc_10.subject = .yes) ∧
    review check_6624395082bc_10 {e with outcome := f} = ((review check_6624395082bc_10 e).1, f check_6624395082bc_10.subject) :=
  ⟨recorded_iff check_6624395082bc_10 e, outcome_independent check_6624395082bc_10 e f⟩
example : tests check_6624395082bc_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第四十五条（节选）　加强智力引进工作，鼓励从境外和省外引进需要的各类科学技术人员。
地方行动与政策成效分开记录
-/
def check_6624395082bc_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "智力引进工作，鼓励从境外和省外引进需要的各类科学技术人员"⟩
theorem rule_6624395082bc_45 (e : Evidence) (f : String → Fact) :
    ((review check_6624395082bc_45 e).1 = .recorded ↔
      check_6624395082bc_45.verbs ≠ [] ∧ e.scope check_6624395082bc_45.context = .yes ∧
      e.sameSubject check_6624395082bc_45.subject = .yes ∧
      ∀ v ∈ check_6624395082bc_45.verbs, e.measure v check_6624395082bc_45.subject = .yes) ∧
    review check_6624395082bc_45 {e with outcome := f} = ((review check_6624395082bc_45 e).1, f check_6624395082bc_45.subject) :=
  ⟨recorded_iff check_6624395082bc_45 e, outcome_independent check_6624395082bc_45 e f⟩
example : tests check_6624395082bc_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第四十六条（节选）　建立政府拨款、银行贷款、单位自筹、引进外资、发行股票、债券和社会捐赠等多渠道科学技术经费投入体系。
地方行动与政策成效分开记录
-/
def check_6624395082bc_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "政府拨款、银行贷款、单位自筹、引进外资、发行股票、债券和社会捐赠等多渠道科学技术经费投入体系"⟩
theorem rule_6624395082bc_46 (e : Evidence) (f : String → Fact) :
    ((review check_6624395082bc_46 e).1 = .recorded ↔
      check_6624395082bc_46.verbs ≠ [] ∧ e.scope check_6624395082bc_46.context = .yes ∧
      e.sameSubject check_6624395082bc_46.subject = .yes ∧
      ∀ v ∈ check_6624395082bc_46.verbs, e.measure v check_6624395082bc_46.subject = .yes) ∧
    review check_6624395082bc_46 {e with outcome := f} = ((review check_6624395082bc_46 e).1, f check_6624395082bc_46.subject) :=
  ⟨recorded_iff check_6624395082bc_46 e, outcome_independent check_6624395082bc_46 e f⟩
example : tests check_6624395082bc_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第六条（节选）　县级以上精神文明建设工作机构统筹推进本行政区域内的文明行为促进工作，承担文明行为促进工作的规划指导、组织协调、督促检查等职责。
地方行动与政策成效分开记录
-/
def check_20b8f0a91543_6 : Rule :=
  ⟨"县级以上精神文明建设工作机构", ["统筹"], "推进本行政区域内的文明行为促进工作，承担文明行为促进工作的规划指导、组织协调、督促检查等职责"⟩
theorem rule_20b8f0a91543_6 (e : Evidence) (f : String → Fact) :
    ((review check_20b8f0a91543_6 e).1 = .recorded ↔
      check_20b8f0a91543_6.verbs ≠ [] ∧ e.scope check_20b8f0a91543_6.context = .yes ∧
      e.sameSubject check_20b8f0a91543_6.subject = .yes ∧
      ∀ v ∈ check_20b8f0a91543_6.verbs, e.measure v check_20b8f0a91543_6.subject = .yes) ∧
    review check_20b8f0a91543_6 {e with outcome := f} = ((review check_20b8f0a91543_6 e).1, f check_20b8f0a91543_6.subject) :=
  ⟨recorded_iff check_20b8f0a91543_6 e, outcome_independent check_20b8f0a91543_6 e f⟩
example : tests check_20b8f0a91543_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第十七条（节选）　鼓励和支持单位或者个人建立林木种子生产基地，提倡林木种子生产与品种选育、经营相结合，推动林木种子生产的专业化和产业化。
同一事项的两项地方行动记录
-/
def check_ad0f5e45c51b_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "单位或者个人建立林木种子生产基地，提倡林木种子生产与品种选育、经营相结合，推动林木种子生产的专业化和产业化"⟩
theorem rule_ad0f5e45c51b_17 (e : Evidence) (f : String → Fact) :
    ((review check_ad0f5e45c51b_17 e).1 = .recorded ↔
      check_ad0f5e45c51b_17.verbs ≠ [] ∧ e.scope check_ad0f5e45c51b_17.context = .yes ∧
      e.sameSubject check_ad0f5e45c51b_17.subject = .yes ∧
      ∀ v ∈ check_ad0f5e45c51b_17.verbs, e.measure v check_ad0f5e45c51b_17.subject = .yes) ∧
    review check_ad0f5e45c51b_17 {e with outcome := f} = ((review check_ad0f5e45c51b_17 e).1, f check_ad0f5e45c51b_17.subject) :=
  ⟨recorded_iff check_ad0f5e45c51b_17 e, outcome_independent check_ad0f5e45c51b_17 e f⟩
example : tests check_ad0f5e45c51b_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第十五条（节选）　建立重点排污单位自行监测与环境质量监测原始数据全面直传上报制度。
地方行动与政策成效分开记录
-/
def check_759fe2726129_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "重点排污单位自行监测与环境质量监测原始数据全面直传上报制度"⟩
theorem rule_759fe2726129_15 (e : Evidence) (f : String → Fact) :
    ((review check_759fe2726129_15 e).1 = .recorded ↔
      check_759fe2726129_15.verbs ≠ [] ∧ e.scope check_759fe2726129_15.context = .yes ∧
      e.sameSubject check_759fe2726129_15.subject = .yes ∧
      ∀ v ∈ check_759fe2726129_15.verbs, e.measure v check_759fe2726129_15.subject = .yes) ∧
    review check_759fe2726129_15 {e with outcome := f} = ((review check_759fe2726129_15 e).1, f check_759fe2726129_15.subject) :=
  ⟨recorded_iff check_759fe2726129_15 e, outcome_independent check_759fe2726129_15 e f⟩
example : tests check_759fe2726129_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第五条（节选）　建立健全以户口管理为基础、治安管理为重点、劳动管理为纽带、其他管理相配套的管理机制和流动人口的管理、教育、服务体系。
地方行动与政策成效分开记录
-/
def check_b3c01b660b25_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "以户口管理为基础、治安管理为重点、劳动管理为纽带、其他管理相配套的管理机制和流动人口的管理、教育、服务体系"⟩
theorem rule_b3c01b660b25_5 (e : Evidence) (f : String → Fact) :
    ((review check_b3c01b660b25_5 e).1 = .recorded ↔
      check_b3c01b660b25_5.verbs ≠ [] ∧ e.scope check_b3c01b660b25_5.context = .yes ∧
      e.sameSubject check_b3c01b660b25_5.subject = .yes ∧
      ∀ v ∈ check_b3c01b660b25_5.verbs, e.measure v check_b3c01b660b25_5.subject = .yes) ∧
    review check_b3c01b660b25_5 {e with outcome := f} = ((review check_b3c01b660b25_5 e).1, f check_b3c01b660b25_5.subject) :=
  ⟨recorded_iff check_b3c01b660b25_5 e, outcome_independent check_b3c01b660b25_5 e f⟩
example : tests check_b3c01b660b25_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四十条（节选）　鼓励保险公司承保火灾公众责任保险。
地方行动与政策成效分开记录
-/
def check_7de84bb45287_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "保险公司承保火灾公众责任保险"⟩
theorem rule_7de84bb45287_40 (e : Evidence) (f : String → Fact) :
    ((review check_7de84bb45287_40 e).1 = .recorded ↔
      check_7de84bb45287_40.verbs ≠ [] ∧ e.scope check_7de84bb45287_40.context = .yes ∧
      e.sameSubject check_7de84bb45287_40.subject = .yes ∧
      ∀ v ∈ check_7de84bb45287_40.verbs, e.measure v check_7de84bb45287_40.subject = .yes) ∧
    review check_7de84bb45287_40 {e with outcome := f} = ((review check_7de84bb45287_40 e).1, f check_7de84bb45287_40.subject) :=
  ⟨recorded_iff check_7de84bb45287_40 e, outcome_independent check_7de84bb45287_40 e f⟩
example : tests check_7de84bb45287_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第二十三条（节选）　鼓励各类社会组织参与社会事务、维护公共利益、救助困难群众、帮教特殊人群、预防违法犯罪，支持行业协会、商会等社会组织发挥对其成员行为引导、规则约束、权益维护的行业自律和专业服务功能。
地方行动与政策成效分开记录
-/
def check_6eb7027b236e_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "各类社会组织参与社会事务、维护公共利益、救助困难群众、帮教特殊人群、预防违法犯罪，支持行业协会、商会等社会组织发挥对其成员行为引导、规则约束、权益维护的行业自律和专业服务功能"⟩
theorem rule_6eb7027b236e_23 (e : Evidence) (f : String → Fact) :
    ((review check_6eb7027b236e_23 e).1 = .recorded ↔
      check_6eb7027b236e_23.verbs ≠ [] ∧ e.scope check_6eb7027b236e_23.context = .yes ∧
      e.sameSubject check_6eb7027b236e_23.subject = .yes ∧
      ∀ v ∈ check_6eb7027b236e_23.verbs, e.measure v check_6eb7027b236e_23.subject = .yes) ∧
    review check_6eb7027b236e_23 {e with outcome := f} = ((review check_6eb7027b236e_23 e).1, f check_6eb7027b236e_23.subject) :=
  ⟨recorded_iff check_6eb7027b236e_23 e, outcome_independent check_6eb7027b236e_23 e f⟩
example : tests check_6eb7027b236e_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第六条（节选）　建立稳定支持机制，推动高等院校、科研机构、企业以及科技人员面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，开展基础研究和应用基础研究。
地方行动与政策成效分开记录
-/
def check_7cb127f765c1_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "稳定支持机制，推动高等院校、科研机构、企业以及科技人员面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，开展基础研究和应用基础研究"⟩
theorem rule_7cb127f765c1_6 (e : Evidence) (f : String → Fact) :
    ((review check_7cb127f765c1_6 e).1 = .recorded ↔
      check_7cb127f765c1_6.verbs ≠ [] ∧ e.scope check_7cb127f765c1_6.context = .yes ∧
      e.sameSubject check_7cb127f765c1_6.subject = .yes ∧
      ∀ v ∈ check_7cb127f765c1_6.verbs, e.measure v check_7cb127f765c1_6.subject = .yes) ∧
    review check_7cb127f765c1_6 {e with outcome := f} = ((review check_7cb127f765c1_6 e).1, f check_7cb127f765c1_6.subject) :=
  ⟨recorded_iff check_7cb127f765c1_6 e, outcome_independent check_7cb127f765c1_6 e f⟩
example : tests check_7cb127f765c1_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第九条（节选）　强化企业创新主体地位，发挥企业家在技术创新中的重要作用，健全以企业为主体、市场为导向、产学研深度融合的技术创新体系，支持企业成为技术创新决策、研发投入、科研组织、成果转化的主体，保护各类企业平等获取科技创新资源。
地方行动与政策成效分开记录
-/
def check_7cb127f765c1_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["强化"], "企业创新主体地位，发挥企业家在技术创新中的重要作用，健全以企业为主体、市场为导向、产学研深度融合的技术创新体系，支持企业成为技术创新决策、研发投入、科研组织、成果转化的主体，保护各类企业平等获取科技创新资源"⟩
theorem rule_7cb127f765c1_9 (e : Evidence) (f : String → Fact) :
    ((review check_7cb127f765c1_9 e).1 = .recorded ↔
      check_7cb127f765c1_9.verbs ≠ [] ∧ e.scope check_7cb127f765c1_9.context = .yes ∧
      e.sameSubject check_7cb127f765c1_9.subject = .yes ∧
      ∀ v ∈ check_7cb127f765c1_9.verbs, e.measure v check_7cb127f765c1_9.subject = .yes) ∧
    review check_7cb127f765c1_9 {e with outcome := f} = ((review check_7cb127f765c1_9 e).1, f check_7cb127f765c1_9.subject) :=
  ⟨recorded_iff check_7cb127f765c1_9 e, outcome_independent check_7cb127f765c1_9 e f⟩
example : tests check_7cb127f765c1_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第十四条（节选）　支持科技型中小企业和高新技术企业创新发展，加强对雏鹰、瞪羚、独角兽企业的政策和资金支持，引育核心技术能力突出、集成创新能力强的创新型领军企业。
地方行动与政策成效分开记录
-/
def check_7cb127f765c1_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "科技型中小企业和高新技术企业创新发展，加强对雏鹰、瞪羚、独角兽企业的政策和资金支持，引育核心技术能力突出、集成创新能力强的创新型领军企业"⟩
theorem rule_7cb127f765c1_14 (e : Evidence) (f : String → Fact) :
    ((review check_7cb127f765c1_14 e).1 = .recorded ↔
      check_7cb127f765c1_14.verbs ≠ [] ∧ e.scope check_7cb127f765c1_14.context = .yes ∧
      e.sameSubject check_7cb127f765c1_14.subject = .yes ∧
      ∀ v ∈ check_7cb127f765c1_14.verbs, e.measure v check_7cb127f765c1_14.subject = .yes) ∧
    review check_7cb127f765c1_14 {e with outcome := f} = ((review check_7cb127f765c1_14 e).1, f check_7cb127f765c1_14.subject) :=
  ⟨recorded_iff check_7cb127f765c1_14 e, outcome_independent check_7cb127f765c1_14 e f⟩
example : tests check_7cb127f765c1_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第二十七条（节选）　加大应用场景开放力度，支持在公共安全、公共交通、医疗健康、文化教育、生态环境、综合能源利用等领域应用新技术、新模式、新产品，提升城市治理的科学化、智能化水平。
地方行动与政策成效分开记录
-/
def check_7cb127f765c1_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "应用场景开放力度，支持在公共安全、公共交通、医疗健康、文化教育、生态环境、综合能源利用等领域应用新技术、新模式、新产品，提升城市治理的科学化、智能化水平"⟩
theorem rule_7cb127f765c1_27 (e : Evidence) (f : String → Fact) :
    ((review check_7cb127f765c1_27 e).1 = .recorded ↔
      check_7cb127f765c1_27.verbs ≠ [] ∧ e.scope check_7cb127f765c1_27.context = .yes ∧
      e.sameSubject check_7cb127f765c1_27.subject = .yes ∧
      ∀ v ∈ check_7cb127f765c1_27.verbs, e.measure v check_7cb127f765c1_27.subject = .yes) ∧
    review check_7cb127f765c1_27 {e with outcome := f} = ((review check_7cb127f765c1_27 e).1, f check_7cb127f765c1_27.subject) :=
  ⟨recorded_iff check_7cb127f765c1_27 e, outcome_independent check_7cb127f765c1_27 e f⟩
example : tests check_7cb127f765c1_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第三十条（节选）　加强战略科技人才、科技领军人才、女性科技人才、青年科技人才培养，完善科技人才发现和推荐机制。
地方行动与政策成效分开记录
-/
def check_7cb127f765c1_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "战略科技人才、科技领军人才、女性科技人才、青年科技人才培养，完善科技人才发现和推荐机制"⟩
theorem rule_7cb127f765c1_30 (e : Evidence) (f : String → Fact) :
    ((review check_7cb127f765c1_30 e).1 = .recorded ↔
      check_7cb127f765c1_30.verbs ≠ [] ∧ e.scope check_7cb127f765c1_30.context = .yes ∧
      e.sameSubject check_7cb127f765c1_30.subject = .yes ∧
      ∀ v ∈ check_7cb127f765c1_30.verbs, e.measure v check_7cb127f765c1_30.subject = .yes) ∧
    review check_7cb127f765c1_30 {e with outcome := f} = ((review check_7cb127f765c1_30 e).1, f check_7cb127f765c1_30.subject) :=
  ⟨recorded_iff check_7cb127f765c1_30 e, outcome_independent check_7cb127f765c1_30 e f⟩
example : tests check_7cb127f765c1_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四十四条（节选）　建立健全科技安全工作协调机制，加强科技安全制度建设，提高维护科技安全的能力，强化重点产业供应链安全保障，防范化解科技领域重大风险。
地方行动与政策成效分开记录
-/
def check_7cb127f765c1_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "科技安全工作协调机制，加强科技安全制度建设，提高维护科技安全的能力，强化重点产业供应链安全保障，防范化解科技领域重大风险"⟩
theorem rule_7cb127f765c1_44 (e : Evidence) (f : String → Fact) :
    ((review check_7cb127f765c1_44 e).1 = .recorded ↔
      check_7cb127f765c1_44.verbs ≠ [] ∧ e.scope check_7cb127f765c1_44.context = .yes ∧
      e.sameSubject check_7cb127f765c1_44.subject = .yes ∧
      ∀ v ∈ check_7cb127f765c1_44.verbs, e.measure v check_7cb127f765c1_44.subject = .yes) ∧
    review check_7cb127f765c1_44 {e with outcome := f} = ((review check_7cb127f765c1_44 e).1, f check_7cb127f765c1_44.subject) :=
  ⟨recorded_iff check_7cb127f765c1_44 e, outcome_independent check_7cb127f765c1_44 e f⟩
example : tests check_7cb127f765c1_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第三条（节选）　省、市、县人民政府设立应急总指挥部，统一领导、协调本行政区域内的应急管理工作。
地方行动与政策成效分开记录
-/
def check_d8ce8b1f2201_3 : Rule :=
  ⟨"省、市、县人民政府", ["设立"], "应急总指挥部，统一领导、协调本行政区域内的应急管理工作"⟩
theorem rule_d8ce8b1f2201_3 (e : Evidence) (f : String → Fact) :
    ((review check_d8ce8b1f2201_3 e).1 = .recorded ↔
      check_d8ce8b1f2201_3.verbs ≠ [] ∧ e.scope check_d8ce8b1f2201_3.context = .yes ∧
      e.sameSubject check_d8ce8b1f2201_3.subject = .yes ∧
      ∀ v ∈ check_d8ce8b1f2201_3.verbs, e.measure v check_d8ce8b1f2201_3.subject = .yes) ∧
    review check_d8ce8b1f2201_3 {e with outcome := f} = ((review check_d8ce8b1f2201_3 e).1, f check_d8ce8b1f2201_3.subject) :=
  ⟨recorded_iff check_d8ce8b1f2201_3 e, outcome_independent check_d8ce8b1f2201_3 e f⟩
example : tests check_d8ce8b1f2201_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
