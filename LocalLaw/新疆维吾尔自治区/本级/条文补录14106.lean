import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第二十五条（节选）　鼓励发展商贸物流、金融服务、会议展览等现代服务业和互联网金融、电子商务等新兴业态。
工作措施与目标分列核对
-/
def check_71aceb39468a_25 : Rule :=
  ⟨"", ["鼓励"], "发展商贸物流、金融服务、会议展览等现代服务业和互联网金融、电子商务等新兴业态"⟩
theorem rule_71aceb39468a_25 (e : Evidence) (f : String → Fact) :
    ((review check_71aceb39468a_25 e).1 = .recorded ↔
      check_71aceb39468a_25.verbs ≠ [] ∧ e.scope check_71aceb39468a_25.context = .yes ∧
      e.sameSubject check_71aceb39468a_25.subject = .yes ∧
      ∀ v ∈ check_71aceb39468a_25.verbs, e.measure v check_71aceb39468a_25.subject = .yes) ∧
    review check_71aceb39468a_25 {e with outcome := f} = ((review check_71aceb39468a_25 e).1, f check_71aceb39468a_25.subject) :=
  ⟨recorded_iff check_71aceb39468a_25 e, outcome_independent check_71aceb39468a_25 e f⟩
example : tests check_71aceb39468a_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第三十九条（节选）　鼓励在开发区内设立金融服务、法律服务、资产评估、信用评级、投资咨询、知识产权交易、人才资源服务等中介服务机构，为开发区的生产经营和创新创业活动提供服务。
工作措施与目标分列核对
-/
def check_71aceb39468a_39 : Rule :=
  ⟨"", ["鼓励"], "在开发区内设立金融服务、法律服务、资产评估、信用评级、投资咨询、知识产权交易、人才资源服务等中介服务机构，为开发区的生产经营和创新创业活动提供服务"⟩
theorem rule_71aceb39468a_39 (e : Evidence) (f : String → Fact) :
    ((review check_71aceb39468a_39 e).1 = .recorded ↔
      check_71aceb39468a_39.verbs ≠ [] ∧ e.scope check_71aceb39468a_39.context = .yes ∧
      e.sameSubject check_71aceb39468a_39.subject = .yes ∧
      ∀ v ∈ check_71aceb39468a_39.verbs, e.measure v check_71aceb39468a_39.subject = .yes) ∧
    review check_71aceb39468a_39 {e with outcome := f} = ((review check_71aceb39468a_39 e).1, f check_71aceb39468a_39.subject) :=
  ⟨recorded_iff check_71aceb39468a_39 e, outcome_independent check_71aceb39468a_39 e f⟩
example : tests check_71aceb39468a_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第十五条（节选）　鼓励社会组织和个人资助继续教育事业。
工作措施与目标分列核对
-/
def check_57e0f1838940_15 : Rule :=
  ⟨"", ["鼓励"], "社会组织和个人资助继续教育事业"⟩
theorem rule_57e0f1838940_15 (e : Evidence) (f : String → Fact) :
    ((review check_57e0f1838940_15 e).1 = .recorded ↔
      check_57e0f1838940_15.verbs ≠ [] ∧ e.scope check_57e0f1838940_15.context = .yes ∧
      e.sameSubject check_57e0f1838940_15.subject = .yes ∧
      ∀ v ∈ check_57e0f1838940_15.verbs, e.measure v check_57e0f1838940_15.subject = .yes) ∧
    review check_57e0f1838940_15 {e with outcome := f} = ((review check_57e0f1838940_15 e).1, f check_57e0f1838940_15.subject) :=
  ⟨recorded_iff check_57e0f1838940_15 e, outcome_independent check_57e0f1838940_15 e f⟩
example : tests check_57e0f1838940_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三十八条（节选）　鼓励发展专利代理、检索、评估、鉴定及交易等专利中介服务。
工作措施与目标分列核对
-/
def check_eed0a35e25bf_38 : Rule :=
  ⟨"", ["鼓励"], "发展专利代理、检索、评估、鉴定及交易等专利中介服务"⟩
theorem rule_eed0a35e25bf_38 (e : Evidence) (f : String → Fact) :
    ((review check_eed0a35e25bf_38 e).1 = .recorded ↔
      check_eed0a35e25bf_38.verbs ≠ [] ∧ e.scope check_eed0a35e25bf_38.context = .yes ∧
      e.sameSubject check_eed0a35e25bf_38.subject = .yes ∧
      ∀ v ∈ check_eed0a35e25bf_38.verbs, e.measure v check_eed0a35e25bf_38.subject = .yes) ∧
    review check_eed0a35e25bf_38 {e with outcome := f} = ((review check_eed0a35e25bf_38 e).1, f check_eed0a35e25bf_38.subject) :=
  ⟨recorded_iff check_eed0a35e25bf_38 e, outcome_independent check_eed0a35e25bf_38 e f⟩
example : tests check_eed0a35e25bf_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第四条（节选）　自治区推行产品质量奖励制度，鼓励推行科学的质量管理方法，采用先进的科学技术，提高产品质量。
工作措施与目标分列核对
-/
def check_8cdc854803cc_4 : Rule :=
  ⟨"自治区", ["推行"], "产品质量奖励制度，鼓励推行科学的质量管理方法，采用先进的科学技术，提高产品质量"⟩
theorem rule_8cdc854803cc_4 (e : Evidence) (f : String → Fact) :
    ((review check_8cdc854803cc_4 e).1 = .recorded ↔
      check_8cdc854803cc_4.verbs ≠ [] ∧ e.scope check_8cdc854803cc_4.context = .yes ∧
      e.sameSubject check_8cdc854803cc_4.subject = .yes ∧
      ∀ v ∈ check_8cdc854803cc_4.verbs, e.measure v check_8cdc854803cc_4.subject = .yes) ∧
    review check_8cdc854803cc_4 {e with outcome := f} = ((review check_8cdc854803cc_4 e).1, f check_8cdc854803cc_4.subject) :=
  ⟨recorded_iff check_8cdc854803cc_4 e, outcome_independent check_8cdc854803cc_4 e f⟩
example : tests check_8cdc854803cc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第七条（节选）　倡导公民、法人和其他组织优先选择人民调解方式解决民间纠纷。
工作措施与目标分列核对
-/
def check_9d83558788e6_7 : Rule :=
  ⟨"", ["倡导"], "公民、法人和其他组织优先选择人民调解方式解决民间纠纷"⟩
theorem rule_9d83558788e6_7 (e : Evidence) (f : String → Fact) :
    ((review check_9d83558788e6_7 e).1 = .recorded ↔
      check_9d83558788e6_7.verbs ≠ [] ∧ e.scope check_9d83558788e6_7.context = .yes ∧
      e.sameSubject check_9d83558788e6_7.subject = .yes ∧
      ∀ v ∈ check_9d83558788e6_7.verbs, e.measure v check_9d83558788e6_7.subject = .yes) ∧
    review check_9d83558788e6_7 {e with outcome := f} = ((review check_9d83558788e6_7 e).1, f check_9d83558788e6_7.subject) :=
  ⟨recorded_iff check_9d83558788e6_7 e, outcome_independent check_9d83558788e6_7 e f⟩
example : tests check_9d83558788e6_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第三十三条（节选）　各级人民政府及有关部门保障经营主体依法平等使用资金、技术、人力资源、土地使用权、探矿权、采矿权、数据等生产要素和公共服务资源，依法平等适用国家和自治区支持发展政策，推进基础设施竞争性领域向各类经营主体公平开放，加快要素市场改革，提升要素配置效率和服务水平。
工作措施与目标分列核对
-/
def check_a23cba3fdac8_33 : Rule :=
  ⟨"各级人民政府及有关部门", ["保障"], "经营主体依法平等使用资金、技术、人力资源、土地使用权、探矿权、采矿权、数据等生产要素和公共服务资源，依法平等适用国家和自治区支持发展政策，推进基础设施竞争性领域向各类经营主体公平开放，加快要素市场改革，提升要素配置效率和服务水平"⟩
theorem rule_a23cba3fdac8_33 (e : Evidence) (f : String → Fact) :
    ((review check_a23cba3fdac8_33 e).1 = .recorded ↔
      check_a23cba3fdac8_33.verbs ≠ [] ∧ e.scope check_a23cba3fdac8_33.context = .yes ∧
      e.sameSubject check_a23cba3fdac8_33.subject = .yes ∧
      ∀ v ∈ check_a23cba3fdac8_33.verbs, e.measure v check_a23cba3fdac8_33.subject = .yes) ∧
    review check_a23cba3fdac8_33 {e with outcome := f} = ((review check_a23cba3fdac8_33 e).1, f check_a23cba3fdac8_33.subject) :=
  ⟨recorded_iff check_a23cba3fdac8_33 e, outcome_independent check_a23cba3fdac8_33 e f⟩
example : tests check_a23cba3fdac8_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二十五条（节选）　鼓励支持企事业单位和其他组织以及个人，依法创办业余或者专门的体育运动学校，组建运动队开展体育训练，参加各项体育竞赛。
工作措施与目标分列核对
-/
def check_bd907d978046_25 : Rule :=
  ⟨"", ["鼓励"], "支持企事业单位和其他组织以及个人，依法创办业余或者专门的体育运动学校，组建运动队开展体育训练，参加各项体育竞赛"⟩
theorem rule_bd907d978046_25 (e : Evidence) (f : String → Fact) :
    ((review check_bd907d978046_25 e).1 = .recorded ↔
      check_bd907d978046_25.verbs ≠ [] ∧ e.scope check_bd907d978046_25.context = .yes ∧
      e.sameSubject check_bd907d978046_25.subject = .yes ∧
      ∀ v ∈ check_bd907d978046_25.verbs, e.measure v check_bd907d978046_25.subject = .yes) ∧
    review check_bd907d978046_25 {e with outcome := f} = ((review check_bd907d978046_25 e).1, f check_bd907d978046_25.subject) :=
  ⟨recorded_iff check_bd907d978046_25 e, outcome_independent check_bd907d978046_25 e f⟩
example : tests check_bd907d978046_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四十三条（节选）　鼓励各级人民政府建立政务服务监督员制度，聘请人大代表、政协委员、民主党派代表、工商联代表、无党派人士、企业职工代表、城乡居民代表等担任特约监督员，对政务服务工作开展监督。
工作措施与目标分列核对
-/
def check_cd4ddf46377b_43 : Rule :=
  ⟨"", ["鼓励"], "各级人民政府建立政务服务监督员制度，聘请人大代表、政协委员、民主党派代表、工商联代表、无党派人士、企业职工代表、城乡居民代表等担任特约监督员，对政务服务工作开展监督"⟩
theorem rule_cd4ddf46377b_43 (e : Evidence) (f : String → Fact) :
    ((review check_cd4ddf46377b_43 e).1 = .recorded ↔
      check_cd4ddf46377b_43.verbs ≠ [] ∧ e.scope check_cd4ddf46377b_43.context = .yes ∧
      e.sameSubject check_cd4ddf46377b_43.subject = .yes ∧
      ∀ v ∈ check_cd4ddf46377b_43.verbs, e.measure v check_cd4ddf46377b_43.subject = .yes) ∧
    review check_cd4ddf46377b_43 {e with outcome := f} = ((review check_cd4ddf46377b_43 e).1, f check_cd4ddf46377b_43.subject) :=
  ⟨recorded_iff check_cd4ddf46377b_43 e, outcome_independent check_cd4ddf46377b_43 e f⟩
example : tests check_cd4ddf46377b_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第七条（节选）　鼓励企业利用符合国家排放标准的煤矸石、粉煤灰等工业固体废物及其他废弃物，开发、生产新型墙体材料。
工作措施与目标分列核对
-/
def check_81bfcdd69b4b_7 : Rule :=
  ⟨"", ["鼓励"], "企业利用符合国家排放标准的煤矸石、粉煤灰等工业固体废物及其他废弃物，开发、生产新型墙体材料"⟩
theorem rule_81bfcdd69b4b_7 (e : Evidence) (f : String → Fact) :
    ((review check_81bfcdd69b4b_7 e).1 = .recorded ↔
      check_81bfcdd69b4b_7.verbs ≠ [] ∧ e.scope check_81bfcdd69b4b_7.context = .yes ∧
      e.sameSubject check_81bfcdd69b4b_7.subject = .yes ∧
      ∀ v ∈ check_81bfcdd69b4b_7.verbs, e.measure v check_81bfcdd69b4b_7.subject = .yes) ∧
    review check_81bfcdd69b4b_7 {e with outcome := f} = ((review check_81bfcdd69b4b_7 e).1, f check_81bfcdd69b4b_7.subject) :=
  ⟨recorded_iff check_81bfcdd69b4b_7 e, outcome_independent check_81bfcdd69b4b_7 e f⟩
example : tests check_81bfcdd69b4b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第六条（节选）　鼓励和支持公民、法人和其他组织投资信息化建设，从事与信息化有关的科研、信息交流、信息资源开发、推广应用、培训和服务活动。
两项措施逐项核对
-/
def check_1ac8ba9c4060_6 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织投资信息化建设，从事与信息化有关的科研、信息交流、信息资源开发、推广应用、培训和服务活动"⟩
theorem rule_1ac8ba9c4060_6 (e : Evidence) (f : String → Fact) :
    ((review check_1ac8ba9c4060_6 e).1 = .recorded ↔
      check_1ac8ba9c4060_6.verbs ≠ [] ∧ e.scope check_1ac8ba9c4060_6.context = .yes ∧
      e.sameSubject check_1ac8ba9c4060_6.subject = .yes ∧
      ∀ v ∈ check_1ac8ba9c4060_6.verbs, e.measure v check_1ac8ba9c4060_6.subject = .yes) ∧
    review check_1ac8ba9c4060_6 {e with outcome := f} = ((review check_1ac8ba9c4060_6 e).1, f check_1ac8ba9c4060_6.subject) :=
  ⟨recorded_iff check_1ac8ba9c4060_6 e, outcome_independent check_1ac8ba9c4060_6 e f⟩
example : tests check_1ac8ba9c4060_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第三十条（节选）　鼓励公共图书馆开展古籍知识讲座、展览、互动体验等推广活动，开发古籍创意产品，加强古籍宣传。
工作措施与目标分列核对
-/
def check_31c23086a215_30 : Rule :=
  ⟨"", ["鼓励"], "公共图书馆开展古籍知识讲座、展览、互动体验等推广活动，开发古籍创意产品，加强古籍宣传"⟩
theorem rule_31c23086a215_30 (e : Evidence) (f : String → Fact) :
    ((review check_31c23086a215_30 e).1 = .recorded ↔
      check_31c23086a215_30.verbs ≠ [] ∧ e.scope check_31c23086a215_30.context = .yes ∧
      e.sameSubject check_31c23086a215_30.subject = .yes ∧
      ∀ v ∈ check_31c23086a215_30.verbs, e.measure v check_31c23086a215_30.subject = .yes) ∧
    review check_31c23086a215_30 {e with outcome := f} = ((review check_31c23086a215_30 e).1, f check_31c23086a215_30.subject) :=
  ⟨recorded_iff check_31c23086a215_30 e, outcome_independent check_31c23086a215_30 e f⟩
example : tests check_31c23086a215_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第三十二条（节选）　鼓励和支持公共图书馆拓展旅游服务功能，通过组织研学旅行活动、与景区联合开发文化创意产品、共建文旅阅读空间等方式，推动公共图书馆服务与旅游服务融合发展。
两项措施逐项核对
-/
def check_31c23086a215_32 : Rule :=
  ⟨"", ["鼓励", "支持"], "公共图书馆拓展旅游服务功能，通过组织研学旅行活动、与景区联合开发文化创意产品、共建文旅阅读空间等方式，推动公共图书馆服务与旅游服务融合发展"⟩
theorem rule_31c23086a215_32 (e : Evidence) (f : String → Fact) :
    ((review check_31c23086a215_32 e).1 = .recorded ↔
      check_31c23086a215_32.verbs ≠ [] ∧ e.scope check_31c23086a215_32.context = .yes ∧
      e.sameSubject check_31c23086a215_32.subject = .yes ∧
      ∀ v ∈ check_31c23086a215_32.verbs, e.measure v check_31c23086a215_32.subject = .yes) ∧
    review check_31c23086a215_32 {e with outcome := f} = ((review check_31c23086a215_32 e).1, f check_31c23086a215_32.subject) :=
  ⟨recorded_iff check_31c23086a215_32 e, outcome_independent check_31c23086a215_32 e f⟩
example : tests check_31c23086a215_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第三十三条（节选）　鼓励社会力量参与公共图书馆志愿服务。
工作措施与目标分列核对
-/
def check_31c23086a215_33 : Rule :=
  ⟨"", ["鼓励"], "社会力量参与公共图书馆志愿服务"⟩
theorem rule_31c23086a215_33 (e : Evidence) (f : String → Fact) :
    ((review check_31c23086a215_33 e).1 = .recorded ↔
      check_31c23086a215_33.verbs ≠ [] ∧ e.scope check_31c23086a215_33.context = .yes ∧
      e.sameSubject check_31c23086a215_33.subject = .yes ∧
      ∀ v ∈ check_31c23086a215_33.verbs, e.measure v check_31c23086a215_33.subject = .yes) ∧
    review check_31c23086a215_33 {e with outcome := f} = ((review check_31c23086a215_33 e).1, f check_31c23086a215_33.subject) :=
  ⟨recorded_iff check_31c23086a215_33 e, outcome_independent check_31c23086a215_33 e f⟩
example : tests check_31c23086a215_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第三十六条（节选）　鼓励各类保险机构研究开发适合农业机械特点的保险产品。
工作措施与目标分列核对
-/
def check_1feeab2ab626_36 : Rule :=
  ⟨"", ["鼓励"], "各类保险机构研究开发适合农业机械特点的保险产品"⟩
theorem rule_1feeab2ab626_36 (e : Evidence) (f : String → Fact) :
    ((review check_1feeab2ab626_36 e).1 = .recorded ↔
      check_1feeab2ab626_36.verbs ≠ [] ∧ e.scope check_1feeab2ab626_36.context = .yes ∧
      e.sameSubject check_1feeab2ab626_36.subject = .yes ∧
      ∀ v ∈ check_1feeab2ab626_36.verbs, e.measure v check_1feeab2ab626_36.subject = .yes) ∧
    review check_1feeab2ab626_36 {e with outcome := f} = ((review check_1feeab2ab626_36 e).1, f check_1feeab2ab626_36.subject) :=
  ⟨recorded_iff check_1feeab2ab626_36 e, outcome_independent check_1feeab2ab626_36 e f⟩
example : tests check_1feeab2ab626_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二十五条（节选）　鼓励采取信息化、智能化等方式开展日常巡查工作。
工作措施与目标分列核对
-/
def check_2cee74f49287_25 : Rule :=
  ⟨"", ["鼓励"], "采取信息化、智能化等方式开展日常巡查工作"⟩
theorem rule_2cee74f49287_25 (e : Evidence) (f : String → Fact) :
    ((review check_2cee74f49287_25 e).1 = .recorded ↔
      check_2cee74f49287_25.verbs ≠ [] ∧ e.scope check_2cee74f49287_25.context = .yes ∧
      e.sameSubject check_2cee74f49287_25.subject = .yes ∧
      ∀ v ∈ check_2cee74f49287_25.verbs, e.measure v check_2cee74f49287_25.subject = .yes) ∧
    review check_2cee74f49287_25 {e with outcome := f} = ((review check_2cee74f49287_25 e).1, f check_2cee74f49287_25.subject) :=
  ⟨recorded_iff check_2cee74f49287_25 e, outcome_independent check_2cee74f49287_25 e f⟩
example : tests check_2cee74f49287_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二十六条（节选）　鼓励开展农村公路灾毁保险工作。
工作措施与目标分列核对
-/
def check_2cee74f49287_26 : Rule :=
  ⟨"", ["鼓励"], "开展农村公路灾毁保险工作"⟩
theorem rule_2cee74f49287_26 (e : Evidence) (f : String → Fact) :
    ((review check_2cee74f49287_26 e).1 = .recorded ↔
      check_2cee74f49287_26.verbs ≠ [] ∧ e.scope check_2cee74f49287_26.context = .yes ∧
      e.sameSubject check_2cee74f49287_26.subject = .yes ∧
      ∀ v ∈ check_2cee74f49287_26.verbs, e.measure v check_2cee74f49287_26.subject = .yes) ∧
    review check_2cee74f49287_26 {e with outcome := f} = ((review check_2cee74f49287_26 e).1, f check_2cee74f49287_26.subject) :=
  ⟨recorded_iff check_2cee74f49287_26 e, outcome_independent check_2cee74f49287_26 e f⟩
example : tests check_2cee74f49287_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第五条（节选）　鼓励支持企业、事业单位、社会团体和个人在南疆地区投资办学、集资办学和捐资助学。
工作措施与目标分列核对
-/
def check_b0c8c12349de_5 : Rule :=
  ⟨"", ["鼓励"], "支持企业、事业单位、社会团体和个人在南疆地区投资办学、集资办学和捐资助学"⟩
theorem rule_b0c8c12349de_5 (e : Evidence) (f : String → Fact) :
    ((review check_b0c8c12349de_5 e).1 = .recorded ↔
      check_b0c8c12349de_5.verbs ≠ [] ∧ e.scope check_b0c8c12349de_5.context = .yes ∧
      e.sameSubject check_b0c8c12349de_5.subject = .yes ∧
      ∀ v ∈ check_b0c8c12349de_5.verbs, e.measure v check_b0c8c12349de_5.subject = .yes) ∧
    review check_b0c8c12349de_5 {e with outcome := f} = ((review check_b0c8c12349de_5 e).1, f check_b0c8c12349de_5.subject) :=
  ⟨recorded_iff check_b0c8c12349de_5 e, outcome_independent check_b0c8c12349de_5 e f⟩
example : tests check_b0c8c12349de_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第六条（节选）　南疆地区普及高中阶段教育实行自治区人民政府统筹指导，南疆地区州（地）、县（市）人民政府（以下统称县级以上人民政府）统一规划、分级管理、社会参与的管理体制。
工作措施与目标分列核对
-/
def check_b0c8c12349de_6 : Rule :=
  ⟨"南疆地区普及高中阶段教育实行自治区人民政府", ["统筹"], "指导，南疆地区州（地）、县（市）人民政府（以下统称县级以上人民政府）统一规划、分级管理、社会参与的管理体制"⟩
theorem rule_b0c8c12349de_6 (e : Evidence) (f : String → Fact) :
    ((review check_b0c8c12349de_6 e).1 = .recorded ↔
      check_b0c8c12349de_6.verbs ≠ [] ∧ e.scope check_b0c8c12349de_6.context = .yes ∧
      e.sameSubject check_b0c8c12349de_6.subject = .yes ∧
      ∀ v ∈ check_b0c8c12349de_6.verbs, e.measure v check_b0c8c12349de_6.subject = .yes) ∧
    review check_b0c8c12349de_6 {e with outcome := f} = ((review check_b0c8c12349de_6 e).1, f check_b0c8c12349de_6.subject) :=
  ⟨recorded_iff check_b0c8c12349de_6 e, outcome_independent check_b0c8c12349de_6 e f⟩
example : tests check_b0c8c12349de_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第十条（节选）　自治区人民政府实行优质教育资源向南疆地区倾斜政策，统筹建立普及南疆地区高中阶段教育经费保障机制，逐步建立普通高中学校学生人均公用经费拨款机制。
工作措施与目标分列核对
-/
def check_b0c8c12349de_10 : Rule :=
  ⟨"自治区人民政府", ["实行"], "优质教育资源向南疆地区倾斜政策，统筹建立普及南疆地区高中阶段教育经费保障机制，逐步建立普通高中学校学生人均公用经费拨款机制"⟩
theorem rule_b0c8c12349de_10 (e : Evidence) (f : String → Fact) :
    ((review check_b0c8c12349de_10 e).1 = .recorded ↔
      check_b0c8c12349de_10.verbs ≠ [] ∧ e.scope check_b0c8c12349de_10.context = .yes ∧
      e.sameSubject check_b0c8c12349de_10.subject = .yes ∧
      ∀ v ∈ check_b0c8c12349de_10.verbs, e.measure v check_b0c8c12349de_10.subject = .yes) ∧
    review check_b0c8c12349de_10 {e with outcome := f} = ((review check_b0c8c12349de_10 e).1, f check_b0c8c12349de_10.subject) :=
  ⟨recorded_iff check_b0c8c12349de_10 e, outcome_independent check_b0c8c12349de_10 e f⟩
example : tests check_b0c8c12349de_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第六条（节选）　口岸所在地县级以上人民政府建立经济决策咨询机制，加强与高等学校、研究机构等沟通合作，组织开展前瞻性研究和重大创新举措论证，为促进口岸经济发展提供智力支持和决策参考。
工作措施与目标分列核对
-/
def check_a60e4d438bfa_6 : Rule :=
  ⟨"口岸所在地县级以上人民政府", ["建立"], "经济决策咨询机制，加强与高等学校、研究机构等沟通合作，组织开展前瞻性研究和重大创新举措论证，为促进口岸经济发展提供智力支持和决策参考"⟩
theorem rule_a60e4d438bfa_6 (e : Evidence) (f : String → Fact) :
    ((review check_a60e4d438bfa_6 e).1 = .recorded ↔
      check_a60e4d438bfa_6.verbs ≠ [] ∧ e.scope check_a60e4d438bfa_6.context = .yes ∧
      e.sameSubject check_a60e4d438bfa_6.subject = .yes ∧
      ∀ v ∈ check_a60e4d438bfa_6.verbs, e.measure v check_a60e4d438bfa_6.subject = .yes) ∧
    review check_a60e4d438bfa_6 {e with outcome := f} = ((review check_a60e4d438bfa_6 e).1, f check_a60e4d438bfa_6.subject) :=
  ⟨recorded_iff check_a60e4d438bfa_6 e, outcome_independent check_a60e4d438bfa_6 e f⟩
example : tests check_a60e4d438bfa_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二十五条（节选）　鼓励和支持企业、高等学校、科研机构以及其他组织和个人，在口岸兴办创业园、创业中心等各种形式的企业孵化器，推动高新技术成果转化和产业发展。
两项措施逐项核对
-/
def check_a60e4d438bfa_25 : Rule :=
  ⟨"", ["鼓励", "支持"], "企业、高等学校、科研机构以及其他组织和个人，在口岸兴办创业园、创业中心等各种形式的企业孵化器，推动高新技术成果转化和产业发展"⟩
theorem rule_a60e4d438bfa_25 (e : Evidence) (f : String → Fact) :
    ((review check_a60e4d438bfa_25 e).1 = .recorded ↔
      check_a60e4d438bfa_25.verbs ≠ [] ∧ e.scope check_a60e4d438bfa_25.context = .yes ∧
      e.sameSubject check_a60e4d438bfa_25.subject = .yes ∧
      ∀ v ∈ check_a60e4d438bfa_25.verbs, e.measure v check_a60e4d438bfa_25.subject = .yes) ∧
    review check_a60e4d438bfa_25 {e with outcome := f} = ((review check_a60e4d438bfa_25 e).1, f check_a60e4d438bfa_25.subject) :=
  ⟨recorded_iff check_a60e4d438bfa_25 e, outcome_independent check_a60e4d438bfa_25 e f⟩
example : tests check_a60e4d438bfa_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第五十七条（节选）　乡、民族乡、镇人民代表大会和县级人大常委会在街道设立的工作机构开展备案审查工作，参照适用本条例的有关规定。
工作措施与目标分列核对
-/
def check_b10fe4d451d5_57 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会和县级人大常委会在街道设立的工作机构", ["开展"], "备案审查工作，参照适用本条例的有关规定"⟩
theorem rule_b10fe4d451d5_57 (e : Evidence) (f : String → Fact) :
    ((review check_b10fe4d451d5_57 e).1 = .recorded ↔
      check_b10fe4d451d5_57.verbs ≠ [] ∧ e.scope check_b10fe4d451d5_57.context = .yes ∧
      e.sameSubject check_b10fe4d451d5_57.subject = .yes ∧
      ∀ v ∈ check_b10fe4d451d5_57.verbs, e.measure v check_b10fe4d451d5_57.subject = .yes) ∧
    review check_b10fe4d451d5_57 {e with outcome := f} = ((review check_b10fe4d451d5_57 e).1, f check_b10fe4d451d5_57.subject) :=
  ⟨recorded_iff check_b10fe4d451d5_57 e, outcome_independent check_b10fe4d451d5_57 e f⟩
example : tests check_b10fe4d451d5_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第二十二条（节选）　鼓励实施限量、预约、错峰旅游服务。
工作措施与目标分列核对
-/
def check_57cd084872b5_22 : Rule :=
  ⟨"", ["鼓励"], "实施限量、预约、错峰旅游服务"⟩
theorem rule_57cd084872b5_22 (e : Evidence) (f : String → Fact) :
    ((review check_57cd084872b5_22 e).1 = .recorded ↔
      check_57cd084872b5_22.verbs ≠ [] ∧ e.scope check_57cd084872b5_22.context = .yes ∧
      e.sameSubject check_57cd084872b5_22.subject = .yes ∧
      ∀ v ∈ check_57cd084872b5_22.verbs, e.measure v check_57cd084872b5_22.subject = .yes) ∧
    review check_57cd084872b5_22 {e with outcome := f} = ((review check_57cd084872b5_22 e).1, f check_57cd084872b5_22.subject) :=
  ⟨recorded_iff check_57cd084872b5_22 e, outcome_independent check_57cd084872b5_22 e f⟩
example : tests check_57cd084872b5_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第二十六条（节选）　鼓励喀什古城保护范围内的各族居民原址居住，参与喀什古城保护利用，展示当地传统生产生活方式，开展民俗文化活动。
工作措施与目标分列核对
-/
def check_57cd084872b5_26 : Rule :=
  ⟨"", ["鼓励"], "喀什古城保护范围内的各族居民原址居住，参与喀什古城保护利用，展示当地传统生产生活方式，开展民俗文化活动"⟩
theorem rule_57cd084872b5_26 (e : Evidence) (f : String → Fact) :
    ((review check_57cd084872b5_26 e).1 = .recorded ↔
      check_57cd084872b5_26.verbs ≠ [] ∧ e.scope check_57cd084872b5_26.context = .yes ∧
      e.sameSubject check_57cd084872b5_26.subject = .yes ∧
      ∀ v ∈ check_57cd084872b5_26.verbs, e.measure v check_57cd084872b5_26.subject = .yes) ∧
    review check_57cd084872b5_26 {e with outcome := f} = ((review check_57cd084872b5_26 e).1, f check_57cd084872b5_26.subject) :=
  ⟨recorded_iff check_57cd084872b5_26 e, outcome_independent check_57cd084872b5_26 e f⟩
example : tests check_57cd084872b5_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二十五条（节选）　鼓励依法开展坎儿井文化遗产传承、利用活动。
工作措施与目标分列核对
-/
def check_b4af8d981ad3_25 : Rule :=
  ⟨"", ["鼓励"], "依法开展坎儿井文化遗产传承、利用活动"⟩
theorem rule_b4af8d981ad3_25 (e : Evidence) (f : String → Fact) :
    ((review check_b4af8d981ad3_25 e).1 = .recorded ↔
      check_b4af8d981ad3_25.verbs ≠ [] ∧ e.scope check_b4af8d981ad3_25.context = .yes ∧
      e.sameSubject check_b4af8d981ad3_25.subject = .yes ∧
      ∀ v ∈ check_b4af8d981ad3_25.verbs, e.measure v check_b4af8d981ad3_25.subject = .yes) ∧
    review check_b4af8d981ad3_25 {e with outcome := f} = ((review check_b4af8d981ad3_25 e).1, f check_b4af8d981ad3_25.subject) :=
  ⟨recorded_iff check_b4af8d981ad3_25 e, outcome_independent check_b4af8d981ad3_25 e f⟩
example : tests check_b4af8d981ad3_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第五条（节选）　鼓励发展热电联产，优先利用工业余热、废热资源，充分利用地热能、太阳能等清洁和可再生能源作为供热能源。
工作措施与目标分列核对
-/
def check_ce80f8961a30_5 : Rule :=
  ⟨"", ["鼓励"], "发展热电联产，优先利用工业余热、废热资源，充分利用地热能、太阳能等清洁和可再生能源作为供热能源"⟩
theorem rule_ce80f8961a30_5 (e : Evidence) (f : String → Fact) :
    ((review check_ce80f8961a30_5 e).1 = .recorded ↔
      check_ce80f8961a30_5.verbs ≠ [] ∧ e.scope check_ce80f8961a30_5.context = .yes ∧
      e.sameSubject check_ce80f8961a30_5.subject = .yes ∧
      ∀ v ∈ check_ce80f8961a30_5.verbs, e.measure v check_ce80f8961a30_5.subject = .yes) ∧
    review check_ce80f8961a30_5 {e with outcome := f} = ((review check_ce80f8961a30_5 e).1, f check_ce80f8961a30_5.subject) :=
  ⟨recorded_iff check_ce80f8961a30_5 e, outcome_independent check_ce80f8961a30_5 e f⟩
example : tests check_ce80f8961a30_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第十条（节选）　鼓励和引导社会资本参与生活垃圾源头减量、分类投放、清扫、收集、运输、处理以及资源化利用等活动。
两项措施逐项核对
-/
def check_75d4392dc205_10 : Rule :=
  ⟨"", ["鼓励", "引导"], "社会资本参与生活垃圾源头减量、分类投放、清扫、收集、运输、处理以及资源化利用等活动"⟩
theorem rule_75d4392dc205_10 (e : Evidence) (f : String → Fact) :
    ((review check_75d4392dc205_10 e).1 = .recorded ↔
      check_75d4392dc205_10.verbs ≠ [] ∧ e.scope check_75d4392dc205_10.context = .yes ∧
      e.sameSubject check_75d4392dc205_10.subject = .yes ∧
      ∀ v ∈ check_75d4392dc205_10.verbs, e.measure v check_75d4392dc205_10.subject = .yes) ∧
    review check_75d4392dc205_10 {e with outcome := f} = ((review check_75d4392dc205_10 e).1, f check_75d4392dc205_10.subject) :=
  ⟨recorded_iff check_75d4392dc205_10 e, outcome_independent check_75d4392dc205_10 e f⟩
example : tests check_75d4392dc205_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第十一条（节选）　鼓励、支持生活垃圾管理领域科技创新，促进新技术、新工艺、新材料和新设备的开发应用，提高城镇生活垃圾管理水平。
两项措施逐项核对
-/
def check_75d4392dc205_11 : Rule :=
  ⟨"", ["鼓励", "支持"], "生活垃圾管理领域科技创新，促进新技术、新工艺、新材料和新设备的开发应用，提高城镇生活垃圾管理水平"⟩
theorem rule_75d4392dc205_11 (e : Evidence) (f : String → Fact) :
    ((review check_75d4392dc205_11 e).1 = .recorded ↔
      check_75d4392dc205_11.verbs ≠ [] ∧ e.scope check_75d4392dc205_11.context = .yes ∧
      e.sameSubject check_75d4392dc205_11.subject = .yes ∧
      ∀ v ∈ check_75d4392dc205_11.verbs, e.measure v check_75d4392dc205_11.subject = .yes) ∧
    review check_75d4392dc205_11 {e with outcome := f} = ((review check_75d4392dc205_11 e).1, f check_75d4392dc205_11.subject) :=
  ⟨recorded_iff check_75d4392dc205_11 e, outcome_independent check_75d4392dc205_11 e f⟩
example : tests check_75d4392dc205_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二十四条（节选）　鼓励再生资源回收经营者创新回收模式，建立再生资源回收利用信息化平台，在住宅小区、商场、超市等场所设置回收站，采用回收包装物、以旧换新、设置智能回收机等方式进行再生资源回收利用。
工作措施与目标分列核对
-/
def check_75d4392dc205_24 : Rule :=
  ⟨"", ["鼓励"], "再生资源回收经营者创新回收模式，建立再生资源回收利用信息化平台，在住宅小区、商场、超市等场所设置回收站，采用回收包装物、以旧换新、设置智能回收机等方式进行再生资源回收利用"⟩
theorem rule_75d4392dc205_24 (e : Evidence) (f : String → Fact) :
    ((review check_75d4392dc205_24 e).1 = .recorded ↔
      check_75d4392dc205_24.verbs ≠ [] ∧ e.scope check_75d4392dc205_24.context = .yes ∧
      e.sameSubject check_75d4392dc205_24.subject = .yes ∧
      ∀ v ∈ check_75d4392dc205_24.verbs, e.measure v check_75d4392dc205_24.subject = .yes) ∧
    review check_75d4392dc205_24 {e with outcome := f} = ((review check_75d4392dc205_24 e).1, f check_75d4392dc205_24.subject) :=
  ⟨recorded_iff check_75d4392dc205_24 e, outcome_independent check_75d4392dc205_24 e f⟩
example : tests check_75d4392dc205_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第九条（节选）　鼓励和引导社会资本参与大气污染防治。
两项措施逐项核对
-/
def check_651d17aa03ad_9 : Rule :=
  ⟨"", ["鼓励", "引导"], "社会资本参与大气污染防治"⟩
theorem rule_651d17aa03ad_9 (e : Evidence) (f : String → Fact) :
    ((review check_651d17aa03ad_9 e).1 = .recorded ↔
      check_651d17aa03ad_9.verbs ≠ [] ∧ e.scope check_651d17aa03ad_9.context = .yes ∧
      e.sameSubject check_651d17aa03ad_9.subject = .yes ∧
      ∀ v ∈ check_651d17aa03ad_9.verbs, e.measure v check_651d17aa03ad_9.subject = .yes) ∧
    review check_651d17aa03ad_9 {e with outcome := f} = ((review check_651d17aa03ad_9 e).1, f check_651d17aa03ad_9.subject) :=
  ⟨recorded_iff check_651d17aa03ad_9 e, outcome_independent check_651d17aa03ad_9 e f⟩
example : tests check_651d17aa03ad_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第二十六条（节选）　鼓励开展农村住房节能改造。
工作措施与目标分列核对
-/
def check_651d17aa03ad_26 : Rule :=
  ⟨"", ["鼓励"], "开展农村住房节能改造"⟩
theorem rule_651d17aa03ad_26 (e : Evidence) (f : String → Fact) :
    ((review check_651d17aa03ad_26 e).1 = .recorded ↔
      check_651d17aa03ad_26.verbs ≠ [] ∧ e.scope check_651d17aa03ad_26.context = .yes ∧
      e.sameSubject check_651d17aa03ad_26.subject = .yes ∧
      ∀ v ∈ check_651d17aa03ad_26.verbs, e.measure v check_651d17aa03ad_26.subject = .yes) ∧
    review check_651d17aa03ad_26 {e with outcome := f} = ((review check_651d17aa03ad_26 e).1, f check_651d17aa03ad_26.subject) :=
  ⟨recorded_iff check_651d17aa03ad_26 e, outcome_independent check_651d17aa03ad_26 e f⟩
example : tests check_651d17aa03ad_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五十条（节选）　鼓励对季节性裸地农田采取保护性耕作、林间覆盖等方式，抑制扬尘污染。
工作措施与目标分列核对
-/
def check_651d17aa03ad_50 : Rule :=
  ⟨"", ["鼓励"], "对季节性裸地农田采取保护性耕作、林间覆盖等方式，抑制扬尘污染"⟩
theorem rule_651d17aa03ad_50 (e : Evidence) (f : String → Fact) :
    ((review check_651d17aa03ad_50 e).1 = .recorded ↔
      check_651d17aa03ad_50.verbs ≠ [] ∧ e.scope check_651d17aa03ad_50.context = .yes ∧
      e.sameSubject check_651d17aa03ad_50.subject = .yes ∧
      ∀ v ∈ check_651d17aa03ad_50.verbs, e.measure v check_651d17aa03ad_50.subject = .yes) ∧
    review check_651d17aa03ad_50 {e with outcome := f} = ((review check_651d17aa03ad_50 e).1, f check_651d17aa03ad_50.subject) :=
  ⟨recorded_iff check_651d17aa03ad_50 e, outcome_independent check_651d17aa03ad_50 e f⟩
example : tests check_651d17aa03ad_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第十六条（节选）　支持金融机构推进普惠金融组织体系建设，通过落实专营机制、设立专营机构、推动已有网点服务升级以及发展小微支行等方式，向县域和乡镇延伸网点和业务，创新小型微型企业信贷产品，提升小型微型企业金融服务水平。
工作措施与目标分列核对
-/
def check_161f631e2ab9_16 : Rule :=
  ⟨"", ["支持"], "金融机构推进普惠金融组织体系建设，通过落实专营机制、设立专营机构、推动已有网点服务升级以及发展小微支行等方式，向县域和乡镇延伸网点和业务，创新小型微型企业信贷产品，提升小型微型企业金融服务水平"⟩
theorem rule_161f631e2ab9_16 (e : Evidence) (f : String → Fact) :
    ((review check_161f631e2ab9_16 e).1 = .recorded ↔
      check_161f631e2ab9_16.verbs ≠ [] ∧ e.scope check_161f631e2ab9_16.context = .yes ∧
      e.sameSubject check_161f631e2ab9_16.subject = .yes ∧
      ∀ v ∈ check_161f631e2ab9_16.verbs, e.measure v check_161f631e2ab9_16.subject = .yes) ∧
    review check_161f631e2ab9_16 {e with outcome := f} = ((review check_161f631e2ab9_16 e).1, f check_161f631e2ab9_16.subject) :=
  ⟨recorded_iff check_161f631e2ab9_16 e, outcome_independent check_161f631e2ab9_16 e f⟩
example : tests check_161f631e2ab9_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第十八条（节选）　鼓励金融机构通过创设信用风险缓释工具、担保增信等方式，支持符合条件的中小企业通过债券市场融资，降低融资成本。
工作措施与目标分列核对
-/
def check_161f631e2ab9_18 : Rule :=
  ⟨"", ["鼓励"], "金融机构通过创设信用风险缓释工具、担保增信等方式，支持符合条件的中小企业通过债券市场融资，降低融资成本"⟩
theorem rule_161f631e2ab9_18 (e : Evidence) (f : String → Fact) :
    ((review check_161f631e2ab9_18 e).1 = .recorded ↔
      check_161f631e2ab9_18.verbs ≠ [] ∧ e.scope check_161f631e2ab9_18.context = .yes ∧
      e.sameSubject check_161f631e2ab9_18.subject = .yes ∧
      ∀ v ∈ check_161f631e2ab9_18.verbs, e.measure v check_161f631e2ab9_18.subject = .yes) ∧
    review check_161f631e2ab9_18 {e with outcome := f} = ((review check_161f631e2ab9_18 e).1, f check_161f631e2ab9_18.subject) :=
  ⟨recorded_iff check_161f631e2ab9_18 e, outcome_independent check_161f631e2ab9_18 e f⟩
example : tests check_161f631e2ab9_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二十二条（节选）　鼓励典当业、融资租赁业发展，为中小企业提供短期和中长期融资。
工作措施与目标分列核对
-/
def check_161f631e2ab9_22 : Rule :=
  ⟨"", ["鼓励"], "典当业、融资租赁业发展，为中小企业提供短期和中长期融资"⟩
theorem rule_161f631e2ab9_22 (e : Evidence) (f : String → Fact) :
    ((review check_161f631e2ab9_22 e).1 = .recorded ↔
      check_161f631e2ab9_22.verbs ≠ [] ∧ e.scope check_161f631e2ab9_22.context = .yes ∧
      e.sameSubject check_161f631e2ab9_22.subject = .yes ∧
      ∀ v ∈ check_161f631e2ab9_22.verbs, e.measure v check_161f631e2ab9_22.subject = .yes) ∧
    review check_161f631e2ab9_22 {e with outcome := f} = ((review check_161f631e2ab9_22 e).1, f check_161f631e2ab9_22.subject) :=
  ⟨recorded_iff check_161f631e2ab9_22 e, outcome_independent check_161f631e2ab9_22 e f⟩
example : tests check_161f631e2ab9_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二十三条（节选）　鼓励政策性银行依托地方性商业银行等金融机构和担保机构，开展对中小企业的转贷款、担保贷款等业务。
工作措施与目标分列核对
-/
def check_161f631e2ab9_23 : Rule :=
  ⟨"", ["鼓励"], "政策性银行依托地方性商业银行等金融机构和担保机构，开展对中小企业的转贷款、担保贷款等业务"⟩
theorem rule_161f631e2ab9_23 (e : Evidence) (f : String → Fact) :
    ((review check_161f631e2ab9_23 e).1 = .recorded ↔
      check_161f631e2ab9_23.verbs ≠ [] ∧ e.scope check_161f631e2ab9_23.context = .yes ∧
      e.sameSubject check_161f631e2ab9_23.subject = .yes ∧
      ∀ v ∈ check_161f631e2ab9_23.verbs, e.measure v check_161f631e2ab9_23.subject = .yes) ∧
    review check_161f631e2ab9_23 {e with outcome := f} = ((review check_161f631e2ab9_23 e).1, f check_161f631e2ab9_23.subject) :=
  ⟨recorded_iff check_161f631e2ab9_23 e, outcome_independent check_161f631e2ab9_23 e f⟩
example : tests check_161f631e2ab9_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第二十四条（节选）　鼓励保险机构推广适应中小企业分散风险、补偿损失等需求的保险产品，提高中小企业信用保险和贷款保证保险覆盖率，提升中小企业贷款保证保险和信用保险服务能力和水平。
工作措施与目标分列核对
-/
def check_161f631e2ab9_24 : Rule :=
  ⟨"", ["鼓励"], "保险机构推广适应中小企业分散风险、补偿损失等需求的保险产品，提高中小企业信用保险和贷款保证保险覆盖率，提升中小企业贷款保证保险和信用保险服务能力和水平"⟩
theorem rule_161f631e2ab9_24 (e : Evidence) (f : String → Fact) :
    ((review check_161f631e2ab9_24 e).1 = .recorded ↔
      check_161f631e2ab9_24.verbs ≠ [] ∧ e.scope check_161f631e2ab9_24.context = .yes ∧
      e.sameSubject check_161f631e2ab9_24.subject = .yes ∧
      ∀ v ∈ check_161f631e2ab9_24.verbs, e.measure v check_161f631e2ab9_24.subject = .yes) ∧
    review check_161f631e2ab9_24 {e with outcome := f} = ((review check_161f631e2ab9_24 e).1, f check_161f631e2ab9_24.subject) :=
  ⟨recorded_iff check_161f631e2ab9_24 e, outcome_independent check_161f631e2ab9_24 e f⟩
example : tests check_161f631e2ab9_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三十三条（节选）　鼓励高等学校、科研机构采取转让、许可、作价投资或者产学研合作等方式，向中小企业转移具有自主知识产权的知识成果或者提供技术支持。
工作措施与目标分列核对
-/
def check_161f631e2ab9_33 : Rule :=
  ⟨"", ["鼓励"], "高等学校、科研机构采取转让、许可、作价投资或者产学研合作等方式，向中小企业转移具有自主知识产权的知识成果或者提供技术支持"⟩
theorem rule_161f631e2ab9_33 (e : Evidence) (f : String → Fact) :
    ((review check_161f631e2ab9_33 e).1 = .recorded ↔
      check_161f631e2ab9_33.verbs ≠ [] ∧ e.scope check_161f631e2ab9_33.context = .yes ∧
      e.sameSubject check_161f631e2ab9_33.subject = .yes ∧
      ∀ v ∈ check_161f631e2ab9_33.verbs, e.measure v check_161f631e2ab9_33.subject = .yes) ∧
    review check_161f631e2ab9_33 {e with outcome := f} = ((review check_161f631e2ab9_33 e).1, f check_161f631e2ab9_33.subject) :=
  ⟨recorded_iff check_161f631e2ab9_33 e, outcome_independent check_161f631e2ab9_33 e f⟩
example : tests check_161f631e2ab9_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三十五条（节选）　鼓励高等学校、科研机构选派科学技术人员参与中小企业自主创新活动，开展成果转化研究攻关。
工作措施与目标分列核对
-/
def check_161f631e2ab9_35 : Rule :=
  ⟨"", ["鼓励"], "高等学校、科研机构选派科学技术人员参与中小企业自主创新活动，开展成果转化研究攻关"⟩
theorem rule_161f631e2ab9_35 (e : Evidence) (f : String → Fact) :
    ((review check_161f631e2ab9_35 e).1 = .recorded ↔
      check_161f631e2ab9_35.verbs ≠ [] ∧ e.scope check_161f631e2ab9_35.context = .yes ∧
      e.sameSubject check_161f631e2ab9_35.subject = .yes ∧
      ∀ v ∈ check_161f631e2ab9_35.verbs, e.measure v check_161f631e2ab9_35.subject = .yes) ∧
    review check_161f631e2ab9_35 {e with outcome := f} = ((review check_161f631e2ab9_35 e).1, f check_161f631e2ab9_35.subject) :=
  ⟨recorded_iff check_161f631e2ab9_35 e, outcome_independent check_161f631e2ab9_35 e f⟩
example : tests check_161f631e2ab9_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四十条（节选）　县级以上人民政府及其有关部门引导中小企业利用互联网、大数据、人工智能、区块链等先进技术手段，创新生产方式，提高生产效率，提升经营管理水平，增强产品和服务竞争力。
工作措施与目标分列核对
-/
def check_161f631e2ab9_40 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["引导"], "中小企业利用互联网、大数据、人工智能、区块链等先进技术手段，创新生产方式，提高生产效率，提升经营管理水平，增强产品和服务竞争力"⟩
theorem rule_161f631e2ab9_40 (e : Evidence) (f : String → Fact) :
    ((review check_161f631e2ab9_40 e).1 = .recorded ↔
      check_161f631e2ab9_40.verbs ≠ [] ∧ e.scope check_161f631e2ab9_40.context = .yes ∧
      e.sameSubject check_161f631e2ab9_40.subject = .yes ∧
      ∀ v ∈ check_161f631e2ab9_40.verbs, e.measure v check_161f631e2ab9_40.subject = .yes) ∧
    review check_161f631e2ab9_40 {e with outcome := f} = ((review check_161f631e2ab9_40 e).1, f check_161f631e2ab9_40.subject) :=
  ⟨recorded_iff check_161f631e2ab9_40 e, outcome_independent check_161f631e2ab9_40 e f⟩
example : tests check_161f631e2ab9_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第十条（节选）　鼓励有条件的州（市、地）建立技术交易市场，连接研究开发机构、高等院校、企业、投融资机构等主体，开展信息发布、融资并购、公开挂牌、竞价拍卖、咨询服务等线上与线下相结合的专业化服务。
工作措施与目标分列核对
-/
def check_949a73e321a1_10 : Rule :=
  ⟨"", ["鼓励"], "有条件的州（市、地）建立技术交易市场，连接研究开发机构、高等院校、企业、投融资机构等主体，开展信息发布、融资并购、公开挂牌、竞价拍卖、咨询服务等线上与线下相结合的专业化服务"⟩
theorem rule_949a73e321a1_10 (e : Evidence) (f : String → Fact) :
    ((review check_949a73e321a1_10 e).1 = .recorded ↔
      check_949a73e321a1_10.verbs ≠ [] ∧ e.scope check_949a73e321a1_10.context = .yes ∧
      e.sameSubject check_949a73e321a1_10.subject = .yes ∧
      ∀ v ∈ check_949a73e321a1_10.verbs, e.measure v check_949a73e321a1_10.subject = .yes) ∧
    review check_949a73e321a1_10 {e with outcome := f} = ((review check_949a73e321a1_10 e).1, f check_949a73e321a1_10.subject) :=
  ⟨recorded_iff check_949a73e321a1_10 e, outcome_independent check_949a73e321a1_10 e f⟩
example : tests check_949a73e321a1_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第十六条（节选）　支持企业作为创新主体，加大研发投入，提升研发能力，鼓励企业通过购买科技成果、技术入股和联合转化等方式，承接研究开发机构、高等院校的科技成果并实施转化。
工作措施与目标分列核对
-/
def check_949a73e321a1_16 : Rule :=
  ⟨"", ["支持"], "企业作为创新主体，加大研发投入，提升研发能力，鼓励企业通过购买科技成果、技术入股和联合转化等方式，承接研究开发机构、高等院校的科技成果并实施转化"⟩
theorem rule_949a73e321a1_16 (e : Evidence) (f : String → Fact) :
    ((review check_949a73e321a1_16 e).1 = .recorded ↔
      check_949a73e321a1_16.verbs ≠ [] ∧ e.scope check_949a73e321a1_16.context = .yes ∧
      e.sameSubject check_949a73e321a1_16.subject = .yes ∧
      ∀ v ∈ check_949a73e321a1_16.verbs, e.measure v check_949a73e321a1_16.subject = .yes) ∧
    review check_949a73e321a1_16 {e with outcome := f} = ((review check_949a73e321a1_16 e).1, f check_949a73e321a1_16.subject) :=
  ⟨recorded_iff check_949a73e321a1_16 e, outcome_independent check_949a73e321a1_16 e f⟩
example : tests check_949a73e321a1_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第十七条（节选）　鼓励研究开发机构、高等院校、企业与农业技术推广机构、农民专业合作社以及农户建立技术合作和利益分配机制。
工作措施与目标分列核对
-/
def check_949a73e321a1_17 : Rule :=
  ⟨"", ["鼓励"], "研究开发机构、高等院校、企业与农业技术推广机构、农民专业合作社以及农户建立技术合作和利益分配机制"⟩
theorem rule_949a73e321a1_17 (e : Evidence) (f : String → Fact) :
    ((review check_949a73e321a1_17 e).1 = .recorded ↔
      check_949a73e321a1_17.verbs ≠ [] ∧ e.scope check_949a73e321a1_17.context = .yes ∧
      e.sameSubject check_949a73e321a1_17.subject = .yes ∧
      ∀ v ∈ check_949a73e321a1_17.verbs, e.measure v check_949a73e321a1_17.subject = .yes) ∧
    review check_949a73e321a1_17 {e with outcome := f} = ((review check_949a73e321a1_17 e).1, f check_949a73e321a1_17.subject) :=
  ⟨recorded_iff check_949a73e321a1_17 e, outcome_independent check_949a73e321a1_17 e f⟩
example : tests check_949a73e321a1_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第十一条（节选）　鼓励和支持开发、推广应用先进的农业技术，鼓励和支持农业劳动者和农业生产经营组织应用先进的农业技术。
两项措施逐项核对
-/
def check_66632dc0095a_11 : Rule :=
  ⟨"", ["鼓励", "支持"], "开发、推广应用先进的农业技术，鼓励和支持农业劳动者和农业生产经营组织应用先进的农业技术"⟩
theorem rule_66632dc0095a_11 (e : Evidence) (f : String → Fact) :
    ((review check_66632dc0095a_11 e).1 = .recorded ↔
      check_66632dc0095a_11.verbs ≠ [] ∧ e.scope check_66632dc0095a_11.context = .yes ∧
      e.sameSubject check_66632dc0095a_11.subject = .yes ∧
      ∀ v ∈ check_66632dc0095a_11.verbs, e.measure v check_66632dc0095a_11.subject = .yes) ∧
    review check_66632dc0095a_11 {e with outcome := f} = ((review check_66632dc0095a_11 e).1, f check_66632dc0095a_11.subject) :=
  ⟨recorded_iff check_66632dc0095a_11 e, outcome_independent check_66632dc0095a_11 e f⟩
example : tests check_66632dc0095a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二十六条（节选）　鼓励和支持建立土地经营权流转市场或者农村产权交易市场，完善土地经营权服务体系，促进农村资源与社会资本对接，推动承包地集约化和农业适度规模化经营。
两项措施逐项核对
-/
def check_1a0bd231b1a7_26 : Rule :=
  ⟨"", ["鼓励", "支持"], "建立土地经营权流转市场或者农村产权交易市场，完善土地经营权服务体系，促进农村资源与社会资本对接，推动承包地集约化和农业适度规模化经营"⟩
theorem rule_1a0bd231b1a7_26 (e : Evidence) (f : String → Fact) :
    ((review check_1a0bd231b1a7_26 e).1 = .recorded ↔
      check_1a0bd231b1a7_26.verbs ≠ [] ∧ e.scope check_1a0bd231b1a7_26.context = .yes ∧
      e.sameSubject check_1a0bd231b1a7_26.subject = .yes ∧
      ∀ v ∈ check_1a0bd231b1a7_26.verbs, e.measure v check_1a0bd231b1a7_26.subject = .yes) ∧
    review check_1a0bd231b1a7_26 {e with outcome := f} = ((review check_1a0bd231b1a7_26 e).1, f check_1a0bd231b1a7_26.subject) :=
  ⟨recorded_iff check_1a0bd231b1a7_26 e, outcome_independent check_1a0bd231b1a7_26 e f⟩
example : tests check_1a0bd231b1a7_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第十一条（节选）　鼓励农民专业合作社成员按照依法自愿有偿的原则，以股份合作、转包、出租等形式向农民专业合作社流转土地经营权。
工作措施与目标分列核对
-/
def check_1bb28c7ffae0_11 : Rule :=
  ⟨"", ["鼓励"], "农民专业合作社成员按照依法自愿有偿的原则，以股份合作、转包、出租等形式向农民专业合作社流转土地经营权"⟩
theorem rule_1bb28c7ffae0_11 (e : Evidence) (f : String → Fact) :
    ((review check_1bb28c7ffae0_11 e).1 = .recorded ↔
      check_1bb28c7ffae0_11.verbs ≠ [] ∧ e.scope check_1bb28c7ffae0_11.context = .yes ∧
      e.sameSubject check_1bb28c7ffae0_11.subject = .yes ∧
      ∀ v ∈ check_1bb28c7ffae0_11.verbs, e.measure v check_1bb28c7ffae0_11.subject = .yes) ∧
    review check_1bb28c7ffae0_11 {e with outcome := f} = ((review check_1bb28c7ffae0_11 e).1, f check_1bb28c7ffae0_11.subject) :=
  ⟨recorded_iff check_1bb28c7ffae0_11 e, outcome_independent check_1bb28c7ffae0_11 e f⟩
example : tests check_1bb28c7ffae0_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二十三条（节选）　鼓励和支持供销合作社领办、创办农民专业合作社。
两项措施逐项核对
-/
def check_1bb28c7ffae0_23 : Rule :=
  ⟨"", ["鼓励", "支持"], "供销合作社领办、创办农民专业合作社"⟩
theorem rule_1bb28c7ffae0_23 (e : Evidence) (f : String → Fact) :
    ((review check_1bb28c7ffae0_23 e).1 = .recorded ↔
      check_1bb28c7ffae0_23.verbs ≠ [] ∧ e.scope check_1bb28c7ffae0_23.context = .yes ∧
      e.sameSubject check_1bb28c7ffae0_23.subject = .yes ∧
      ∀ v ∈ check_1bb28c7ffae0_23.verbs, e.measure v check_1bb28c7ffae0_23.subject = .yes) ∧
    review check_1bb28c7ffae0_23 {e with outcome := f} = ((review check_1bb28c7ffae0_23 e).1, f check_1bb28c7ffae0_23.subject) :=
  ⟨recorded_iff check_1bb28c7ffae0_23 e, outcome_independent check_1bb28c7ffae0_23 e f⟩
example : tests check_1bb28c7ffae0_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第二十六条（节选）　鼓励政府性融资担保机构和其他融资担保机构将农民专业合作社纳入贷款担保范围,为符合条件的农民专业合作社提供融资担保服务。
工作措施与目标分列核对
-/
def check_1bb28c7ffae0_26 : Rule :=
  ⟨"", ["鼓励"], "政府性融资担保机构和其他融资担保机构将农民专业合作社纳入贷款担保范围,为符合条件的农民专业合作社提供融资担保服务"⟩
theorem rule_1bb28c7ffae0_26 (e : Evidence) (f : String → Fact) :
    ((review check_1bb28c7ffae0_26 e).1 = .recorded ↔
      check_1bb28c7ffae0_26.verbs ≠ [] ∧ e.scope check_1bb28c7ffae0_26.context = .yes ∧
      e.sameSubject check_1bb28c7ffae0_26.subject = .yes ∧
      ∀ v ∈ check_1bb28c7ffae0_26.verbs, e.measure v check_1bb28c7ffae0_26.subject = .yes) ∧
    review check_1bb28c7ffae0_26 {e with outcome := f} = ((review check_1bb28c7ffae0_26 e).1, f check_1bb28c7ffae0_26.subject) :=
  ⟨recorded_iff check_1bb28c7ffae0_26 e, outcome_independent check_1bb28c7ffae0_26 e f⟩
example : tests check_1bb28c7ffae0_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第十二条（节选）　自治区完善边境管控协调联动机制，统筹协调边境管控工作，完善人防、物防、技防结合的边境立体化防控体系建设，维护国家主权和领土完整。
工作措施与目标分列核对
-/
def check_3eae60db6476_12 : Rule :=
  ⟨"自治区", ["完善"], "边境管控协调联动机制，统筹协调边境管控工作，完善人防、物防、技防结合的边境立体化防控体系建设，维护国家主权和领土完整"⟩
theorem rule_3eae60db6476_12 (e : Evidence) (f : String → Fact) :
    ((review check_3eae60db6476_12 e).1 = .recorded ↔
      check_3eae60db6476_12.verbs ≠ [] ∧ e.scope check_3eae60db6476_12.context = .yes ∧
      e.sameSubject check_3eae60db6476_12.subject = .yes ∧
      ∀ v ∈ check_3eae60db6476_12.verbs, e.measure v check_3eae60db6476_12.subject = .yes) ∧
    review check_3eae60db6476_12 {e with outcome := f} = ((review check_3eae60db6476_12 e).1, f check_3eae60db6476_12.subject) :=
  ⟨recorded_iff check_3eae60db6476_12 e, outcome_independent check_3eae60db6476_12 e f⟩
example : tests check_3eae60db6476_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第十八条（节选）　自治区实施文化润疆工程，继承和弘扬中华优秀传统文化，培育和践行社会主义核心价值观，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同。
工作措施与目标分列核对
-/
def check_3eae60db6476_18 : Rule :=
  ⟨"自治区", ["实施"], "文化润疆工程，继承和弘扬中华优秀传统文化，培育和践行社会主义核心价值观，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同"⟩
theorem rule_3eae60db6476_18 (e : Evidence) (f : String → Fact) :
    ((review check_3eae60db6476_18 e).1 = .recorded ↔
      check_3eae60db6476_18.verbs ≠ [] ∧ e.scope check_3eae60db6476_18.context = .yes ∧
      e.sameSubject check_3eae60db6476_18.subject = .yes ∧
      ∀ v ∈ check_3eae60db6476_18.verbs, e.measure v check_3eae60db6476_18.subject = .yes) ∧
    review check_3eae60db6476_18 {e with outcome := f} = ((review check_3eae60db6476_18 e).1, f check_3eae60db6476_18.subject) :=
  ⟨recorded_iff check_3eae60db6476_18 e, outcome_independent check_3eae60db6476_18 e f⟩
example : tests check_3eae60db6476_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二十一条（节选）　自治区依法保障数据安全，规范数据处理活动。
工作措施与目标分列核对
-/
def check_3eae60db6476_21 : Rule :=
  ⟨"自治区依法", ["保障"], "数据安全，规范数据处理活动"⟩
theorem rule_3eae60db6476_21 (e : Evidence) (f : String → Fact) :
    ((review check_3eae60db6476_21 e).1 = .recorded ↔
      check_3eae60db6476_21.verbs ≠ [] ∧ e.scope check_3eae60db6476_21.context = .yes ∧
      e.sameSubject check_3eae60db6476_21.subject = .yes ∧
      ∀ v ∈ check_3eae60db6476_21.verbs, e.measure v check_3eae60db6476_21.subject = .yes) ∧
    review check_3eae60db6476_21 {e with outcome := f} = ((review check_3eae60db6476_21 e).1, f check_3eae60db6476_21.subject) :=
  ⟨recorded_iff check_3eae60db6476_21 e, outcome_independent check_3eae60db6476_21 e f⟩
example : tests check_3eae60db6476_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第二十三条（节选）　各级人民政府依法保护公民宗教信仰自由和正常宗教活动，坚持宗教独立自主自办原则，坚持新疆伊斯兰教中国化方向，积极引导宗教与社会主义社会相适应。
工作措施与目标分列核对
-/
def check_3eae60db6476_23 : Rule :=
  ⟨"各级人民政府", ["依法保护"], "公民宗教信仰自由和正常宗教活动，坚持宗教独立自主自办原则，坚持新疆伊斯兰教中国化方向，积极引导宗教与社会主义社会相适应"⟩
theorem rule_3eae60db6476_23 (e : Evidence) (f : String → Fact) :
    ((review check_3eae60db6476_23 e).1 = .recorded ↔
      check_3eae60db6476_23.verbs ≠ [] ∧ e.scope check_3eae60db6476_23.context = .yes ∧
      e.sameSubject check_3eae60db6476_23.subject = .yes ∧
      ∀ v ∈ check_3eae60db6476_23.verbs, e.measure v check_3eae60db6476_23.subject = .yes) ∧
    review check_3eae60db6476_23 {e with outcome := f} = ((review check_3eae60db6476_23 e).1, f check_3eae60db6476_23.subject) :=
  ⟨recorded_iff check_3eae60db6476_23 e, outcome_independent check_3eae60db6476_23 e f⟩
example : tests check_3eae60db6476_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三条（节选）　坚持劳动者自主就业、市场调节就业、政府促进就业和鼓励创业的方针，多渠道扩大就业，提升就业质量。
工作措施与目标分列核对
-/
def check_b55d1ba6d076_3 : Rule :=
  ⟨"坚持劳动者自主就业、市场调节就业、政府", ["促进"], "就业和鼓励创业的方针，多渠道扩大就业，提升就业质量"⟩
theorem rule_b55d1ba6d076_3 (e : Evidence) (f : String → Fact) :
    ((review check_b55d1ba6d076_3 e).1 = .recorded ↔
      check_b55d1ba6d076_3.verbs ≠ [] ∧ e.scope check_b55d1ba6d076_3.context = .yes ∧
      e.sameSubject check_b55d1ba6d076_3.subject = .yes ∧
      ∀ v ∈ check_b55d1ba6d076_3.verbs, e.measure v check_b55d1ba6d076_3.subject = .yes) ∧
    review check_b55d1ba6d076_3 {e with outcome := f} = ((review check_b55d1ba6d076_3 e).1, f check_b55d1ba6d076_3.subject) :=
  ⟨recorded_iff check_b55d1ba6d076_3 e, outcome_independent check_b55d1ba6d076_3 e f⟩
example : tests check_b55d1ba6d076_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第二十五条（节选）　鼓励农村劳动力就近就地就业和跨区域务工就业。
工作措施与目标分列核对
-/
def check_b55d1ba6d076_25 : Rule :=
  ⟨"", ["鼓励"], "农村劳动力就近就地就业和跨区域务工就业"⟩
theorem rule_b55d1ba6d076_25 (e : Evidence) (f : String → Fact) :
    ((review check_b55d1ba6d076_25 e).1 = .recorded ↔
      check_b55d1ba6d076_25.verbs ≠ [] ∧ e.scope check_b55d1ba6d076_25.context = .yes ∧
      e.sameSubject check_b55d1ba6d076_25.subject = .yes ∧
      ∀ v ∈ check_b55d1ba6d076_25.verbs, e.measure v check_b55d1ba6d076_25.subject = .yes) ∧
    review check_b55d1ba6d076_25 {e with outcome := f} = ((review check_b55d1ba6d076_25 e).1, f check_b55d1ba6d076_25.subject) :=
  ⟨recorded_iff check_b55d1ba6d076_25 e, outcome_independent check_b55d1ba6d076_25 e f⟩
example : tests check_b55d1ba6d076_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第七条（节选）　鼓励和支持档案科学研究和技术创新，促进科技成果和大数据、人工智能等信息技术在档案收集、整理、保护、利用以及信息化建设等方面的转化和应用，推动档案科技进步。
两项措施逐项核对
-/
def check_0a95932082e7_7 : Rule :=
  ⟨"", ["鼓励", "支持"], "档案科学研究和技术创新，促进科技成果和大数据、人工智能等信息技术在档案收集、整理、保护、利用以及信息化建设等方面的转化和应用，推动档案科技进步"⟩
theorem rule_0a95932082e7_7 (e : Evidence) (f : String → Fact) :
    ((review check_0a95932082e7_7 e).1 = .recorded ↔
      check_0a95932082e7_7.verbs ≠ [] ∧ e.scope check_0a95932082e7_7.context = .yes ∧
      e.sameSubject check_0a95932082e7_7.subject = .yes ∧
      ∀ v ∈ check_0a95932082e7_7.verbs, e.measure v check_0a95932082e7_7.subject = .yes) ∧
    review check_0a95932082e7_7 {e with outcome := f} = ((review check_0a95932082e7_7 e).1, f check_0a95932082e7_7.subject) :=
  ⟨recorded_iff check_0a95932082e7_7 e, outcome_independent check_0a95932082e7_7 e f⟩
example : tests check_0a95932082e7_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第九条（节选）　鼓励和支持在区内外开展档案工作交流，加强与援疆省市在档案领域的合作。
两项措施逐项核对
-/
def check_0a95932082e7_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "在区内外开展档案工作交流，加强与援疆省市在档案领域的合作"⟩
theorem rule_0a95932082e7_9 (e : Evidence) (f : String → Fact) :
    ((review check_0a95932082e7_9 e).1 = .recorded ↔
      check_0a95932082e7_9.verbs ≠ [] ∧ e.scope check_0a95932082e7_9.context = .yes ∧
      e.sameSubject check_0a95932082e7_9.subject = .yes ∧
      ∀ v ∈ check_0a95932082e7_9.verbs, e.measure v check_0a95932082e7_9.subject = .yes) ∧
    review check_0a95932082e7_9 {e with outcome := f} = ((review check_0a95932082e7_9 e).1, f check_0a95932082e7_9.subject) :=
  ⟨recorded_iff check_0a95932082e7_9 e, outcome_independent check_0a95932082e7_9 e f⟩
example : tests check_0a95932082e7_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第二十三条（节选）　鼓励综合档案馆收集或者代存本行政区域内社会组织、基层群众性自治组织、家庭和个人等形成的对国家和社会有利用价值的档案。
工作措施与目标分列核对
-/
def check_0a95932082e7_23 : Rule :=
  ⟨"", ["鼓励"], "综合档案馆收集或者代存本行政区域内社会组织、基层群众性自治组织、家庭和个人等形成的对国家和社会有利用价值的档案"⟩
theorem rule_0a95932082e7_23 (e : Evidence) (f : String → Fact) :
    ((review check_0a95932082e7_23 e).1 = .recorded ↔
      check_0a95932082e7_23.verbs ≠ [] ∧ e.scope check_0a95932082e7_23.context = .yes ∧
      e.sameSubject check_0a95932082e7_23.subject = .yes ∧
      ∀ v ∈ check_0a95932082e7_23.verbs, e.measure v check_0a95932082e7_23.subject = .yes) ∧
    review check_0a95932082e7_23 {e with outcome := f} = ((review check_0a95932082e7_23 e).1, f check_0a95932082e7_23.subject) :=
  ⟨recorded_iff check_0a95932082e7_23 e, outcome_independent check_0a95932082e7_23 e f⟩
example : tests check_0a95932082e7_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第四十条（节选）　县级以上人民政府鼓励和支持对地理信息产业新业态、新模式采取包容审慎的监督管理方式，为地理信息产业创新发展营造良好环境。
两项措施逐项核对
-/
def check_4b95d4548d2d_40 : Rule :=
  ⟨"县级以上人民政府", ["鼓励", "支持"], "对地理信息产业新业态、新模式采取包容审慎的监督管理方式，为地理信息产业创新发展营造良好环境"⟩
theorem rule_4b95d4548d2d_40 (e : Evidence) (f : String → Fact) :
    ((review check_4b95d4548d2d_40 e).1 = .recorded ↔
      check_4b95d4548d2d_40.verbs ≠ [] ∧ e.scope check_4b95d4548d2d_40.context = .yes ∧
      e.sameSubject check_4b95d4548d2d_40.subject = .yes ∧
      ∀ v ∈ check_4b95d4548d2d_40.verbs, e.measure v check_4b95d4548d2d_40.subject = .yes) ∧
    review check_4b95d4548d2d_40 {e with outcome := f} = ((review check_4b95d4548d2d_40 e).1, f check_4b95d4548d2d_40.subject) :=
  ⟨recorded_iff check_4b95d4548d2d_40 e, outcome_independent check_4b95d4548d2d_40 e f⟩
example : tests check_4b95d4548d2d_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第四条（节选）　鼓励引进国内外先进技术、人才和资金从事渔业生产。
工作措施与目标分列核对
-/
def check_671a464ead47_4 : Rule :=
  ⟨"", ["鼓励"], "引进国内外先进技术、人才和资金从事渔业生产"⟩
theorem rule_671a464ead47_4 (e : Evidence) (f : String → Fact) :
    ((review check_671a464ead47_4 e).1 = .recorded ↔
      check_671a464ead47_4.verbs ≠ [] ∧ e.scope check_671a464ead47_4.context = .yes ∧
      e.sameSubject check_671a464ead47_4.subject = .yes ∧
      ∀ v ∈ check_671a464ead47_4.verbs, e.measure v check_671a464ead47_4.subject = .yes) ∧
    review check_671a464ead47_4 {e with outcome := f} = ((review check_671a464ead47_4 e).1, f check_671a464ead47_4.subject) :=
  ⟨recorded_iff check_671a464ead47_4 e, outcome_independent check_671a464ead47_4 e f⟩
example : tests check_671a464ead47_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三十八条（节选）　县级以上人民政府鼓励和支持企业开展节能产品认证。
两项措施逐项核对
-/
def check_9c5d8ecfc70d_38 : Rule :=
  ⟨"县级以上人民政府", ["鼓励", "支持"], "企业开展节能产品认证"⟩
theorem rule_9c5d8ecfc70d_38 (e : Evidence) (f : String → Fact) :
    ((review check_9c5d8ecfc70d_38 e).1 = .recorded ↔
      check_9c5d8ecfc70d_38.verbs ≠ [] ∧ e.scope check_9c5d8ecfc70d_38.context = .yes ∧
      e.sameSubject check_9c5d8ecfc70d_38.subject = .yes ∧
      ∀ v ∈ check_9c5d8ecfc70d_38.verbs, e.measure v check_9c5d8ecfc70d_38.subject = .yes) ∧
    review check_9c5d8ecfc70d_38 {e with outcome := f} = ((review check_9c5d8ecfc70d_38 e).1, f check_9c5d8ecfc70d_38.subject) :=
  ⟨recorded_iff check_9c5d8ecfc70d_38 e, outcome_independent check_9c5d8ecfc70d_38 e f⟩
example : tests check_9c5d8ecfc70d_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三十九条（节选）　鼓励金融机构加大对节能领域项目的信贷投放，优先为符合条件的节能技术研究开发、节能产品生产以及节能技术改造等项目提供信贷支持。
工作措施与目标分列核对
-/
def check_9c5d8ecfc70d_39 : Rule :=
  ⟨"", ["鼓励"], "金融机构加大对节能领域项目的信贷投放，优先为符合条件的节能技术研究开发、节能产品生产以及节能技术改造等项目提供信贷支持"⟩
theorem rule_9c5d8ecfc70d_39 (e : Evidence) (f : String → Fact) :
    ((review check_9c5d8ecfc70d_39 e).1 = .recorded ↔
      check_9c5d8ecfc70d_39.verbs ≠ [] ∧ e.scope check_9c5d8ecfc70d_39.context = .yes ∧
      e.sameSubject check_9c5d8ecfc70d_39.subject = .yes ∧
      ∀ v ∈ check_9c5d8ecfc70d_39.verbs, e.measure v check_9c5d8ecfc70d_39.subject = .yes) ∧
    review check_9c5d8ecfc70d_39 {e with outcome := f} = ((review check_9c5d8ecfc70d_39 e).1, f check_9c5d8ecfc70d_39.subject) :=
  ⟨recorded_iff check_9c5d8ecfc70d_39 e, outcome_independent check_9c5d8ecfc70d_39 e f⟩
example : tests check_9c5d8ecfc70d_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第十二条（节选）　鼓励有条件的用人单位采取合理措施，为职工接送未满十二周岁的子女上下学提供便利。
工作措施与目标分列核对
-/
def check_fc88c3d63b66_12 : Rule :=
  ⟨"", ["鼓励"], "有条件的用人单位采取合理措施，为职工接送未满十二周岁的子女上下学提供便利"⟩
theorem rule_fc88c3d63b66_12 (e : Evidence) (f : String → Fact) :
    ((review check_fc88c3d63b66_12 e).1 = .recorded ↔
      check_fc88c3d63b66_12.verbs ≠ [] ∧ e.scope check_fc88c3d63b66_12.context = .yes ∧
      e.sameSubject check_fc88c3d63b66_12.subject = .yes ∧
      ∀ v ∈ check_fc88c3d63b66_12.verbs, e.measure v check_fc88c3d63b66_12.subject = .yes) ∧
    review check_fc88c3d63b66_12 {e with outcome := f} = ((review check_fc88c3d63b66_12 e).1, f check_fc88c3d63b66_12.subject) :=
  ⟨recorded_iff check_fc88c3d63b66_12 e, outcome_independent check_fc88c3d63b66_12 e f⟩
example : tests check_fc88c3d63b66_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第十六条（节选）　鼓励将家庭教育工作纳入对口援疆帮扶内容，加强对家庭教育工作相对薄弱地区的资源倾斜力度，推动城乡家庭教育工作均衡发展。
工作措施与目标分列核对
-/
def check_fc88c3d63b66_16 : Rule :=
  ⟨"", ["鼓励"], "将家庭教育工作纳入对口援疆帮扶内容，加强对家庭教育工作相对薄弱地区的资源倾斜力度，推动城乡家庭教育工作均衡发展"⟩
theorem rule_fc88c3d63b66_16 (e : Evidence) (f : String → Fact) :
    ((review check_fc88c3d63b66_16 e).1 = .recorded ↔
      check_fc88c3d63b66_16.verbs ≠ [] ∧ e.scope check_fc88c3d63b66_16.context = .yes ∧
      e.sameSubject check_fc88c3d63b66_16.subject = .yes ∧
      ∀ v ∈ check_fc88c3d63b66_16.verbs, e.measure v check_fc88c3d63b66_16.subject = .yes) ∧
    review check_fc88c3d63b66_16 {e with outcome := f} = ((review check_fc88c3d63b66_16 e).1, f check_fc88c3d63b66_16.subject) :=
  ⟨recorded_iff check_fc88c3d63b66_16 e, outcome_independent check_fc88c3d63b66_16 e f⟩
example : tests check_fc88c3d63b66_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第十七条（节选）　鼓励和支持家庭教育与人工智能融合发展，研发易于接受、便于互动、科学有效的家庭教育指导服务新媒体产品，探索开展个性化、定制化家庭教育指导服务。
两项措施逐项核对
-/
def check_fc88c3d63b66_17 : Rule :=
  ⟨"", ["鼓励", "支持"], "家庭教育与人工智能融合发展，研发易于接受、便于互动、科学有效的家庭教育指导服务新媒体产品，探索开展个性化、定制化家庭教育指导服务"⟩
theorem rule_fc88c3d63b66_17 (e : Evidence) (f : String → Fact) :
    ((review check_fc88c3d63b66_17 e).1 = .recorded ↔
      check_fc88c3d63b66_17.verbs ≠ [] ∧ e.scope check_fc88c3d63b66_17.context = .yes ∧
      e.sameSubject check_fc88c3d63b66_17.subject = .yes ∧
      ∀ v ∈ check_fc88c3d63b66_17.verbs, e.measure v check_fc88c3d63b66_17.subject = .yes) ∧
    review check_fc88c3d63b66_17 {e with outcome := f} = ((review check_fc88c3d63b66_17 e).1, f check_fc88c3d63b66_17.subject) :=
  ⟨recorded_iff check_fc88c3d63b66_17 e, outcome_independent check_fc88c3d63b66_17 e f⟩
example : tests check_fc88c3d63b66_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第十八条（节选）　鼓励和支持社会工作者、志愿者参与家庭教育指导服务工作。
两项措施逐项核对
-/
def check_fc88c3d63b66_18 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会工作者、志愿者参与家庭教育指导服务工作"⟩
theorem rule_fc88c3d63b66_18 (e : Evidence) (f : String → Fact) :
    ((review check_fc88c3d63b66_18 e).1 = .recorded ↔
      check_fc88c3d63b66_18.verbs ≠ [] ∧ e.scope check_fc88c3d63b66_18.context = .yes ∧
      e.sameSubject check_fc88c3d63b66_18.subject = .yes ∧
      ∀ v ∈ check_fc88c3d63b66_18.verbs, e.measure v check_fc88c3d63b66_18.subject = .yes) ∧
    review check_fc88c3d63b66_18 {e with outcome := f} = ((review check_fc88c3d63b66_18 e).1, f check_fc88c3d63b66_18.subject) :=
  ⟨recorded_iff check_fc88c3d63b66_18 e, outcome_independent check_fc88c3d63b66_18 e f⟩
example : tests check_fc88c3d63b66_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第六条（节选）　县级以上人民政府建立健全多元化投融资服务体系，支持和引导社会资本参与市场化运作的数字化转型和数据要素开发、增值，加强对各类资金的统筹引导，提升投资质量和效益。
工作措施与目标分列核对
-/
def check_2f1dadf24251_6 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "健全多元化投融资服务体系，支持和引导社会资本参与市场化运作的数字化转型和数据要素开发、增值，加强对各类资金的统筹引导，提升投资质量和效益"⟩
theorem rule_2f1dadf24251_6 (e : Evidence) (f : String → Fact) :
    ((review check_2f1dadf24251_6 e).1 = .recorded ↔
      check_2f1dadf24251_6.verbs ≠ [] ∧ e.scope check_2f1dadf24251_6.context = .yes ∧
      e.sameSubject check_2f1dadf24251_6.subject = .yes ∧
      ∀ v ∈ check_2f1dadf24251_6.verbs, e.measure v check_2f1dadf24251_6.subject = .yes) ∧
    review check_2f1dadf24251_6 {e with outcome := f} = ((review check_2f1dadf24251_6 e).1, f check_2f1dadf24251_6.subject) :=
  ⟨recorded_iff check_2f1dadf24251_6 e, outcome_independent check_2f1dadf24251_6 e f⟩
example : tests check_2f1dadf24251_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门鼓励和引导企业建立健全数据治理机制，明确数据采集、存储、使用、加工、传输等环节的管理责任，提升数据质量可信度，支持企业依法开展数据的采集汇聚、开发开放等工作，提升数据治理能力。
两项措施逐项核对
-/
def check_2f1dadf24251_28 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["鼓励", "引导"], "企业建立健全数据治理机制，明确数据采集、存储、使用、加工、传输等环节的管理责任，提升数据质量可信度，支持企业依法开展数据的采集汇聚、开发开放等工作，提升数据治理能力"⟩
theorem rule_2f1dadf24251_28 (e : Evidence) (f : String → Fact) :
    ((review check_2f1dadf24251_28 e).1 = .recorded ↔
      check_2f1dadf24251_28.verbs ≠ [] ∧ e.scope check_2f1dadf24251_28.context = .yes ∧
      e.sameSubject check_2f1dadf24251_28.subject = .yes ∧
      ∀ v ∈ check_2f1dadf24251_28.verbs, e.measure v check_2f1dadf24251_28.subject = .yes) ∧
    review check_2f1dadf24251_28 {e with outcome := f} = ((review check_2f1dadf24251_28 e).1, f check_2f1dadf24251_28.subject) :=
  ⟨recorded_iff check_2f1dadf24251_28 e, outcome_independent check_2f1dadf24251_28 e f⟩
example : tests check_2f1dadf24251_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三十八条（节选）　鼓励和引导油气、煤炭、电力、矿业、新能源新材料、农业、文化和旅游、现代物流等领域产业链上下游企业加强数据协作，打造安全可信的数据流通利用基础设施，建立互利共赢的数据流通体系。
两项措施逐项核对
-/
def check_2f1dadf24251_38 : Rule :=
  ⟨"", ["鼓励", "引导"], "油气、煤炭、电力、矿业、新能源新材料、农业、文化和旅游、现代物流等领域产业链上下游企业加强数据协作，打造安全可信的数据流通利用基础设施，建立互利共赢的数据流通体系"⟩
theorem rule_2f1dadf24251_38 (e : Evidence) (f : String → Fact) :
    ((review check_2f1dadf24251_38 e).1 = .recorded ↔
      check_2f1dadf24251_38.verbs ≠ [] ∧ e.scope check_2f1dadf24251_38.context = .yes ∧
      e.sameSubject check_2f1dadf24251_38.subject = .yes ∧
      ∀ v ∈ check_2f1dadf24251_38.verbs, e.measure v check_2f1dadf24251_38.subject = .yes) ∧
    review check_2f1dadf24251_38 {e with outcome := f} = ((review check_2f1dadf24251_38 e).1, f check_2f1dadf24251_38.subject) :=
  ⟨recorded_iff check_2f1dadf24251_38 e, outcome_independent check_2f1dadf24251_38 e f⟩
example : tests check_2f1dadf24251_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四十五条（节选）　鼓励探索多样化、符合数据要素特性的定价模式。
工作措施与目标分列核对
-/
def check_2f1dadf24251_45 : Rule :=
  ⟨"", ["鼓励"], "探索多样化、符合数据要素特性的定价模式"⟩
theorem rule_2f1dadf24251_45 (e : Evidence) (f : String → Fact) :
    ((review check_2f1dadf24251_45 e).1 = .recorded ↔
      check_2f1dadf24251_45.verbs ≠ [] ∧ e.scope check_2f1dadf24251_45.context = .yes ∧
      e.sameSubject check_2f1dadf24251_45.subject = .yes ∧
      ∀ v ∈ check_2f1dadf24251_45.verbs, e.measure v check_2f1dadf24251_45.subject = .yes) ∧
    review check_2f1dadf24251_45 {e with outcome := f} = ((review check_2f1dadf24251_45 e).1, f check_2f1dadf24251_45.subject) :=
  ⟨recorded_iff check_2f1dadf24251_45 e, outcome_independent check_2f1dadf24251_45 e f⟩
example : tests check_2f1dadf24251_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四十九条（节选）　自治区支持并引导数据开发应用，推进数据要素价值转化，促进数字技术与实体经济深度融合，推动数字政府、数字经济、数字社会、数字文化、数字生态文明发展。
两项措施逐项核对
-/
def check_2f1dadf24251_49 : Rule :=
  ⟨"自治区", ["支持", "引导"], "数据开发应用，推进数据要素价值转化，促进数字技术与实体经济深度融合，推动数字政府、数字经济、数字社会、数字文化、数字生态文明发展"⟩
theorem rule_2f1dadf24251_49 (e : Evidence) (f : String → Fact) :
    ((review check_2f1dadf24251_49 e).1 = .recorded ↔
      check_2f1dadf24251_49.verbs ≠ [] ∧ e.scope check_2f1dadf24251_49.context = .yes ∧
      e.sameSubject check_2f1dadf24251_49.subject = .yes ∧
      ∀ v ∈ check_2f1dadf24251_49.verbs, e.measure v check_2f1dadf24251_49.subject = .yes) ∧
    review check_2f1dadf24251_49 {e with outcome := f} = ((review check_2f1dadf24251_49 e).1, f check_2f1dadf24251_49.subject) :=
  ⟨recorded_iff check_2f1dadf24251_49 e, outcome_independent check_2f1dadf24251_49 e f⟩
example : tests check_2f1dadf24251_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第二十条（节选）　鼓励利用当地生态资源优势、特色农产品优势、历史文化优势和民俗风情优势，丰富旅游产品的文化内涵，提高旅游产品品质，建立多层次旅游产品品牌体系，全面提升旅游产品展示和营销水平。
工作措施与目标分列核对
-/
def check_75d03c0d81c4_20 : Rule :=
  ⟨"", ["鼓励"], "利用当地生态资源优势、特色农产品优势、历史文化优势和民俗风情优势，丰富旅游产品的文化内涵，提高旅游产品品质，建立多层次旅游产品品牌体系，全面提升旅游产品展示和营销水平"⟩
theorem rule_75d03c0d81c4_20 (e : Evidence) (f : String → Fact) :
    ((review check_75d03c0d81c4_20 e).1 = .recorded ↔
      check_75d03c0d81c4_20.verbs ≠ [] ∧ e.scope check_75d03c0d81c4_20.context = .yes ∧
      e.sameSubject check_75d03c0d81c4_20.subject = .yes ∧
      ∀ v ∈ check_75d03c0d81c4_20.verbs, e.measure v check_75d03c0d81c4_20.subject = .yes) ∧
    review check_75d03c0d81c4_20 {e with outcome := f} = ((review check_75d03c0d81c4_20 e).1, f check_75d03c0d81c4_20.subject) :=
  ⟨recorded_iff check_75d03c0d81c4_20 e, outcome_independent check_75d03c0d81c4_20 e f⟩
example : tests check_75d03c0d81c4_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三十四条（节选）　鼓励和支持发展具有地方特色的旅游产业，推动生态、历史文化、红色、康养、自驾、研学、民俗文化、边境和低空旅游等特色旅游新业态健康发展。
两项措施逐项核对
-/
def check_75d03c0d81c4_34 : Rule :=
  ⟨"", ["鼓励", "支持"], "发展具有地方特色的旅游产业，推动生态、历史文化、红色、康养、自驾、研学、民俗文化、边境和低空旅游等特色旅游新业态健康发展"⟩
theorem rule_75d03c0d81c4_34 (e : Evidence) (f : String → Fact) :
    ((review check_75d03c0d81c4_34 e).1 = .recorded ↔
      check_75d03c0d81c4_34.verbs ≠ [] ∧ e.scope check_75d03c0d81c4_34.context = .yes ∧
      e.sameSubject check_75d03c0d81c4_34.subject = .yes ∧
      ∀ v ∈ check_75d03c0d81c4_34.verbs, e.measure v check_75d03c0d81c4_34.subject = .yes) ∧
    review check_75d03c0d81c4_34 {e with outcome := f} = ((review check_75d03c0d81c4_34 e).1, f check_75d03c0d81c4_34.subject) :=
  ⟨recorded_iff check_75d03c0d81c4_34 e, outcome_independent check_75d03c0d81c4_34 e f⟩
example : tests check_75d03c0d81c4_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四十四条（节选）　鼓励旅游经营者依托本地自然和社会文化资源发展特色民宿，推动民宿品牌化发展。
工作措施与目标分列核对
-/
def check_75d03c0d81c4_44 : Rule :=
  ⟨"", ["鼓励"], "旅游经营者依托本地自然和社会文化资源发展特色民宿，推动民宿品牌化发展"⟩
theorem rule_75d03c0d81c4_44 (e : Evidence) (f : String → Fact) :
    ((review check_75d03c0d81c4_44 e).1 = .recorded ↔
      check_75d03c0d81c4_44.verbs ≠ [] ∧ e.scope check_75d03c0d81c4_44.context = .yes ∧
      e.sameSubject check_75d03c0d81c4_44.subject = .yes ∧
      ∀ v ∈ check_75d03c0d81c4_44.verbs, e.measure v check_75d03c0d81c4_44.subject = .yes) ∧
    review check_75d03c0d81c4_44 {e with outcome := f} = ((review check_75d03c0d81c4_44 e).1, f check_75d03c0d81c4_44.subject) :=
  ⟨recorded_iff check_75d03c0d81c4_44 e, outcome_independent check_75d03c0d81c4_44 e f⟩
example : tests check_75d03c0d81c4_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五十条（节选）　鼓励旅游经营者开发利用互联网平台，提供在线旅游服务，提升旅游信息化服务水平。
工作措施与目标分列核对
-/
def check_75d03c0d81c4_50 : Rule :=
  ⟨"", ["鼓励"], "旅游经营者开发利用互联网平台，提供在线旅游服务，提升旅游信息化服务水平"⟩
theorem rule_75d03c0d81c4_50 (e : Evidence) (f : String → Fact) :
    ((review check_75d03c0d81c4_50 e).1 = .recorded ↔
      check_75d03c0d81c4_50.verbs ≠ [] ∧ e.scope check_75d03c0d81c4_50.context = .yes ∧
      e.sameSubject check_75d03c0d81c4_50.subject = .yes ∧
      ∀ v ∈ check_75d03c0d81c4_50.verbs, e.measure v check_75d03c0d81c4_50.subject = .yes) ∧
    review check_75d03c0d81c4_50 {e with outcome := f} = ((review check_75d03c0d81c4_50 e).1, f check_75d03c0d81c4_50.subject) :=
  ⟨recorded_iff check_75d03c0d81c4_50 e, outcome_independent check_75d03c0d81c4_50 e f⟩
example : tests check_75d03c0d81c4_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五十九条（节选）　鼓励实施限量、预约、错峰旅游服务。
工作措施与目标分列核对
-/
def check_75d03c0d81c4_59 : Rule :=
  ⟨"", ["鼓励"], "实施限量、预约、错峰旅游服务"⟩
theorem rule_75d03c0d81c4_59 (e : Evidence) (f : String → Fact) :
    ((review check_75d03c0d81c4_59 e).1 = .recorded ↔
      check_75d03c0d81c4_59.verbs ≠ [] ∧ e.scope check_75d03c0d81c4_59.context = .yes ∧
      e.sameSubject check_75d03c0d81c4_59.subject = .yes ∧
      ∀ v ∈ check_75d03c0d81c4_59.verbs, e.measure v check_75d03c0d81c4_59.subject = .yes) ∧
    review check_75d03c0d81c4_59 {e with outcome := f} = ((review check_75d03c0d81c4_59 e).1, f check_75d03c0d81c4_59.subject) :=
  ⟨recorded_iff check_75d03c0d81c4_59 e, outcome_independent check_75d03c0d81c4_59 e f⟩
example : tests check_75d03c0d81c4_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三十二条（节选）　鼓励社会团体通过自律公约等方式，推动团体标准的实施。
工作措施与目标分列核对
-/
def check_6faa9a96f8e2_32 : Rule :=
  ⟨"", ["鼓励"], "社会团体通过自律公约等方式，推动团体标准的实施"⟩
theorem rule_6faa9a96f8e2_32 (e : Evidence) (f : String → Fact) :
    ((review check_6faa9a96f8e2_32 e).1 = .recorded ↔
      check_6faa9a96f8e2_32.verbs ≠ [] ∧ e.scope check_6faa9a96f8e2_32.context = .yes ∧
      e.sameSubject check_6faa9a96f8e2_32.subject = .yes ∧
      ∀ v ∈ check_6faa9a96f8e2_32.verbs, e.measure v check_6faa9a96f8e2_32.subject = .yes) ∧
    review check_6faa9a96f8e2_32 {e with outcome := f} = ((review check_6faa9a96f8e2_32 e).1, f check_6faa9a96f8e2_32.subject) :=
  ⟨recorded_iff check_6faa9a96f8e2_32 e, outcome_independent check_6faa9a96f8e2_32 e f⟩
example : tests check_6faa9a96f8e2_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第二十五条（节选）　鼓励棉花生产经营者采取订单式生产、代加工等多种形式进行经营，推动棉花产业链、价值链、供应链深度融合，形成棉花生产、加工、销售、承储、纺织一体化的新型合作模式，促进棉花产业向规模化、集约化、数智化方向发展。
工作措施与目标分列核对
-/
def check_f236b964ad48_25 : Rule :=
  ⟨"", ["鼓励"], "棉花生产经营者采取订单式生产、代加工等多种形式进行经营，推动棉花产业链、价值链、供应链深度融合，形成棉花生产、加工、销售、承储、纺织一体化的新型合作模式，促进棉花产业向规模化、集约化、数智化方向发展"⟩
theorem rule_f236b964ad48_25 (e : Evidence) (f : String → Fact) :
    ((review check_f236b964ad48_25 e).1 = .recorded ↔
      check_f236b964ad48_25.verbs ≠ [] ∧ e.scope check_f236b964ad48_25.context = .yes ∧
      e.sameSubject check_f236b964ad48_25.subject = .yes ∧
      ∀ v ∈ check_f236b964ad48_25.verbs, e.measure v check_f236b964ad48_25.subject = .yes) ∧
    review check_f236b964ad48_25 {e with outcome := f} = ((review check_f236b964ad48_25 e).1, f check_f236b964ad48_25.subject) :=
  ⟨recorded_iff check_f236b964ad48_25 e, outcome_independent check_f236b964ad48_25 e f⟩
example : tests check_f236b964ad48_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三十一条（节选）　自治区鼓励依法开展气象信息服务活动，支持与气象信息服务有关的科研开发和成果推广应用，引导和吸引社会资本支持气象信息产业发展。
工作措施与目标分列核对
-/
def check_be94c747ad50_31 : Rule :=
  ⟨"自治区", ["鼓励"], "依法开展气象信息服务活动，支持与气象信息服务有关的科研开发和成果推广应用，引导和吸引社会资本支持气象信息产业发展"⟩
theorem rule_be94c747ad50_31 (e : Evidence) (f : String → Fact) :
    ((review check_be94c747ad50_31 e).1 = .recorded ↔
      check_be94c747ad50_31.verbs ≠ [] ∧ e.scope check_be94c747ad50_31.context = .yes ∧
      e.sameSubject check_be94c747ad50_31.subject = .yes ∧
      ∀ v ∈ check_be94c747ad50_31.verbs, e.measure v check_be94c747ad50_31.subject = .yes) ∧
    review check_be94c747ad50_31 {e with outcome := f} = ((review check_be94c747ad50_31 e).1, f check_be94c747ad50_31.subject) :=
  ⟨recorded_iff check_be94c747ad50_31 e, outcome_independent check_be94c747ad50_31 e f⟩
example : tests check_be94c747ad50_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第十三条（节选）　县级以上人民政府林业草原主管部门建立湿地保护专家咨询机制，对湿地保护规划和名录编制、资源评估、生态修复，以及在湿地范围内开展保护和利用等活动提供技术咨询、评估、论证等服务。
工作措施与目标分列核对
-/
def check_a8a0ffc29d56_13 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", ["建立"], "湿地保护专家咨询机制，对湿地保护规划和名录编制、资源评估、生态修复，以及在湿地范围内开展保护和利用等活动提供技术咨询、评估、论证等服务"⟩
theorem rule_a8a0ffc29d56_13 (e : Evidence) (f : String → Fact) :
    ((review check_a8a0ffc29d56_13 e).1 = .recorded ↔
      check_a8a0ffc29d56_13.verbs ≠ [] ∧ e.scope check_a8a0ffc29d56_13.context = .yes ∧
      e.sameSubject check_a8a0ffc29d56_13.subject = .yes ∧
      ∀ v ∈ check_a8a0ffc29d56_13.verbs, e.measure v check_a8a0ffc29d56_13.subject = .yes) ∧
    review check_a8a0ffc29d56_13 {e with outcome := f} = ((review check_a8a0ffc29d56_13 e).1, f check_a8a0ffc29d56_13.subject) :=
  ⟨recorded_iff check_a8a0ffc29d56_13 e, outcome_independent check_a8a0ffc29d56_13 e f⟩
example : tests check_a8a0ffc29d56_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第七条（节选）　鼓励国家机关、企业事业单位、社会组织以及个人以各种形式为爱国卫生工作提供支持。
工作措施与目标分列核对
-/
def check_a50b22545b23_7 : Rule :=
  ⟨"", ["鼓励"], "国家机关、企业事业单位、社会组织以及个人以各种形式为爱国卫生工作提供支持"⟩
theorem rule_a50b22545b23_7 (e : Evidence) (f : String → Fact) :
    ((review check_a50b22545b23_7 e).1 = .recorded ↔
      check_a50b22545b23_7.verbs ≠ [] ∧ e.scope check_a50b22545b23_7.context = .yes ∧
      e.sameSubject check_a50b22545b23_7.subject = .yes ∧
      ∀ v ∈ check_a50b22545b23_7.verbs, e.measure v check_a50b22545b23_7.subject = .yes) ∧
    review check_a50b22545b23_7 {e with outcome := f} = ((review check_a50b22545b23_7 e).1, f check_a50b22545b23_7.subject) :=
  ⟨recorded_iff check_a50b22545b23_7 e, outcome_independent check_a50b22545b23_7 e f⟩
example : tests check_a50b22545b23_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第八条（节选）　鼓励玛纳斯非物质文化遗产保护研究机构和相关艺术团体之间加强协同配合，开展学术研讨。
工作措施与目标分列核对
-/
def check_f1681b35eb3d_8 : Rule :=
  ⟨"", ["鼓励"], "玛纳斯非物质文化遗产保护研究机构和相关艺术团体之间加强协同配合，开展学术研讨"⟩
theorem rule_f1681b35eb3d_8 (e : Evidence) (f : String → Fact) :
    ((review check_f1681b35eb3d_8 e).1 = .recorded ↔
      check_f1681b35eb3d_8.verbs ≠ [] ∧ e.scope check_f1681b35eb3d_8.context = .yes ∧
      e.sameSubject check_f1681b35eb3d_8.subject = .yes ∧
      ∀ v ∈ check_f1681b35eb3d_8.verbs, e.measure v check_f1681b35eb3d_8.subject = .yes) ∧
    review check_f1681b35eb3d_8 {e with outcome := f} = ((review check_f1681b35eb3d_8 e).1, f check_f1681b35eb3d_8.subject) :=
  ⟨recorded_iff check_f1681b35eb3d_8 e, outcome_independent check_f1681b35eb3d_8 e f⟩
example : tests check_f1681b35eb3d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织通过研究、收藏、展示、传承、捐赠、志愿服务等方式参与玛纳斯非物质文化遗产保护工作。
两项措施逐项核对
-/
def check_f1681b35eb3d_9 : Rule :=
  ⟨"", ["鼓励", "支持"], "公民、法人和其他组织通过研究、收藏、展示、传承、捐赠、志愿服务等方式参与玛纳斯非物质文化遗产保护工作"⟩
theorem rule_f1681b35eb3d_9 (e : Evidence) (f : String → Fact) :
    ((review check_f1681b35eb3d_9 e).1 = .recorded ↔
      check_f1681b35eb3d_9.verbs ≠ [] ∧ e.scope check_f1681b35eb3d_9.context = .yes ∧
      e.sameSubject check_f1681b35eb3d_9.subject = .yes ∧
      ∀ v ∈ check_f1681b35eb3d_9.verbs, e.measure v check_f1681b35eb3d_9.subject = .yes) ∧
    review check_f1681b35eb3d_9 {e with outcome := f} = ((review check_f1681b35eb3d_9 e).1, f check_f1681b35eb3d_9.subject) :=
  ⟨recorded_iff check_f1681b35eb3d_9 e, outcome_independent check_f1681b35eb3d_9 e f⟩
example : tests check_f1681b35eb3d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第二十一条（节选）　鼓励和支持非物质文化遗产保护中心、玛纳斯非物质文化遗产保护研究机构、代表性传承人与旅游景区（点）合作，在旅游景区（点）内开展玛纳斯非物质文化遗产演出、展示活动，促进文化与旅游融合发展。
两项措施逐项核对
-/
def check_f1681b35eb3d_21 : Rule :=
  ⟨"", ["鼓励", "支持"], "非物质文化遗产保护中心、玛纳斯非物质文化遗产保护研究机构、代表性传承人与旅游景区（点）合作，在旅游景区（点）内开展玛纳斯非物质文化遗产演出、展示活动，促进文化与旅游融合发展"⟩
theorem rule_f1681b35eb3d_21 (e : Evidence) (f : String → Fact) :
    ((review check_f1681b35eb3d_21 e).1 = .recorded ↔
      check_f1681b35eb3d_21.verbs ≠ [] ∧ e.scope check_f1681b35eb3d_21.context = .yes ∧
      e.sameSubject check_f1681b35eb3d_21.subject = .yes ∧
      ∀ v ∈ check_f1681b35eb3d_21.verbs, e.measure v check_f1681b35eb3d_21.subject = .yes) ∧
    review check_f1681b35eb3d_21 {e with outcome := f} = ((review check_f1681b35eb3d_21 e).1, f check_f1681b35eb3d_21.subject) :=
  ⟨recorded_iff check_f1681b35eb3d_21 e, outcome_independent check_f1681b35eb3d_21 e f⟩
example : tests check_f1681b35eb3d_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三十六条（节选）　自治区实行矿山企业矿产开发监督管理年度检查制度。
工作措施与目标分列核对
-/
def check_262cd64c1084_36 : Rule :=
  ⟨"自治区", ["实行"], "矿山企业矿产开发监督管理年度检查制度"⟩
theorem rule_262cd64c1084_36 (e : Evidence) (f : String → Fact) :
    ((review check_262cd64c1084_36 e).1 = .recorded ↔
      check_262cd64c1084_36.verbs ≠ [] ∧ e.scope check_262cd64c1084_36.context = .yes ∧
      e.sameSubject check_262cd64c1084_36.subject = .yes ∧
      ∀ v ∈ check_262cd64c1084_36.verbs, e.measure v check_262cd64c1084_36.subject = .yes) ∧
    review check_262cd64c1084_36 {e with outcome := f} = ((review check_262cd64c1084_36 e).1, f check_262cd64c1084_36.subject) :=
  ⟨recorded_iff check_262cd64c1084_36 e, outcome_independent check_262cd64c1084_36 e f⟩
example : tests check_262cd64c1084_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第九条（节选）　自治区建立健全社会信用体系，加强政务诚信、商务诚信、社会诚信和司法公信等重点领域诚信建设，优化全社会信用环境，为经济社会高质量发展提供有效支撑。
工作措施与目标分列核对
-/
def check_e1a22fb29741_9 : Rule :=
  ⟨"自治区", ["建立"], "健全社会信用体系，加强政务诚信、商务诚信、社会诚信和司法公信等重点领域诚信建设，优化全社会信用环境，为经济社会高质量发展提供有效支撑"⟩
theorem rule_e1a22fb29741_9 (e : Evidence) (f : String → Fact) :
    ((review check_e1a22fb29741_9 e).1 = .recorded ↔
      check_e1a22fb29741_9.verbs ≠ [] ∧ e.scope check_e1a22fb29741_9.context = .yes ∧
      e.sameSubject check_e1a22fb29741_9.subject = .yes ∧
      ∀ v ∈ check_e1a22fb29741_9.verbs, e.measure v check_e1a22fb29741_9.subject = .yes) ∧
    review check_e1a22fb29741_9 {e with outcome := f} = ((review check_e1a22fb29741_9 e).1, f check_e1a22fb29741_9.subject) :=
  ⟨recorded_iff check_e1a22fb29741_9 e, outcome_independent check_e1a22fb29741_9 e f⟩
example : tests check_e1a22fb29741_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三十六条（节选）　鼓励对守信激励措施实行清单制管理。
工作措施与目标分列核对
-/
def check_e1a22fb29741_36 : Rule :=
  ⟨"", ["鼓励"], "对守信激励措施实行清单制管理"⟩
theorem rule_e1a22fb29741_36 (e : Evidence) (f : String → Fact) :
    ((review check_e1a22fb29741_36 e).1 = .recorded ↔
      check_e1a22fb29741_36.verbs ≠ [] ∧ e.scope check_e1a22fb29741_36.context = .yes ∧
      e.sameSubject check_e1a22fb29741_36.subject = .yes ∧
      ∀ v ∈ check_e1a22fb29741_36.verbs, e.measure v check_e1a22fb29741_36.subject = .yes) ∧
    review check_e1a22fb29741_36 {e with outcome := f} = ((review check_e1a22fb29741_36 e).1, f check_e1a22fb29741_36.subject) :=
  ⟨recorded_iff check_e1a22fb29741_36 e, outcome_independent check_e1a22fb29741_36 e f⟩
example : tests check_e1a22fb29741_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第六条（节选）　鼓励境内外社会组织和个人捐助科普事业。
工作措施与目标分列核对
-/
def check_48693efb5448_6 : Rule :=
  ⟨"", ["鼓励"], "境内外社会组织和个人捐助科普事业"⟩
theorem rule_48693efb5448_6 (e : Evidence) (f : String → Fact) :
    ((review check_48693efb5448_6 e).1 = .recorded ↔
      check_48693efb5448_6.verbs ≠ [] ∧ e.scope check_48693efb5448_6.context = .yes ∧
      e.sameSubject check_48693efb5448_6.subject = .yes ∧
      ∀ v ∈ check_48693efb5448_6.verbs, e.measure v check_48693efb5448_6.subject = .yes) ∧
    review check_48693efb5448_6 {e with outcome := f} = ((review check_48693efb5448_6 e).1, f check_48693efb5448_6.subject) :=
  ⟨recorded_iff check_48693efb5448_6 e, outcome_independent check_48693efb5448_6 e f⟩
example : tests check_48693efb5448_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第二十四条（节选）　鼓励和支持大学生、专家、学者和专业技术人员参与各种科普志愿活动。
两项措施逐项核对
-/
def check_48693efb5448_24 : Rule :=
  ⟨"", ["鼓励", "支持"], "大学生、专家、学者和专业技术人员参与各种科普志愿活动"⟩
theorem rule_48693efb5448_24 (e : Evidence) (f : String → Fact) :
    ((review check_48693efb5448_24 e).1 = .recorded ↔
      check_48693efb5448_24.verbs ≠ [] ∧ e.scope check_48693efb5448_24.context = .yes ∧
      e.sameSubject check_48693efb5448_24.subject = .yes ∧
      ∀ v ∈ check_48693efb5448_24.verbs, e.measure v check_48693efb5448_24.subject = .yes) ∧
    review check_48693efb5448_24 {e with outcome := f} = ((review check_48693efb5448_24 e).1, f check_48693efb5448_24.subject) :=
  ⟨recorded_iff check_48693efb5448_24 e, outcome_independent check_48693efb5448_24 e f⟩
example : tests check_48693efb5448_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第十条（节选）　支持红十字公益事业发展是全社会的共同责任。
工作措施与目标分列核对
-/
def check_e1d3c94569c8_10 : Rule :=
  ⟨"", ["支持"], "红十字公益事业发展是全社会的共同责任"⟩
theorem rule_e1d3c94569c8_10 (e : Evidence) (f : String → Fact) :
    ((review check_e1d3c94569c8_10 e).1 = .recorded ↔
      check_e1d3c94569c8_10.verbs ≠ [] ∧ e.scope check_e1d3c94569c8_10.context = .yes ∧
      e.sameSubject check_e1d3c94569c8_10.subject = .yes ∧
      ∀ v ∈ check_e1d3c94569c8_10.verbs, e.measure v check_e1d3c94569c8_10.subject = .yes) ∧
    review check_e1d3c94569c8_10 {e with outcome := f} = ((review check_e1d3c94569c8_10 e).1, f check_e1d3c94569c8_10.subject) :=
  ⟨recorded_iff check_e1d3c94569c8_10 e, outcome_independent check_e1d3c94569c8_10 e f⟩
example : tests check_e1d3c94569c8_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第五条（节选）　网络文明建设实行党委统一领导、政府组织实施、部门各负其责、社会协同推进、群众共同参与的工作机制。
工作措施与目标分列核对
-/
def check_d5b18d4c8fee_5 : Rule :=
  ⟨"网络文明建设实行党委统一领导、政府", ["组织"], "实施、部门各负其责、社会协同推进、群众共同参与的工作机制"⟩
theorem rule_d5b18d4c8fee_5 (e : Evidence) (f : String → Fact) :
    ((review check_d5b18d4c8fee_5 e).1 = .recorded ↔
      check_d5b18d4c8fee_5.verbs ≠ [] ∧ e.scope check_d5b18d4c8fee_5.context = .yes ∧
      e.sameSubject check_d5b18d4c8fee_5.subject = .yes ∧
      ∀ v ∈ check_d5b18d4c8fee_5.verbs, e.measure v check_d5b18d4c8fee_5.subject = .yes) ∧
    review check_d5b18d4c8fee_5 {e with outcome := f} = ((review check_d5b18d4c8fee_5 e).1, f check_d5b18d4c8fee_5.subject) :=
  ⟨recorded_iff check_d5b18d4c8fee_5 e, outcome_independent check_d5b18d4c8fee_5 e f⟩
example : tests check_d5b18d4c8fee_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第二十七条（节选）　鼓励网络主播、短视频创作者等互联网内容生产者在网络直播、短视频制作等活动中以国家通用语言文字为基本的用语用字。
工作措施与目标分列核对
-/
def check_d5b18d4c8fee_27 : Rule :=
  ⟨"", ["鼓励"], "网络主播、短视频创作者等互联网内容生产者在网络直播、短视频制作等活动中以国家通用语言文字为基本的用语用字"⟩
theorem rule_d5b18d4c8fee_27 (e : Evidence) (f : String → Fact) :
    ((review check_d5b18d4c8fee_27 e).1 = .recorded ↔
      check_d5b18d4c8fee_27.verbs ≠ [] ∧ e.scope check_d5b18d4c8fee_27.context = .yes ∧
      e.sameSubject check_d5b18d4c8fee_27.subject = .yes ∧
      ∀ v ∈ check_d5b18d4c8fee_27.verbs, e.measure v check_d5b18d4c8fee_27.subject = .yes) ∧
    review check_d5b18d4c8fee_27 {e with outcome := f} = ((review check_d5b18d4c8fee_27 e).1, f check_d5b18d4c8fee_27.subject) :=
  ⟨recorded_iff check_d5b18d4c8fee_27 e, outcome_independent check_d5b18d4c8fee_27 e f⟩
example : tests check_d5b18d4c8fee_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第六条（节选）　县级以上老龄工作委员会统筹协调本行政区域内老龄工作。
工作措施与目标分列核对
-/
def check_5483536fd485_6 : Rule :=
  ⟨"县级以上老龄工作委员会", ["统筹"], "协调本行政区域内老龄工作"⟩
theorem rule_5483536fd485_6 (e : Evidence) (f : String → Fact) :
    ((review check_5483536fd485_6 e).1 = .recorded ↔
      check_5483536fd485_6.verbs ≠ [] ∧ e.scope check_5483536fd485_6.context = .yes ∧
      e.sameSubject check_5483536fd485_6.subject = .yes ∧
      ∀ v ∈ check_5483536fd485_6.verbs, e.measure v check_5483536fd485_6.subject = .yes) ∧
    review check_5483536fd485_6 {e with outcome := f} = ((review check_5483536fd485_6 e).1, f check_5483536fd485_6.subject) :=
  ⟨recorded_iff check_5483536fd485_6 e, outcome_independent check_5483536fd485_6 e f⟩
example : tests check_5483536fd485_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第十一条（节选）　鼓励成年子女与老年父母就近居住或者共同生活，履行赡养义务、承担照料责任。
工作措施与目标分列核对
-/
def check_5483536fd485_11 : Rule :=
  ⟨"", ["鼓励"], "成年子女与老年父母就近居住或者共同生活，履行赡养义务、承担照料责任"⟩
theorem rule_5483536fd485_11 (e : Evidence) (f : String → Fact) :
    ((review check_5483536fd485_11 e).1 = .recorded ↔
      check_5483536fd485_11.verbs ≠ [] ∧ e.scope check_5483536fd485_11.context = .yes ∧
      e.sameSubject check_5483536fd485_11.subject = .yes ∧
      ∀ v ∈ check_5483536fd485_11.verbs, e.measure v check_5483536fd485_11.subject = .yes) ∧
    review check_5483536fd485_11 {e with outcome := f} = ((review check_5483536fd485_11 e).1, f check_5483536fd485_11.subject) :=
  ⟨recorded_iff check_5483536fd485_11 e, outcome_independent check_5483536fd485_11 e f⟩
example : tests check_5483536fd485_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第四十条（节选）　鼓励和支持老年人以志愿服务形式参与基层民主监督、移风易俗、民事调解、文教卫生、民族团结进步创建等活动。
两项措施逐项核对
-/
def check_5483536fd485_40 : Rule :=
  ⟨"", ["鼓励", "支持"], "老年人以志愿服务形式参与基层民主监督、移风易俗、民事调解、文教卫生、民族团结进步创建等活动"⟩
theorem rule_5483536fd485_40 (e : Evidence) (f : String → Fact) :
    ((review check_5483536fd485_40 e).1 = .recorded ↔
      check_5483536fd485_40.verbs ≠ [] ∧ e.scope check_5483536fd485_40.context = .yes ∧
      e.sameSubject check_5483536fd485_40.subject = .yes ∧
      ∀ v ∈ check_5483536fd485_40.verbs, e.measure v check_5483536fd485_40.subject = .yes) ∧
    review check_5483536fd485_40 {e with outcome := f} = ((review check_5483536fd485_40 e).1, f check_5483536fd485_40.subject) :=
  ⟨recorded_iff check_5483536fd485_40 e, outcome_independent check_5483536fd485_40 e f⟩
example : tests check_5483536fd485_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第四条（节选）　县级以上人民政府建立健全艾滋病防治工作协调机制和工作机制，对有关部门承担的艾滋病防治工作进行考核、监督。
工作措施与目标分列核对
-/
def check_ff72401dd178_4 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "健全艾滋病防治工作协调机制和工作机制，对有关部门承担的艾滋病防治工作进行考核、监督"⟩
theorem rule_ff72401dd178_4 (e : Evidence) (f : String → Fact) :
    ((review check_ff72401dd178_4 e).1 = .recorded ↔
      check_ff72401dd178_4.verbs ≠ [] ∧ e.scope check_ff72401dd178_4.context = .yes ∧
      e.sameSubject check_ff72401dd178_4.subject = .yes ∧
      ∀ v ∈ check_ff72401dd178_4.verbs, e.measure v check_ff72401dd178_4.subject = .yes) ∧
    review check_ff72401dd178_4 {e with outcome := f} = ((review check_ff72401dd178_4 e).1, f check_ff72401dd178_4.subject) :=
  ⟨recorded_iff check_ff72401dd178_4 e, outcome_independent check_ff72401dd178_4 e f⟩
example : tests check_ff72401dd178_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第八条（节选）　鼓励公民、法人和其他组织参与质量促进活动。
工作措施与目标分列核对
-/
def check_a65e1a4bdf0d_8 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织参与质量促进活动"⟩
theorem rule_a65e1a4bdf0d_8 (e : Evidence) (f : String → Fact) :
    ((review check_a65e1a4bdf0d_8 e).1 = .recorded ↔
      check_a65e1a4bdf0d_8.verbs ≠ [] ∧ e.scope check_a65e1a4bdf0d_8.context = .yes ∧
      e.sameSubject check_a65e1a4bdf0d_8.subject = .yes ∧
      ∀ v ∈ check_a65e1a4bdf0d_8.verbs, e.measure v check_a65e1a4bdf0d_8.subject = .yes) ∧
    review check_a65e1a4bdf0d_8 {e with outcome := f} = ((review check_a65e1a4bdf0d_8 e).1, f check_a65e1a4bdf0d_8.subject) :=
  ⟨recorded_iff check_a65e1a4bdf0d_8 e, outcome_independent check_a65e1a4bdf0d_8 e f⟩
example : tests check_a65e1a4bdf0d_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第九条（节选）　鼓励企业事业单位、社会组织等社会各方共同参与质量基础设施建设。
工作措施与目标分列核对
-/
def check_a65e1a4bdf0d_9 : Rule :=
  ⟨"", ["鼓励"], "企业事业单位、社会组织等社会各方共同参与质量基础设施建设"⟩
theorem rule_a65e1a4bdf0d_9 (e : Evidence) (f : String → Fact) :
    ((review check_a65e1a4bdf0d_9 e).1 = .recorded ↔
      check_a65e1a4bdf0d_9.verbs ≠ [] ∧ e.scope check_a65e1a4bdf0d_9.context = .yes ∧
      e.sameSubject check_a65e1a4bdf0d_9.subject = .yes ∧
      ∀ v ∈ check_a65e1a4bdf0d_9.verbs, e.measure v check_a65e1a4bdf0d_9.subject = .yes) ∧
    review check_a65e1a4bdf0d_9 {e with outcome := f} = ((review check_a65e1a4bdf0d_9 e).1, f check_a65e1a4bdf0d_9.subject) :=
  ⟨recorded_iff check_a65e1a4bdf0d_9 e, outcome_independent check_a65e1a4bdf0d_9 e f⟩
example : tests check_a65e1a4bdf0d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第十三条（节选）　县级以上人民政府推动建立以企业为主体、市场为导向、政产学研用深度融合的质量创新驱动机制，协同开展质量领域技术、管理、制度创新。
工作措施与目标分列核对
-/
def check_a65e1a4bdf0d_13 : Rule :=
  ⟨"县级以上人民政府", ["推动"], "建立以企业为主体、市场为导向、政产学研用深度融合的质量创新驱动机制，协同开展质量领域技术、管理、制度创新"⟩
theorem rule_a65e1a4bdf0d_13 (e : Evidence) (f : String → Fact) :
    ((review check_a65e1a4bdf0d_13 e).1 = .recorded ↔
      check_a65e1a4bdf0d_13.verbs ≠ [] ∧ e.scope check_a65e1a4bdf0d_13.context = .yes ∧
      e.sameSubject check_a65e1a4bdf0d_13.subject = .yes ∧
      ∀ v ∈ check_a65e1a4bdf0d_13.verbs, e.measure v check_a65e1a4bdf0d_13.subject = .yes) ∧
    review check_a65e1a4bdf0d_13 {e with outcome := f} = ((review check_a65e1a4bdf0d_13 e).1, f check_a65e1a4bdf0d_13.subject) :=
  ⟨recorded_iff check_a65e1a4bdf0d_13 e, outcome_independent check_a65e1a4bdf0d_13 e f⟩
example : tests check_a65e1a4bdf0d_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第十五条（节选）　鼓励企业创新质量管理理念、方法、工具，推动全员、全要素、全过程、全数据的新型质量管理体系应用。
工作措施与目标分列核对
-/
def check_a65e1a4bdf0d_15 : Rule :=
  ⟨"", ["鼓励"], "企业创新质量管理理念、方法、工具，推动全员、全要素、全过程、全数据的新型质量管理体系应用"⟩
theorem rule_a65e1a4bdf0d_15 (e : Evidence) (f : String → Fact) :
    ((review check_a65e1a4bdf0d_15 e).1 = .recorded ↔
      check_a65e1a4bdf0d_15.verbs ≠ [] ∧ e.scope check_a65e1a4bdf0d_15.context = .yes ∧
      e.sameSubject check_a65e1a4bdf0d_15.subject = .yes ∧
      ∀ v ∈ check_a65e1a4bdf0d_15.verbs, e.measure v check_a65e1a4bdf0d_15.subject = .yes) ∧
    review check_a65e1a4bdf0d_15 {e with outcome := f} = ((review check_a65e1a4bdf0d_15 e).1, f check_a65e1a4bdf0d_15.subject) :=
  ⟨recorded_iff check_a65e1a4bdf0d_15 e, outcome_independent check_a65e1a4bdf0d_15 e f⟩
example : tests check_a65e1a4bdf0d_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
