import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第八条（节选）　省、设区的市人民政府支持建立专利评估、交易机构，完善专利交易平台，发展和规范专利交易市场，推进专利交易服务，促进专利技术商品化和产业化。
工作措施与目标分列核对
-/
def check_917fbf72c0e2_8 : Rule :=
  ⟨"省、设区的市人民政府", ["支持"], "建立专利评估、交易机构，完善专利交易平台，发展和规范专利交易市场，推进专利交易服务，促进专利技术商品化和产业化"⟩
theorem rule_917fbf72c0e2_8 (e : Evidence) (f : String → Fact) :
    ((review check_917fbf72c0e2_8 e).1 = .recorded ↔
      check_917fbf72c0e2_8.verbs ≠ [] ∧ e.scope check_917fbf72c0e2_8.context = .yes ∧
      e.sameSubject check_917fbf72c0e2_8.subject = .yes ∧
      ∀ v ∈ check_917fbf72c0e2_8.verbs, e.measure v check_917fbf72c0e2_8.subject = .yes) ∧
    review check_917fbf72c0e2_8 {e with outcome := f} = ((review check_917fbf72c0e2_8 e).1, f check_917fbf72c0e2_8.subject) :=
  ⟨recorded_iff check_917fbf72c0e2_8 e, outcome_independent check_917fbf72c0e2_8 e f⟩
example : tests check_917fbf72c0e2_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第十八条（节选）　常务委员会依法保障代表的权利，支持代表执行代表职务。
工作措施与目标分列核对
-/
def check_091aa65d4696_18 : Rule :=
  ⟨"常务委员会依法", ["保障"], "代表的权利，支持代表执行代表职务"⟩
theorem rule_091aa65d4696_18 (e : Evidence) (f : String → Fact) :
    ((review check_091aa65d4696_18 e).1 = .recorded ↔
      check_091aa65d4696_18.verbs ≠ [] ∧ e.scope check_091aa65d4696_18.context = .yes ∧
      e.sameSubject check_091aa65d4696_18.subject = .yes ∧
      ∀ v ∈ check_091aa65d4696_18.verbs, e.measure v check_091aa65d4696_18.subject = .yes) ∧
    review check_091aa65d4696_18 {e with outcome := f} = ((review check_091aa65d4696_18 e).1, f check_091aa65d4696_18.subject) :=
  ⟨recorded_iff check_091aa65d4696_18 e, outcome_independent check_091aa65d4696_18 e f⟩
example : tests check_091aa65d4696_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第八条（节选）　县级以上人民政府支持开发区和优势企业建设科技成果转化示范基地、示范企业，持续引导企业开展科技成果转化活动。
工作措施与目标分列核对
-/
def check_fdba6997c789_8 : Rule :=
  ⟨"县级以上人民政府", ["支持"], "开发区和优势企业建设科技成果转化示范基地、示范企业，持续引导企业开展科技成果转化活动"⟩
theorem rule_fdba6997c789_8 (e : Evidence) (f : String → Fact) :
    ((review check_fdba6997c789_8 e).1 = .recorded ↔
      check_fdba6997c789_8.verbs ≠ [] ∧ e.scope check_fdba6997c789_8.context = .yes ∧
      e.sameSubject check_fdba6997c789_8.subject = .yes ∧
      ∀ v ∈ check_fdba6997c789_8.verbs, e.measure v check_fdba6997c789_8.subject = .yes) ∧
    review check_fdba6997c789_8 {e with outcome := f} = ((review check_fdba6997c789_8 e).1, f check_fdba6997c789_8.subject) :=
  ⟨recorded_iff check_fdba6997c789_8 e, outcome_independent check_fdba6997c789_8 e f⟩
example : tests check_fdba6997c789_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第九条（节选）　县级以上人民政府及其科学技术、市场监督管理等部门支持企业对新技术、新工艺、新材料、新产品等科技成果制定企业标准，参与地方标准、行业标准、国家标准和国际标准的制定。
工作措施与目标分列核对
-/
def check_fdba6997c789_9 : Rule :=
  ⟨"县级以上人民政府及其科学技术、市场监督管理等部门", ["支持"], "企业对新技术、新工艺、新材料、新产品等科技成果制定企业标准，参与地方标准、行业标准、国家标准和国际标准的制定"⟩
theorem rule_fdba6997c789_9 (e : Evidence) (f : String → Fact) :
    ((review check_fdba6997c789_9 e).1 = .recorded ↔
      check_fdba6997c789_9.verbs ≠ [] ∧ e.scope check_fdba6997c789_9.context = .yes ∧
      e.sameSubject check_fdba6997c789_9.subject = .yes ∧
      ∀ v ∈ check_fdba6997c789_9.verbs, e.measure v check_fdba6997c789_9.subject = .yes) ∧
    review check_fdba6997c789_9 {e with outcome := f} = ((review check_fdba6997c789_9 e).1, f check_fdba6997c789_9.subject) :=
  ⟨recorded_iff check_fdba6997c789_9 e, outcome_independent check_fdba6997c789_9 e f⟩
example : tests check_fdba6997c789_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第十三条（节选）　省人民政府科学技术行政部门开展技术经理人培训，培养技术经理人队伍。
工作措施与目标分列核对
-/
def check_fdba6997c789_13 : Rule :=
  ⟨"省人民政府科学技术行政部门", ["开展"], "技术经理人培训，培养技术经理人队伍"⟩
theorem rule_fdba6997c789_13 (e : Evidence) (f : String → Fact) :
    ((review check_fdba6997c789_13 e).1 = .recorded ↔
      check_fdba6997c789_13.verbs ≠ [] ∧ e.scope check_fdba6997c789_13.context = .yes ∧
      e.sameSubject check_fdba6997c789_13.subject = .yes ∧
      ∀ v ∈ check_fdba6997c789_13.verbs, e.measure v check_fdba6997c789_13.subject = .yes) ∧
    review check_fdba6997c789_13 {e with outcome := f} = ((review check_fdba6997c789_13 e).1, f check_fdba6997c789_13.subject) :=
  ⟨recorded_iff check_fdba6997c789_13 e, outcome_independent check_fdba6997c789_13 e f⟩
example : tests check_fdba6997c789_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第四十二条（节选）　鼓励金融机构为历史文化名城、名镇、名村、街区和历史建筑的保护与发展，创新金融产品，改善金融服务，提供金融支持。
工作措施与目标分列核对
-/
def check_19d203796cb7_42 : Rule :=
  ⟨"", ["鼓励"], "金融机构为历史文化名城、名镇、名村、街区和历史建筑的保护与发展，创新金融产品，改善金融服务，提供金融支持"⟩
theorem rule_19d203796cb7_42 (e : Evidence) (f : String → Fact) :
    ((review check_19d203796cb7_42 e).1 = .recorded ↔
      check_19d203796cb7_42.verbs ≠ [] ∧ e.scope check_19d203796cb7_42.context = .yes ∧
      e.sameSubject check_19d203796cb7_42.subject = .yes ∧
      ∀ v ∈ check_19d203796cb7_42.verbs, e.measure v check_19d203796cb7_42.subject = .yes) ∧
    review check_19d203796cb7_42 {e with outcome := f} = ((review check_19d203796cb7_42 e).1, f check_19d203796cb7_42.subject) :=
  ⟨recorded_iff check_19d203796cb7_42 e, outcome_independent check_19d203796cb7_42 e f⟩
example : tests check_19d203796cb7_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第二条（节选）　本省各级人民代表大会常务委员会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_53cb005f1437_2 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_53cb005f1437_2 (e : Evidence) (f : String → Fact) :
    ((review check_53cb005f1437_2 e).1 = .recorded ↔
      check_53cb005f1437_2.verbs ≠ [] ∧ e.scope check_53cb005f1437_2.context = .yes ∧
      e.sameSubject check_53cb005f1437_2.subject = .yes ∧
      ∀ v ∈ check_53cb005f1437_2.verbs, e.measure v check_53cb005f1437_2.subject = .yes) ∧
    review check_53cb005f1437_2 {e with outcome := f} = ((review check_53cb005f1437_2 e).1, f check_53cb005f1437_2.subject) :=
  ⟨recorded_iff check_53cb005f1437_2 e, outcome_independent check_53cb005f1437_2 e f⟩
example : tests check_53cb005f1437_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第二十一条（节选）　省人民政府建立全省统一的城乡居民养老保险信息管理系统，实现省、市、县、乡镇（街道）、村（社区）实时联网，方便参保人缴费、领取待遇和查询信息。
工作措施与目标分列核对
-/
def check_215eb8c8f34a_21 : Rule :=
  ⟨"省人民政府", ["建立"], "全省统一的城乡居民养老保险信息管理系统，实现省、市、县、乡镇（街道）、村（社区）实时联网，方便参保人缴费、领取待遇和查询信息"⟩
theorem rule_215eb8c8f34a_21 (e : Evidence) (f : String → Fact) :
    ((review check_215eb8c8f34a_21 e).1 = .recorded ↔
      check_215eb8c8f34a_21.verbs ≠ [] ∧ e.scope check_215eb8c8f34a_21.context = .yes ∧
      e.sameSubject check_215eb8c8f34a_21.subject = .yes ∧
      ∀ v ∈ check_215eb8c8f34a_21.verbs, e.measure v check_215eb8c8f34a_21.subject = .yes) ∧
    review check_215eb8c8f34a_21 {e with outcome := f} = ((review check_215eb8c8f34a_21 e).1, f check_215eb8c8f34a_21.subject) :=
  ⟨recorded_iff check_215eb8c8f34a_21 e, outcome_independent check_215eb8c8f34a_21 e f⟩
example : tests check_215eb8c8f34a_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第四条（节选）　外商投资企业的职工依法建立工会组织，开展工会活动。
工作措施与目标分列核对
-/
def check_0fb94d727ff2_4 : Rule :=
  ⟨"外商投资企业的职工依法", ["建立"], "工会组织，开展工会活动"⟩
theorem rule_0fb94d727ff2_4 (e : Evidence) (f : String → Fact) :
    ((review check_0fb94d727ff2_4 e).1 = .recorded ↔
      check_0fb94d727ff2_4.verbs ≠ [] ∧ e.scope check_0fb94d727ff2_4.context = .yes ∧
      e.sameSubject check_0fb94d727ff2_4.subject = .yes ∧
      ∀ v ∈ check_0fb94d727ff2_4.verbs, e.measure v check_0fb94d727ff2_4.subject = .yes) ∧
    review check_0fb94d727ff2_4 {e with outcome := f} = ((review check_0fb94d727ff2_4 e).1, f check_0fb94d727ff2_4.subject) :=
  ⟨recorded_iff check_0fb94d727ff2_4 e, outcome_independent check_0fb94d727ff2_4 e f⟩
example : tests check_0fb94d727ff2_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第十九条（节选）　县级以上的各级人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_7c3410b654ad_19 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会", ["组织"], "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_7c3410b654ad_19 (e : Evidence) (f : String → Fact) :
    ((review check_7c3410b654ad_19 e).1 = .recorded ↔
      check_7c3410b654ad_19.verbs ≠ [] ∧ e.scope check_7c3410b654ad_19.context = .yes ∧
      e.sameSubject check_7c3410b654ad_19.subject = .yes ∧
      ∀ v ∈ check_7c3410b654ad_19.verbs, e.measure v check_7c3410b654ad_19.subject = .yes) ∧
    review check_7c3410b654ad_19 {e with outcome := f} = ((review check_7c3410b654ad_19 e).1, f check_7c3410b654ad_19.subject) :=
  ⟨recorded_iff check_7c3410b654ad_19 e, outcome_independent check_7c3410b654ad_19 e f⟩
example : tests check_7c3410b654ad_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第八条（节选）　本省各级各类学校及其他教育机构实行国家规定的教师资格制度。
工作措施与目标分列核对
-/
def check_5f6d882f3b18_8 : Rule :=
  ⟨"本省各级各类学校及其他教育机构", ["实行"], "国家规定的教师资格制度"⟩
theorem rule_5f6d882f3b18_8 (e : Evidence) (f : String → Fact) :
    ((review check_5f6d882f3b18_8 e).1 = .recorded ↔
      check_5f6d882f3b18_8.verbs ≠ [] ∧ e.scope check_5f6d882f3b18_8.context = .yes ∧
      e.sameSubject check_5f6d882f3b18_8.subject = .yes ∧
      ∀ v ∈ check_5f6d882f3b18_8.verbs, e.measure v check_5f6d882f3b18_8.subject = .yes) ∧
    review check_5f6d882f3b18_8 {e with outcome := f} = ((review check_5f6d882f3b18_8 e).1, f check_5f6d882f3b18_8.subject) :=
  ⟨recorded_iff check_5f6d882f3b18_8 e, outcome_independent check_5f6d882f3b18_8 e f⟩
example : tests check_5f6d882f3b18_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第七条（节选）　鼓励民间组织和个人捐献资产举办民办学校或者支持民办学校的发展。
工作措施与目标分列核对
-/
def check_047247a013ef_7 : Rule :=
  ⟨"", ["鼓励"], "民间组织和个人捐献资产举办民办学校或者支持民办学校的发展"⟩
theorem rule_047247a013ef_7 (e : Evidence) (f : String → Fact) :
    ((review check_047247a013ef_7 e).1 = .recorded ↔
      check_047247a013ef_7.verbs ≠ [] ∧ e.scope check_047247a013ef_7.context = .yes ∧
      e.sameSubject check_047247a013ef_7.subject = .yes ∧
      ∀ v ∈ check_047247a013ef_7.verbs, e.measure v check_047247a013ef_7.subject = .yes) ∧
    review check_047247a013ef_7 {e with outcome := f} = ((review check_047247a013ef_7 e).1, f check_047247a013ef_7.subject) :=
  ⟨recorded_iff check_047247a013ef_7 e, outcome_independent check_047247a013ef_7 e f⟩
example : tests check_047247a013ef_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第三十二条（节选）　鼓励金融机构创新信贷产品和服务模式，支持产教融合型企业融资。
工作措施与目标分列核对
-/
def check_aece02b685da_32 : Rule :=
  ⟨"", ["鼓励"], "金融机构创新信贷产品和服务模式，支持产教融合型企业融资"⟩
theorem rule_aece02b685da_32 (e : Evidence) (f : String → Fact) :
    ((review check_aece02b685da_32 e).1 = .recorded ↔
      check_aece02b685da_32.verbs ≠ [] ∧ e.scope check_aece02b685da_32.context = .yes ∧
      e.sameSubject check_aece02b685da_32.subject = .yes ∧
      ∀ v ∈ check_aece02b685da_32.verbs, e.measure v check_aece02b685da_32.subject = .yes) ∧
    review check_aece02b685da_32 {e with outcome := f} = ((review check_aece02b685da_32 e).1, f check_aece02b685da_32.subject) :=
  ⟨recorded_iff check_aece02b685da_32 e, outcome_independent check_aece02b685da_32 e f⟩
example : tests check_aece02b685da_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第八条（节选）　鼓励企业事业单位、社会团体以及其他组织和个人等社会力量参与和支持本省高等教育事业的改革和发展。
工作措施与目标分列核对
-/
def check_ebe976809862_8 : Rule :=
  ⟨"", ["鼓励"], "企业事业单位、社会团体以及其他组织和个人等社会力量参与和支持本省高等教育事业的改革和发展"⟩
theorem rule_ebe976809862_8 (e : Evidence) (f : String → Fact) :
    ((review check_ebe976809862_8 e).1 = .recorded ↔
      check_ebe976809862_8.verbs ≠ [] ∧ e.scope check_ebe976809862_8.context = .yes ∧
      e.sameSubject check_ebe976809862_8.subject = .yes ∧
      ∀ v ∈ check_ebe976809862_8.verbs, e.measure v check_ebe976809862_8.subject = .yes) ∧
    review check_ebe976809862_8 {e with outcome := f} = ((review check_ebe976809862_8 e).1, f check_ebe976809862_8.subject) :=
  ⟨recorded_iff check_ebe976809862_8 e, outcome_independent check_ebe976809862_8 e f⟩
example : tests check_ebe976809862_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第二十六条（节选）　鼓励自然人、法人和其他组织向志愿服务组织和志愿服务活动提供捐赠、资助，并依法享受税收优惠、资助补贴。
工作措施与目标分列核对
-/
def check_ff656b7e3f30_26 : Rule :=
  ⟨"", ["鼓励"], "自然人、法人和其他组织向志愿服务组织和志愿服务活动提供捐赠、资助，并依法享受税收优惠、资助补贴"⟩
theorem rule_ff656b7e3f30_26 (e : Evidence) (f : String → Fact) :
    ((review check_ff656b7e3f30_26 e).1 = .recorded ↔
      check_ff656b7e3f30_26.verbs ≠ [] ∧ e.scope check_ff656b7e3f30_26.context = .yes ∧
      e.sameSubject check_ff656b7e3f30_26.subject = .yes ∧
      ∀ v ∈ check_ff656b7e3f30_26.verbs, e.measure v check_ff656b7e3f30_26.subject = .yes) ∧
    review check_ff656b7e3f30_26 {e with outcome := f} = ((review check_ff656b7e3f30_26 e).1, f check_ff656b7e3f30_26.subject) :=
  ⟨recorded_iff check_ff656b7e3f30_26 e, outcome_independent check_ff656b7e3f30_26 e f⟩
example : tests check_ff656b7e3f30_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第十九条（节选）　支持培育大数据交易市场，鼓励、支持通过数据交易等方式依法利用政务数据。
工作措施与目标分列核对
-/
def check_85f02f3fc469_19 : Rule :=
  ⟨"", ["支持"], "培育大数据交易市场，鼓励、支持通过数据交易等方式依法利用政务数据"⟩
theorem rule_85f02f3fc469_19 (e : Evidence) (f : String → Fact) :
    ((review check_85f02f3fc469_19 e).1 = .recorded ↔
      check_85f02f3fc469_19.verbs ≠ [] ∧ e.scope check_85f02f3fc469_19.context = .yes ∧
      e.sameSubject check_85f02f3fc469_19.subject = .yes ∧
      ∀ v ∈ check_85f02f3fc469_19.verbs, e.measure v check_85f02f3fc469_19.subject = .yes) ∧
    review check_85f02f3fc469_19 {e with outcome := f} = ((review check_85f02f3fc469_19 e).1, f check_85f02f3fc469_19.subject) :=
  ⟨recorded_iff check_85f02f3fc469_19 e, outcome_independent check_85f02f3fc469_19 e f⟩
example : tests check_85f02f3fc469_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第五十五条（节选）　鼓励和引导金融机构在贷款、政策性融资担保以及其他金融服务等方面对数字经济发展给予支持。
两项措施逐项核对
-/
def check_a5742c337488_55 : Rule :=
  ⟨"", ["鼓励", "引导"], "金融机构在贷款、政策性融资担保以及其他金融服务等方面对数字经济发展给予支持"⟩
theorem rule_a5742c337488_55 (e : Evidence) (f : String → Fact) :
    ((review check_a5742c337488_55 e).1 = .recorded ↔
      check_a5742c337488_55.verbs ≠ [] ∧ e.scope check_a5742c337488_55.context = .yes ∧
      e.sameSubject check_a5742c337488_55.subject = .yes ∧
      ∀ v ∈ check_a5742c337488_55.verbs, e.measure v check_a5742c337488_55.subject = .yes) ∧
    review check_a5742c337488_55 {e with outcome := f} = ((review check_a5742c337488_55 e).1, f check_a5742c337488_55.subject) :=
  ⟨recorded_iff check_a5742c337488_55 e, outcome_independent check_a5742c337488_55 e f⟩
example : tests check_a5742c337488_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第三十八条（节选）　鼓励和支持民营企业实施品牌发展战略，引导民营企业在重点领域和行业打造区域品牌、特色品牌，支持民营企业通过联合、兼并等方式进行品牌整合，提升核心竞争力。
两项措施逐项核对
-/
def check_f5bc3fadea96_38 : Rule :=
  ⟨"", ["鼓励", "支持"], "民营企业实施品牌发展战略，引导民营企业在重点领域和行业打造区域品牌、特色品牌，支持民营企业通过联合、兼并等方式进行品牌整合，提升核心竞争力"⟩
theorem rule_f5bc3fadea96_38 (e : Evidence) (f : String → Fact) :
    ((review check_f5bc3fadea96_38 e).1 = .recorded ↔
      check_f5bc3fadea96_38.verbs ≠ [] ∧ e.scope check_f5bc3fadea96_38.context = .yes ∧
      e.sameSubject check_f5bc3fadea96_38.subject = .yes ∧
      ∀ v ∈ check_f5bc3fadea96_38.verbs, e.measure v check_f5bc3fadea96_38.subject = .yes) ∧
    review check_f5bc3fadea96_38 {e with outcome := f} = ((review check_f5bc3fadea96_38 e).1, f check_f5bc3fadea96_38.subject) :=
  ⟨recorded_iff check_f5bc3fadea96_38 e, outcome_independent check_f5bc3fadea96_38 e f⟩
example : tests check_f5bc3fadea96_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第七条（节选）　本省实行河湖长制。
工作措施与目标分列核对
-/
def check_5fd285067b00_7 : Rule :=
  ⟨"本省", ["实行"], "河湖长制"⟩
theorem rule_5fd285067b00_7 (e : Evidence) (f : String → Fact) :
    ((review check_5fd285067b00_7 e).1 = .recorded ↔
      check_5fd285067b00_7.verbs ≠ [] ∧ e.scope check_5fd285067b00_7.context = .yes ∧
      e.sameSubject check_5fd285067b00_7.subject = .yes ∧
      ∀ v ∈ check_5fd285067b00_7.verbs, e.measure v check_5fd285067b00_7.subject = .yes) ∧
    review check_5fd285067b00_7 {e with outcome := f} = ((review check_5fd285067b00_7 e).1, f check_5fd285067b00_7.subject) :=
  ⟨recorded_iff check_5fd285067b00_7 e, outcome_independent check_5fd285067b00_7 e f⟩
example : tests check_5fd285067b00_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第六十七条（节选）　鼓励工业企业与第三方服务机构、金融资本等合作，推进关键共性绿色低碳技术攻关，支持企业、高等院校、科研机构承担国家和省级绿色低碳重大科技项目。
工作措施与目标分列核对
-/
def check_56943767deaf_67 : Rule :=
  ⟨"", ["鼓励"], "工业企业与第三方服务机构、金融资本等合作，推进关键共性绿色低碳技术攻关，支持企业、高等院校、科研机构承担国家和省级绿色低碳重大科技项目"⟩
theorem rule_56943767deaf_67 (e : Evidence) (f : String → Fact) :
    ((review check_56943767deaf_67 e).1 = .recorded ↔
      check_56943767deaf_67.verbs ≠ [] ∧ e.scope check_56943767deaf_67.context = .yes ∧
      e.sameSubject check_56943767deaf_67.subject = .yes ∧
      ∀ v ∈ check_56943767deaf_67.verbs, e.measure v check_56943767deaf_67.subject = .yes) ∧
    review check_56943767deaf_67 {e with outcome := f} = ((review check_56943767deaf_67 e).1, f check_56943767deaf_67.subject) :=
  ⟨recorded_iff check_56943767deaf_67 e, outcome_independent check_56943767deaf_67 e f⟩
example : tests check_56943767deaf_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第二十五条（节选）　鼓励金融机构对从事社区居家养老服务的机构和个人提供贷款支持。
工作措施与目标分列核对
-/
def check_c63211af4537_25 : Rule :=
  ⟨"", ["鼓励"], "金融机构对从事社区居家养老服务的机构和个人提供贷款支持"⟩
theorem rule_c63211af4537_25 (e : Evidence) (f : String → Fact) :
    ((review check_c63211af4537_25 e).1 = .recorded ↔
      check_c63211af4537_25.verbs ≠ [] ∧ e.scope check_c63211af4537_25.context = .yes ∧
      e.sameSubject check_c63211af4537_25.subject = .yes ∧
      ∀ v ∈ check_c63211af4537_25.verbs, e.measure v check_c63211af4537_25.subject = .yes) ∧
    review check_c63211af4537_25 {e with outcome := f} = ((review check_c63211af4537_25 e).1, f check_c63211af4537_25.subject) :=
  ⟨recorded_iff check_c63211af4537_25 e, outcome_independent check_c63211af4537_25 e f⟩
example : tests check_c63211af4537_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第三十二条（节选）　鼓励金融机构为科技型企业提供知识产权质押融资、股权质押等金融服务，鼓励保险机构开发科技保险产品，鼓励设立科技创新融资担保机构。
工作措施与目标分列核对
-/
def check_e0be0ffad8fe_32 : Rule :=
  ⟨"", ["鼓励"], "金融机构为科技型企业提供知识产权质押融资、股权质押等金融服务，鼓励保险机构开发科技保险产品，鼓励设立科技创新融资担保机构"⟩
theorem rule_e0be0ffad8fe_32 (e : Evidence) (f : String → Fact) :
    ((review check_e0be0ffad8fe_32 e).1 = .recorded ↔
      check_e0be0ffad8fe_32.verbs ≠ [] ∧ e.scope check_e0be0ffad8fe_32.context = .yes ∧
      e.sameSubject check_e0be0ffad8fe_32.subject = .yes ∧
      ∀ v ∈ check_e0be0ffad8fe_32.verbs, e.measure v check_e0be0ffad8fe_32.subject = .yes) ∧
    review check_e0be0ffad8fe_32 {e with outcome := f} = ((review check_e0be0ffad8fe_32 e).1, f check_e0be0ffad8fe_32.subject) :=
  ⟨recorded_iff check_e0be0ffad8fe_32 e, outcome_independent check_e0be0ffad8fe_32 e f⟩
example : tests check_e0be0ffad8fe_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第三十七条（节选）　鼓励金融机构开发符合节水项目需求的金融产品和服务，对符合贷款条件的节水项目，优先给予支持。
工作措施与目标分列核对
-/
def check_5aade6f0fe33_37 : Rule :=
  ⟨"", ["鼓励"], "金融机构开发符合节水项目需求的金融产品和服务，对符合贷款条件的节水项目，优先给予支持"⟩
theorem rule_5aade6f0fe33_37 (e : Evidence) (f : String → Fact) :
    ((review check_5aade6f0fe33_37 e).1 = .recorded ↔
      check_5aade6f0fe33_37.verbs ≠ [] ∧ e.scope check_5aade6f0fe33_37.context = .yes ∧
      e.sameSubject check_5aade6f0fe33_37.subject = .yes ∧
      ∀ v ∈ check_5aade6f0fe33_37.verbs, e.measure v check_5aade6f0fe33_37.subject = .yes) ∧
    review check_5aade6f0fe33_37 {e with outcome := f} = ((review check_5aade6f0fe33_37 e).1, f check_5aade6f0fe33_37.subject) :=
  ⟨recorded_iff check_5aade6f0fe33_37 e, outcome_independent check_5aade6f0fe33_37 e f⟩
example : tests check_5aade6f0fe33_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第三十九条（节选）　鼓励城乡居民使用节水器具和尾水排放少的净水产品，循环利用生活用水，倡导节水型生活方式。
工作措施与目标分列核对
-/
def check_e0ce3311300c_39 : Rule :=
  ⟨"", ["鼓励"], "城乡居民使用节水器具和尾水排放少的净水产品，循环利用生活用水，倡导节水型生活方式"⟩
theorem rule_e0ce3311300c_39 (e : Evidence) (f : String → Fact) :
    ((review check_e0ce3311300c_39 e).1 = .recorded ↔
      check_e0ce3311300c_39.verbs ≠ [] ∧ e.scope check_e0ce3311300c_39.context = .yes ∧
      e.sameSubject check_e0ce3311300c_39.subject = .yes ∧
      ∀ v ∈ check_e0ce3311300c_39.verbs, e.measure v check_e0ce3311300c_39.subject = .yes) ∧
    review check_e0ce3311300c_39 {e with outcome := f} = ((review check_e0ce3311300c_39 e).1, f check_e0ce3311300c_39.subject) :=
  ⟨recorded_iff check_e0ce3311300c_39 e, outcome_independent check_e0ce3311300c_39 e f⟩
example : tests check_e0ce3311300c_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
