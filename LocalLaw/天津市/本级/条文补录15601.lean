import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第三十四条（节选）　鼓励开展海上、陆路、航空货运代理服务及多式联运代理服务、集装箱班列承包等，服务“一带一路”沿线国家和地区的转口贸易发展。
地方行动与政策成效分开记录
-/
def check_fa197034e485_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "开展海上、陆路、航空货运代理服务及多式联运代理服务、集装箱班列承包等，服务“一带一路”沿线国家和地区的转口贸易发展"⟩
theorem rule_fa197034e485_34 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_34 e).1 = .recorded ↔
      check_fa197034e485_34.verbs ≠ [] ∧ e.scope check_fa197034e485_34.context = .yes ∧
      e.sameSubject check_fa197034e485_34.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_34.verbs, e.measure v check_fa197034e485_34.subject = .yes) ∧
    review check_fa197034e485_34 {e with outcome := f} = ((review check_fa197034e485_34 e).1, f check_fa197034e485_34.subject) :=
  ⟨recorded_iff check_fa197034e485_34 e, outcome_independent check_fa197034e485_34 e f⟩
example : tests check_fa197034e485_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第十三条（节选）　管委会设立企业发展专项资金，支持示范区内企业开展科技创新、产业发展、人才引进、平台建设、挂牌上市等活动，提升企业自主创新能力和市场竞争力。
地方行动与政策成效分开记录
-/
def check_3a3560ea55e1_13 : Rule :=
  ⟨"管委会设立企业", ["发展"], "专项资金，支持示范区内企业开展科技创新、产业发展、人才引进、平台建设、挂牌上市等活动，提升企业自主创新能力和市场竞争力"⟩
theorem rule_3a3560ea55e1_13 (e : Evidence) (f : String → Fact) :
    ((review check_3a3560ea55e1_13 e).1 = .recorded ↔
      check_3a3560ea55e1_13.verbs ≠ [] ∧ e.scope check_3a3560ea55e1_13.context = .yes ∧
      e.sameSubject check_3a3560ea55e1_13.subject = .yes ∧
      ∀ v ∈ check_3a3560ea55e1_13.verbs, e.measure v check_3a3560ea55e1_13.subject = .yes) ∧
    review check_3a3560ea55e1_13 {e with outcome := f} = ((review check_3a3560ea55e1_13 e).1, f check_3a3560ea55e1_13.subject) :=
  ⟨recorded_iff check_3a3560ea55e1_13 e, outcome_independent check_3a3560ea55e1_13 e f⟩
example : tests check_3a3560ea55e1_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三条（节选）　本市大力发展中医药事业，坚持中西医并重的方针，遵循中医药发展规律，坚持传承和创新相结合，保持和发挥津沽中医药特色和优势，增强中医药服务能力，提高中医药服务质量。
地方行动与政策成效分开记录
-/
def check_fe8bfe3d2452_3 : Rule :=
  ⟨"本市大力", ["发展"], "中医药事业，坚持中西医并重的方针，遵循中医药发展规律，坚持传承和创新相结合，保持和发挥津沽中医药特色和优势，增强中医药服务能力，提高中医药服务质量"⟩
theorem rule_fe8bfe3d2452_3 (e : Evidence) (f : String → Fact) :
    ((review check_fe8bfe3d2452_3 e).1 = .recorded ↔
      check_fe8bfe3d2452_3.verbs ≠ [] ∧ e.scope check_fe8bfe3d2452_3.context = .yes ∧
      e.sameSubject check_fe8bfe3d2452_3.subject = .yes ∧
      ∀ v ∈ check_fe8bfe3d2452_3.verbs, e.measure v check_fe8bfe3d2452_3.subject = .yes) ∧
    review check_fe8bfe3d2452_3 {e with outcome := f} = ((review check_fe8bfe3d2452_3 e).1, f check_fe8bfe3d2452_3.subject) :=
  ⟨recorded_iff check_fe8bfe3d2452_3 e, outcome_independent check_fe8bfe3d2452_3 e f⟩
example : tests check_fe8bfe3d2452_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第四条（节选）　本市完善融预防保健、疾病治疗和康复于一体的中医药服务体系，提供覆盖全民和全生命周期的中医药健康服务。
地方行动与政策成效分开记录
-/
def check_fe8bfe3d2452_4 : Rule :=
  ⟨"本市", ["完善"], "融预防保健、疾病治疗和康复于一体的中医药服务体系，提供覆盖全民和全生命周期的中医药健康服务"⟩
theorem rule_fe8bfe3d2452_4 (e : Evidence) (f : String → Fact) :
    ((review check_fe8bfe3d2452_4 e).1 = .recorded ↔
      check_fe8bfe3d2452_4.verbs ≠ [] ∧ e.scope check_fe8bfe3d2452_4.context = .yes ∧
      e.sameSubject check_fe8bfe3d2452_4.subject = .yes ∧
      ∀ v ∈ check_fe8bfe3d2452_4.verbs, e.measure v check_fe8bfe3d2452_4.subject = .yes) ∧
    review check_fe8bfe3d2452_4 {e with outcome := f} = ((review check_fe8bfe3d2452_4 e).1, f check_fe8bfe3d2452_4.subject) :=
  ⟨recorded_iff check_fe8bfe3d2452_4 e, outcome_independent check_fe8bfe3d2452_4 e f⟩
example : tests check_fe8bfe3d2452_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第二十九条（节选）　本市支持中医药产业创新发展，推动在中医药产业发展、经营模式、管理体制机制等方面进行改革创新。
地方行动与政策成效分开记录
-/
def check_fe8bfe3d2452_29 : Rule :=
  ⟨"本市", ["支持"], "中医药产业创新发展，推动在中医药产业发展、经营模式、管理体制机制等方面进行改革创新"⟩
theorem rule_fe8bfe3d2452_29 (e : Evidence) (f : String → Fact) :
    ((review check_fe8bfe3d2452_29 e).1 = .recorded ↔
      check_fe8bfe3d2452_29.verbs ≠ [] ∧ e.scope check_fe8bfe3d2452_29.context = .yes ∧
      e.sameSubject check_fe8bfe3d2452_29.subject = .yes ∧
      ∀ v ∈ check_fe8bfe3d2452_29.verbs, e.measure v check_fe8bfe3d2452_29.subject = .yes) ∧
    review check_fe8bfe3d2452_29 {e with outcome := f} = ((review check_fe8bfe3d2452_29 e).1, f check_fe8bfe3d2452_29.subject) :=
  ⟨recorded_iff check_fe8bfe3d2452_29 e, outcome_independent check_fe8bfe3d2452_29 e f⟩
example : tests check_fe8bfe3d2452_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第三条（节选）　乡、民族乡、镇人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_97138df545c7_3 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_97138df545c7_3 (e : Evidence) (f : String → Fact) :
    ((review check_97138df545c7_3 e).1 = .recorded ↔
      check_97138df545c7_3.verbs ≠ [] ∧ e.scope check_97138df545c7_3.context = .yes ∧
      e.sameSubject check_97138df545c7_3.subject = .yes ∧
      ∀ v ∈ check_97138df545c7_3.verbs, e.measure v check_97138df545c7_3.subject = .yes) ∧
    review check_97138df545c7_3 {e with outcome := f} = ((review check_97138df545c7_3 e).1, f check_97138df545c7_3.subject) :=
  ⟨recorded_iff check_97138df545c7_3 e, outcome_independent check_97138df545c7_3 e f⟩
example : tests check_97138df545c7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第四条（节选）　乡、民族乡、镇人民代表大会坚持民主集中制原则，充分发扬民主，集体行使职权。
地方行动与政策成效分开记录
-/
def check_97138df545c7_4 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会", ["坚持"], "民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_97138df545c7_4 (e : Evidence) (f : String → Fact) :
    ((review check_97138df545c7_4 e).1 = .recorded ↔
      check_97138df545c7_4.verbs ≠ [] ∧ e.scope check_97138df545c7_4.context = .yes ∧
      e.sameSubject check_97138df545c7_4.subject = .yes ∧
      ∀ v ∈ check_97138df545c7_4.verbs, e.measure v check_97138df545c7_4.subject = .yes) ∧
    review check_97138df545c7_4 {e with outcome := f} = ((review check_97138df545c7_4 e).1, f check_97138df545c7_4.subject) :=
  ⟨recorded_iff check_97138df545c7_4 e, outcome_independent check_97138df545c7_4 e f⟩
example : tests check_97138df545c7_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四十一条（节选）　本市建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，建设充满活力、和谐有序的善治乡村。
地方行动与政策成效分开记录
-/
def check_a8975c7c9aa4_41 : Rule :=
  ⟨"本市", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，建设充满活力、和谐有序的善治乡村"⟩
theorem rule_a8975c7c9aa4_41 (e : Evidence) (f : String → Fact) :
    ((review check_a8975c7c9aa4_41 e).1 = .recorded ↔
      check_a8975c7c9aa4_41.verbs ≠ [] ∧ e.scope check_a8975c7c9aa4_41.context = .yes ∧
      e.sameSubject check_a8975c7c9aa4_41.subject = .yes ∧
      ∀ v ∈ check_a8975c7c9aa4_41.verbs, e.measure v check_a8975c7c9aa4_41.subject = .yes) ∧
    review check_a8975c7c9aa4_41 {e with outcome := f} = ((review check_a8975c7c9aa4_41 e).1, f check_a8975c7c9aa4_41.subject) :=
  ⟨recorded_iff check_a8975c7c9aa4_41 e, outcome_independent check_a8975c7c9aa4_41 e f⟩
example : tests check_a8975c7c9aa4_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六十一条（节选）　本市依法开展土地经营权流转指导和管理工作，建立土地经营权流转市场和农村土地承包信息应用平台；
地方行动与政策成效分开记录
-/
def check_a8975c7c9aa4_61 : Rule :=
  ⟨"本市依法", ["开展"], "土地经营权流转指导和管理工作，建立土地经营权流转市场和农村土地承包信息应用平台"⟩
theorem rule_a8975c7c9aa4_61 (e : Evidence) (f : String → Fact) :
    ((review check_a8975c7c9aa4_61 e).1 = .recorded ↔
      check_a8975c7c9aa4_61.verbs ≠ [] ∧ e.scope check_a8975c7c9aa4_61.context = .yes ∧
      e.sameSubject check_a8975c7c9aa4_61.subject = .yes ∧
      ∀ v ∈ check_a8975c7c9aa4_61.verbs, e.measure v check_a8975c7c9aa4_61.subject = .yes) ∧
    review check_a8975c7c9aa4_61 {e with outcome := f} = ((review check_a8975c7c9aa4_61 e).1, f check_a8975c7c9aa4_61.subject) :=
  ⟨recorded_iff check_a8975c7c9aa4_61 e, outcome_independent check_a8975c7c9aa4_61 e f⟩
example : tests check_a8975c7c9aa4_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第八条（节选）　本市实施“海河英才”行动计划，健全完善人才发展政策体系，打造人才工作品牌，全方位引育、用好人才，推动构筑人才聚集高地。
地方行动与政策成效分开记录
-/
def check_78f151ec4977_8 : Rule :=
  ⟨"本市", ["实施"], "“海河英才”行动计划，健全完善人才发展政策体系，打造人才工作品牌，全方位引育、用好人才，推动构筑人才聚集高地"⟩
theorem rule_78f151ec4977_8 (e : Evidence) (f : String → Fact) :
    ((review check_78f151ec4977_8 e).1 = .recorded ↔
      check_78f151ec4977_8.verbs ≠ [] ∧ e.scope check_78f151ec4977_8.context = .yes ∧
      e.sameSubject check_78f151ec4977_8.subject = .yes ∧
      ∀ v ∈ check_78f151ec4977_8.verbs, e.measure v check_78f151ec4977_8.subject = .yes) ∧
    review check_78f151ec4977_8 {e with outcome := f} = ((review check_78f151ec4977_8 e).1, f check_78f151ec4977_8.subject) :=
  ⟨recorded_iff check_78f151ec4977_8 e, outcome_independent check_78f151ec4977_8 e f⟩
example : tests check_78f151ec4977_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第十七条（节选）　本市建立健全促进企业家成长和创新经营的体制机制，依托高等学校、领军企业等开展战略管理、市场开拓、经营模式、资本市场等方面的常态化、系统化培训，弘扬企业家精神，培养优秀企业家和职业经理人。
地方行动与政策成效分开记录
-/
def check_78f151ec4977_17 : Rule :=
  ⟨"本市", ["建立健全"], "促进企业家成长和创新经营的体制机制，依托高等学校、领军企业等开展战略管理、市场开拓、经营模式、资本市场等方面的常态化、系统化培训，弘扬企业家精神，培养优秀企业家和职业经理人"⟩
theorem rule_78f151ec4977_17 (e : Evidence) (f : String → Fact) :
    ((review check_78f151ec4977_17 e).1 = .recorded ↔
      check_78f151ec4977_17.verbs ≠ [] ∧ e.scope check_78f151ec4977_17.context = .yes ∧
      e.sameSubject check_78f151ec4977_17.subject = .yes ∧
      ∀ v ∈ check_78f151ec4977_17.verbs, e.measure v check_78f151ec4977_17.subject = .yes) ∧
    review check_78f151ec4977_17 {e with outcome := f} = ((review check_78f151ec4977_17 e).1, f check_78f151ec4977_17.subject) :=
  ⟨recorded_iff check_78f151ec4977_17 e, outcome_independent check_78f151ec4977_17 e f⟩
example : tests check_78f151ec4977_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二十二条（节选）　本市统筹推进各类人才队伍建设，大力培养开发教育、科技、文化、卫生健康、法治、金融、乡村振兴等各领域各方面的专业人才。
地方行动与政策成效分开记录
-/
def check_78f151ec4977_22 : Rule :=
  ⟨"本市", ["统筹"], "推进各类人才队伍建设，大力培养开发教育、科技、文化、卫生健康、法治、金融、乡村振兴等各领域各方面的专业人才"⟩
theorem rule_78f151ec4977_22 (e : Evidence) (f : String → Fact) :
    ((review check_78f151ec4977_22 e).1 = .recorded ↔
      check_78f151ec4977_22.verbs ≠ [] ∧ e.scope check_78f151ec4977_22.context = .yes ∧
      e.sameSubject check_78f151ec4977_22.subject = .yes ∧
      ∀ v ∈ check_78f151ec4977_22.verbs, e.measure v check_78f151ec4977_22.subject = .yes) ∧
    review check_78f151ec4977_22 {e with outcome := f} = ((review check_78f151ec4977_22 e).1, f check_78f151ec4977_22.subject) :=
  ⟨recorded_iff check_78f151ec4977_22 e, outcome_independent check_78f151ec4977_22 e f⟩
example : tests check_78f151ec4977_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二十四条（节选）　本市加强创新联合体建设，支持无人机和新材料、智能轨道交通、智能网联汽车、半导体集成电路、高端装备和智能制造、互联网新经济、动力与电气、电子信息与大数据、生物医药、航空航天等“十大产业人才创新创业联盟”发展，搭建项目对接、人才对接、金融对接平台，提供政策支持和应用场景，推动产业、科技、人才融合发展。
地方行动与政策成效分开记录
-/
def check_78f151ec4977_24 : Rule :=
  ⟨"本市", ["加强"], "创新联合体建设，支持无人机和新材料、智能轨道交通、智能网联汽车、半导体集成电路、高端装备和智能制造、互联网新经济、动力与电气、电子信息与大数据、生物医药、航空航天等“十大产业人才创新创业联盟”发展，搭建项目对接、人才对接、金融对接平台，提供政策支持和应用场景，推动产业、科技、人才融合发展"⟩
theorem rule_78f151ec4977_24 (e : Evidence) (f : String → Fact) :
    ((review check_78f151ec4977_24 e).1 = .recorded ↔
      check_78f151ec4977_24.verbs ≠ [] ∧ e.scope check_78f151ec4977_24.context = .yes ∧
      e.sameSubject check_78f151ec4977_24.subject = .yes ∧
      ∀ v ∈ check_78f151ec4977_24.verbs, e.measure v check_78f151ec4977_24.subject = .yes) ∧
    review check_78f151ec4977_24 {e with outcome := f} = ((review check_78f151ec4977_24 e).1, f check_78f151ec4977_24.subject) :=
  ⟨recorded_iff check_78f151ec4977_24 e, outcome_independent check_78f151ec4977_24 e f⟩
example : tests check_78f151ec4977_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三十四条（节选）　本市坚持融入京津冀人才一体化发展，支持滨海—中关村科技园、宝坻京津中关村科技城、京津合作示范区、武清京津产业新城等建设，吸引和承接相关项目、人才和团队；
地方行动与政策成效分开记录
-/
def check_78f151ec4977_34 : Rule :=
  ⟨"本市", ["坚持"], "融入京津冀人才一体化发展，支持滨海—中关村科技园、宝坻京津中关村科技城、京津合作示范区、武清京津产业新城等建设，吸引和承接相关项目、人才和团队"⟩
theorem rule_78f151ec4977_34 (e : Evidence) (f : String → Fact) :
    ((review check_78f151ec4977_34 e).1 = .recorded ↔
      check_78f151ec4977_34.verbs ≠ [] ∧ e.scope check_78f151ec4977_34.context = .yes ∧
      e.sameSubject check_78f151ec4977_34.subject = .yes ∧
      ∀ v ∈ check_78f151ec4977_34.verbs, e.measure v check_78f151ec4977_34.subject = .yes) ∧
    review check_78f151ec4977_34 {e with outcome := f} = ((review check_78f151ec4977_34 e).1, f check_78f151ec4977_34.subject) :=
  ⟨recorded_iff check_78f151ec4977_34 e, outcome_independent check_78f151ec4977_34 e f⟩
example : tests check_78f151ec4977_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_afc2181346ad_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_afc2181346ad_3 (e : Evidence) (f : String → Fact) :
    ((review check_afc2181346ad_3 e).1 = .recorded ↔
      check_afc2181346ad_3.verbs ≠ [] ∧ e.scope check_afc2181346ad_3.context = .yes ∧
      e.sameSubject check_afc2181346ad_3.subject = .yes ∧
      ∀ v ∈ check_afc2181346ad_3.verbs, e.measure v check_afc2181346ad_3.subject = .yes) ∧
    review check_afc2181346ad_3 {e with outcome := f} = ((review check_afc2181346ad_3 e).1, f check_afc2181346ad_3.subject) :=
  ⟨recorded_iff check_afc2181346ad_3 e, outcome_independent check_afc2181346ad_3 e f⟩
example : tests check_afc2181346ad_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三十三条（节选）　鼓励市场主体融入“一带一路”建设，加强跨境贸易合作，提高企业赴境外投资审批效率，简化核准和备案办理流程。
地方行动与政策成效分开记录
-/
def check_f1fa9058ea0b_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "市场主体融入“一带一路”建设，加强跨境贸易合作，提高企业赴境外投资审批效率，简化核准和备案办理流程"⟩
theorem rule_f1fa9058ea0b_33 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_33 e).1 = .recorded ↔
      check_f1fa9058ea0b_33.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_33.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_33.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_33.verbs, e.measure v check_f1fa9058ea0b_33.subject = .yes) ∧
    review check_f1fa9058ea0b_33 {e with outcome := f} = ((review check_f1fa9058ea0b_33 e).1, f check_f1fa9058ea0b_33.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_33 e, outcome_independent check_f1fa9058ea0b_33 e f⟩
example : tests check_f1fa9058ea0b_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四十六条（节选）　本市加强知识产权保护，完善知识产权保护机制，优化知识产权行政保护与司法保护的衔接，平等保护知识产权权利人和相关权利人的合法权益，对知识产权侵权违法行为，严格依法追究法律责任。
地方行动与政策成效分开记录
-/
def check_f1fa9058ea0b_46 : Rule :=
  ⟨"本市", ["加强"], "知识产权保护，完善知识产权保护机制，优化知识产权行政保护与司法保护的衔接，平等保护知识产权权利人和相关权利人的合法权益，对知识产权侵权违法行为，严格依法追究法律责任"⟩
theorem rule_f1fa9058ea0b_46 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_46 e).1 = .recorded ↔
      check_f1fa9058ea0b_46.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_46.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_46.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_46.verbs, e.measure v check_f1fa9058ea0b_46.subject = .yes) ∧
    review check_f1fa9058ea0b_46 {e with outcome := f} = ((review check_f1fa9058ea0b_46 e).1, f check_f1fa9058ea0b_46.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_46 e, outcome_independent check_f1fa9058ea0b_46 e f⟩
example : tests check_f1fa9058ea0b_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五十四条（节选）　本市坚持绿色发展理念，构建绿色产业体系，倡导绿色生活方式，加快绿色生态屏障建设，加强生态环境保护和修复，推动绿色发展示范城市建设。
地方行动与政策成效分开记录
-/
def check_f1fa9058ea0b_54 : Rule :=
  ⟨"本市", ["坚持"], "绿色发展理念，构建绿色产业体系，倡导绿色生活方式，加快绿色生态屏障建设，加强生态环境保护和修复，推动绿色发展示范城市建设"⟩
theorem rule_f1fa9058ea0b_54 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_54 e).1 = .recorded ↔
      check_f1fa9058ea0b_54.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_54.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_54.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_54.verbs, e.measure v check_f1fa9058ea0b_54.subject = .yes) ∧
    review check_f1fa9058ea0b_54 {e with outcome := f} = ((review check_f1fa9058ea0b_54 e).1, f check_f1fa9058ea0b_54.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_54 e, outcome_independent check_f1fa9058ea0b_54 e f⟩
example : tests check_f1fa9058ea0b_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五十五条（节选）　本市推进智慧城市建设，深化新一代信息技术创新应用，推动信息技术与制造业深度融合，提升基础设施智能化水平，推进城市管理、公共服务等智能化建设，强化信息安全保障。
地方行动与政策成效分开记录
-/
def check_f1fa9058ea0b_55 : Rule :=
  ⟨"本市", ["推进"], "智慧城市建设，深化新一代信息技术创新应用，推动信息技术与制造业深度融合，提升基础设施智能化水平，推进城市管理、公共服务等智能化建设，强化信息安全保障"⟩
theorem rule_f1fa9058ea0b_55 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_55 e).1 = .recorded ↔
      check_f1fa9058ea0b_55.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_55.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_55.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_55.verbs, e.measure v check_f1fa9058ea0b_55.subject = .yes) ∧
    review check_f1fa9058ea0b_55 {e with outcome := f} = ((review check_f1fa9058ea0b_55 e).1, f check_f1fa9058ea0b_55.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_55 e, outcome_independent check_f1fa9058ea0b_55 e f⟩
example : tests check_f1fa9058ea0b_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二十九条（节选）　鼓励和引导高等学校、科研院所将其科研设施和设备、科学数据等科技资源向中小企业开放，遴选优秀教师和科技人员，为中小企业提供培训、指导和技术服务。
同一事项的两项地方行动记录
-/
def check_fd08311c2ccb_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "引导"], "高等学校、科研院所将其科研设施和设备、科学数据等科技资源向中小企业开放，遴选优秀教师和科技人员，为中小企业提供培训、指导和技术服务"⟩
theorem rule_fd08311c2ccb_29 (e : Evidence) (f : String → Fact) :
    ((review check_fd08311c2ccb_29 e).1 = .recorded ↔
      check_fd08311c2ccb_29.verbs ≠ [] ∧ e.scope check_fd08311c2ccb_29.context = .yes ∧
      e.sameSubject check_fd08311c2ccb_29.subject = .yes ∧
      ∀ v ∈ check_fd08311c2ccb_29.verbs, e.measure v check_fd08311c2ccb_29.subject = .yes) ∧
    review check_fd08311c2ccb_29 {e with outcome := f} = ((review check_fd08311c2ccb_29 e).1, f check_fd08311c2ccb_29.subject) :=
  ⟨recorded_iff check_fd08311c2ccb_29 e, outcome_independent check_fd08311c2ccb_29 e f⟩
example : tests check_fd08311c2ccb_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第二十四条（节选）　本市积极发展绿色会展，推动实施绿色会展相关标准，倡导节能、环保、低碳办展，鼓励举办单位、场馆单位、会展服务单位和参展单位采用绿色原材料、应用低碳环保技术，推行绿色产品采购、绿色展台搭建和绿色会展服务，提升绿色办展水平。
地方行动与政策成效分开记录
-/
def check_cadd6af4b158_24 : Rule :=
  ⟨"本市积极", ["发展"], "绿色会展，推动实施绿色会展相关标准，倡导节能、环保、低碳办展，鼓励举办单位、场馆单位、会展服务单位和参展单位采用绿色原材料、应用低碳环保技术，推行绿色产品采购、绿色展台搭建和绿色会展服务，提升绿色办展水平"⟩
theorem rule_cadd6af4b158_24 (e : Evidence) (f : String → Fact) :
    ((review check_cadd6af4b158_24 e).1 = .recorded ↔
      check_cadd6af4b158_24.verbs ≠ [] ∧ e.scope check_cadd6af4b158_24.context = .yes ∧
      e.sameSubject check_cadd6af4b158_24.subject = .yes ∧
      ∀ v ∈ check_cadd6af4b158_24.verbs, e.measure v check_cadd6af4b158_24.subject = .yes) ∧
    review check_cadd6af4b158_24 {e with outcome := f} = ((review check_cadd6af4b158_24 e).1, f check_cadd6af4b158_24.subject) :=
  ⟨recorded_iff check_cadd6af4b158_24 e, outcome_independent check_cadd6af4b158_24 e f⟩
example : tests check_cadd6af4b158_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第九条（节选）　天开高教科创园运营企业实行市场化运营，承担天开高教科创园的开发建设、招商引资、成果转化、企业服务、运营服务等相关工作。
地方行动与政策成效分开记录
-/
def check_02801c824f6b_9 : Rule :=
  ⟨"天开高教科创园运营企业", ["实行"], "市场化运营，承担天开高教科创园的开发建设、招商引资、成果转化、企业服务、运营服务等相关工作"⟩
theorem rule_02801c824f6b_9 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_9 e).1 = .recorded ↔
      check_02801c824f6b_9.verbs ≠ [] ∧ e.scope check_02801c824f6b_9.context = .yes ∧
      e.sameSubject check_02801c824f6b_9.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_9.verbs, e.measure v check_02801c824f6b_9.subject = .yes) ∧
    review check_02801c824f6b_9 {e with outcome := f} = ((review check_02801c824f6b_9 e).1, f check_02801c824f6b_9.subject) :=
  ⟨recorded_iff check_02801c824f6b_9 e, outcome_independent check_02801c824f6b_9 e f⟩
example : tests check_02801c824f6b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第二十一条（节选）　本市深化高等学校、科研院所职务科技成果使用权、处置权、收益权改革。
地方行动与政策成效分开记录
-/
def check_02801c824f6b_21 : Rule :=
  ⟨"本市", ["深化"], "高等学校、科研院所职务科技成果使用权、处置权、收益权改革"⟩
theorem rule_02801c824f6b_21 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_21 e).1 = .recorded ↔
      check_02801c824f6b_21.verbs ≠ [] ∧ e.scope check_02801c824f6b_21.context = .yes ∧
      e.sameSubject check_02801c824f6b_21.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_21.verbs, e.measure v check_02801c824f6b_21.subject = .yes) ∧
    review check_02801c824f6b_21 {e with outcome := f} = ((review check_02801c824f6b_21 e).1, f check_02801c824f6b_21.subject) :=
  ⟨recorded_iff check_02801c824f6b_21 e, outcome_independent check_02801c824f6b_21 e f⟩
example : tests check_02801c824f6b_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三十六条（节选）　支持天开高教科创园优化产学研用结合的协同育人机制，鼓励天开高教科创园企业与高等学校、科研院所合作，联合开展懂科技、懂产业、懂资本、懂市场、懂管理的复合型科技产业组织人才培养；
地方行动与政策成效分开记录
-/
def check_02801c824f6b_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "天开高教科创园优化产学研用结合的协同育人机制，鼓励天开高教科创园企业与高等学校、科研院所合作，联合开展懂科技、懂产业、懂资本、懂市场、懂管理的复合型科技产业组织人才培养"⟩
theorem rule_02801c824f6b_36 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_36 e).1 = .recorded ↔
      check_02801c824f6b_36.verbs ≠ [] ∧ e.scope check_02801c824f6b_36.context = .yes ∧
      e.sameSubject check_02801c824f6b_36.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_36.verbs, e.measure v check_02801c824f6b_36.subject = .yes) ∧
    review check_02801c824f6b_36 {e with outcome := f} = ((review check_02801c824f6b_36 e).1, f check_02801c824f6b_36.subject) :=
  ⟨recorded_iff check_02801c824f6b_36 e, outcome_independent check_02801c824f6b_36 e f⟩
example : tests check_02801c824f6b_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四十一条（节选）　市人民政府支持天开高教科创园深度融入京津“双城记”，加强与北京各类创新主体的联动，为北京优质科技成果在津转化、科技型企业和创新服务机构来津发展提供载体支撑。
地方行动与政策成效分开记录
-/
def check_02801c824f6b_41 : Rule :=
  ⟨"市人民政府", ["支持"], "天开高教科创园深度融入京津“双城记”，加强与北京各类创新主体的联动，为北京优质科技成果在津转化、科技型企业和创新服务机构来津发展提供载体支撑"⟩
theorem rule_02801c824f6b_41 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_41 e).1 = .recorded ↔
      check_02801c824f6b_41.verbs ≠ [] ∧ e.scope check_02801c824f6b_41.context = .yes ∧
      e.sameSubject check_02801c824f6b_41.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_41.verbs, e.measure v check_02801c824f6b_41.subject = .yes) ∧
    review check_02801c824f6b_41 {e with outcome := f} = ((review check_02801c824f6b_41 e).1, f check_02801c824f6b_41.subject) :=
  ⟨recorded_iff check_02801c824f6b_41 e, outcome_independent check_02801c824f6b_41 e f⟩
example : tests check_02801c824f6b_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四十二条（节选）　鼓励国际科技组织、跨国企业研发中心，以及全球知名的高等学校、科研院所和科技服务机构在天开高教科创园落户或者设立分支机构，参与重大科技任务。
地方行动与政策成效分开记录
-/
def check_02801c824f6b_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "国际科技组织、跨国企业研发中心，以及全球知名的高等学校、科研院所和科技服务机构在天开高教科创园落户或者设立分支机构，参与重大科技任务"⟩
theorem rule_02801c824f6b_42 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_42 e).1 = .recorded ↔
      check_02801c824f6b_42.verbs ≠ [] ∧ e.scope check_02801c824f6b_42.context = .yes ∧
      e.sameSubject check_02801c824f6b_42.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_42.verbs, e.measure v check_02801c824f6b_42.subject = .yes) ∧
    review check_02801c824f6b_42 {e with outcome := f} = ((review check_02801c824f6b_42 e).1, f check_02801c824f6b_42.subject) :=
  ⟨recorded_iff check_02801c824f6b_42 e, outcome_independent check_02801c824f6b_42 e f⟩
example : tests check_02801c824f6b_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四十四条（节选）　市和有关区政务服务部门支持天开高教科创园综合服务中心建设，设立“一站式”政务服务窗口，坚持政务服务线上线下一体化融合，优化服务流程，强化智能化数字化赋能，为创新主体和服务机构提供优质便利服务。
地方行动与政策成效分开记录
-/
def check_02801c824f6b_44 : Rule :=
  ⟨"市和有关区政务服务部门", ["支持"], "天开高教科创园综合服务中心建设，设立“一站式”政务服务窗口，坚持政务服务线上线下一体化融合，优化服务流程，强化智能化数字化赋能，为创新主体和服务机构提供优质便利服务"⟩
theorem rule_02801c824f6b_44 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_44 e).1 = .recorded ↔
      check_02801c824f6b_44.verbs ≠ [] ∧ e.scope check_02801c824f6b_44.context = .yes ∧
      e.sameSubject check_02801c824f6b_44.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_44.verbs, e.measure v check_02801c824f6b_44.subject = .yes) ∧
    review check_02801c824f6b_44 {e with outcome := f} = ((review check_02801c824f6b_44 e).1, f check_02801c824f6b_44.subject) :=
  ⟨recorded_iff check_02801c824f6b_44 e, outcome_independent check_02801c824f6b_44 e f⟩
example : tests check_02801c824f6b_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第七条（节选）　本市统筹整合优势资源，推动智能制造系统协同、产业协同、区域协同，建立完善多方联动、协调发展的工作机制，加快实现智能制造领域创新突破，服务“一带一路”建设和京津冀协同发展重大国家战略。
地方行动与政策成效分开记录
-/
def check_e318fffd971c_7 : Rule :=
  ⟨"本市", ["统筹"], "整合优势资源，推动智能制造系统协同、产业协同、区域协同，建立完善多方联动、协调发展的工作机制，加快实现智能制造领域创新突破，服务“一带一路”建设和京津冀协同发展重大国家战略"⟩
theorem rule_e318fffd971c_7 (e : Evidence) (f : String → Fact) :
    ((review check_e318fffd971c_7 e).1 = .recorded ↔
      check_e318fffd971c_7.verbs ≠ [] ∧ e.scope check_e318fffd971c_7.context = .yes ∧
      e.sameSubject check_e318fffd971c_7.subject = .yes ∧
      ∀ v ∈ check_e318fffd971c_7.verbs, e.measure v check_e318fffd971c_7.subject = .yes) ∧
    review check_e318fffd971c_7 {e with outcome := f} = ((review check_e318fffd971c_7 e).1, f check_e318fffd971c_7.subject) :=
  ⟨recorded_iff check_e318fffd971c_7 e, outcome_independent check_e318fffd971c_7 e f⟩
example : tests check_e318fffd971c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第九条（节选）　本市加强智能制造供给，加快发展智能装备、软件和系统解决方案，提升智能制造供给体系适配性，引领带动产业体系优化升级。
地方行动与政策成效分开记录
-/
def check_e318fffd971c_9 : Rule :=
  ⟨"本市", ["加强"], "智能制造供给，加快发展智能装备、软件和系统解决方案，提升智能制造供给体系适配性，引领带动产业体系优化升级"⟩
theorem rule_e318fffd971c_9 (e : Evidence) (f : String → Fact) :
    ((review check_e318fffd971c_9 e).1 = .recorded ↔
      check_e318fffd971c_9.verbs ≠ [] ∧ e.scope check_e318fffd971c_9.context = .yes ∧
      e.sameSubject check_e318fffd971c_9.subject = .yes ∧
      ∀ v ∈ check_e318fffd971c_9.verbs, e.measure v check_e318fffd971c_9.subject = .yes) ∧
    review check_e318fffd971c_9 {e with outcome := f} = ((review check_e318fffd971c_9 e).1, f check_e318fffd971c_9.subject) :=
  ⟨recorded_iff check_e318fffd971c_9 e, outcome_independent check_e318fffd971c_9 e f⟩
example : tests check_e318fffd971c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第二十八条（节选）　本市鼓励举办智能制造领域展览、赛事、论坛等活动，搭建具有国际影响力的智能制造交流合作平台，支持企业、高等院校、科研机构等在智能制造基础研究、技术开发、人才培育等方面开展国内外交流与合作，增强智能制造的资源集聚和辐射能力。
地方行动与政策成效分开记录
-/
def check_e318fffd971c_28 : Rule :=
  ⟨"本市", ["鼓励"], "举办智能制造领域展览、赛事、论坛等活动，搭建具有国际影响力的智能制造交流合作平台，支持企业、高等院校、科研机构等在智能制造基础研究、技术开发、人才培育等方面开展国内外交流与合作，增强智能制造的资源集聚和辐射能力"⟩
theorem rule_e318fffd971c_28 (e : Evidence) (f : String → Fact) :
    ((review check_e318fffd971c_28 e).1 = .recorded ↔
      check_e318fffd971c_28.verbs ≠ [] ∧ e.scope check_e318fffd971c_28.context = .yes ∧
      e.sameSubject check_e318fffd971c_28.subject = .yes ∧
      ∀ v ∈ check_e318fffd971c_28.verbs, e.measure v check_e318fffd971c_28.subject = .yes) ∧
    review check_e318fffd971c_28 {e with outcome := f} = ((review check_e318fffd971c_28 e).1, f check_e318fffd971c_28.subject) :=
  ⟨recorded_iff check_e318fffd971c_28 e, outcome_independent check_e318fffd971c_28 e f⟩
example : tests check_e318fffd971c_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第九条（节选）　本市支持智能网联汽车技术创新，鼓励企业、高等学校、科研院所等各类创新主体开展智能网联汽车领域基础研究、应用研究，加强智能网联汽车核心技术攻关和关键产品研发，提升产业创新能力。
地方行动与政策成效分开记录
-/
def check_2deb94a4c7e5_9 : Rule :=
  ⟨"本市", ["支持"], "智能网联汽车技术创新，鼓励企业、高等学校、科研院所等各类创新主体开展智能网联汽车领域基础研究、应用研究，加强智能网联汽车核心技术攻关和关键产品研发，提升产业创新能力"⟩
theorem rule_2deb94a4c7e5_9 (e : Evidence) (f : String → Fact) :
    ((review check_2deb94a4c7e5_9 e).1 = .recorded ↔
      check_2deb94a4c7e5_9.verbs ≠ [] ∧ e.scope check_2deb94a4c7e5_9.context = .yes ∧
      e.sameSubject check_2deb94a4c7e5_9.subject = .yes ∧
      ∀ v ∈ check_2deb94a4c7e5_9.verbs, e.measure v check_2deb94a4c7e5_9.subject = .yes) ∧
    review check_2deb94a4c7e5_9 {e with outcome := f} = ((review check_2deb94a4c7e5_9 e).1, f check_2deb94a4c7e5_9.subject) :=
  ⟨recorded_iff check_2deb94a4c7e5_9 e, outcome_independent check_2deb94a4c7e5_9 e f⟩
example : tests check_2deb94a4c7e5_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第十六条（节选）　鼓励银行、保险机构、融资担保公司等金融机构提供符合海水淡化项目需求的金融产品和融资服务，加大对海水淡化技术研究开发、重大装备制造、核心材料生产和高新技术引进等项目提供信贷支持和融资服务力度。
地方行动与政策成效分开记录
-/
def check_7dd19bbaff8f_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "银行、保险机构、融资担保公司等金融机构提供符合海水淡化项目需求的金融产品和融资服务，加大对海水淡化技术研究开发、重大装备制造、核心材料生产和高新技术引进等项目提供信贷支持和融资服务力度"⟩
theorem rule_7dd19bbaff8f_16 (e : Evidence) (f : String → Fact) :
    ((review check_7dd19bbaff8f_16 e).1 = .recorded ↔
      check_7dd19bbaff8f_16.verbs ≠ [] ∧ e.scope check_7dd19bbaff8f_16.context = .yes ∧
      e.sameSubject check_7dd19bbaff8f_16.subject = .yes ∧
      ∀ v ∈ check_7dd19bbaff8f_16.verbs, e.measure v check_7dd19bbaff8f_16.subject = .yes) ∧
    review check_7dd19bbaff8f_16 {e with outcome := f} = ((review check_7dd19bbaff8f_16 e).1, f check_7dd19bbaff8f_16.subject) :=
  ⟨recorded_iff check_7dd19bbaff8f_16 e, outcome_independent check_7dd19bbaff8f_16 e f⟩
example : tests check_7dd19bbaff8f_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第十七条（节选）　本市统筹利用各级、各类财政专项资金及政府投资基金，引导社会资本加大投入，支持海水淡化高端装备制造建设项目，促进海水淡化产业发展。
地方行动与政策成效分开记录
-/
def check_7dd19bbaff8f_17 : Rule :=
  ⟨"本市", ["统筹"], "利用各级、各类财政专项资金及政府投资基金，引导社会资本加大投入，支持海水淡化高端装备制造建设项目，促进海水淡化产业发展"⟩
theorem rule_7dd19bbaff8f_17 (e : Evidence) (f : String → Fact) :
    ((review check_7dd19bbaff8f_17 e).1 = .recorded ↔
      check_7dd19bbaff8f_17.verbs ≠ [] ∧ e.scope check_7dd19bbaff8f_17.context = .yes ∧
      e.sameSubject check_7dd19bbaff8f_17.subject = .yes ∧
      ∀ v ∈ check_7dd19bbaff8f_17.verbs, e.measure v check_7dd19bbaff8f_17.subject = .yes) ∧
    review check_7dd19bbaff8f_17 {e with outcome := f} = ((review check_7dd19bbaff8f_17 e).1, f check_7dd19bbaff8f_17.subject) :=
  ⟨recorded_iff check_7dd19bbaff8f_17 e, outcome_independent check_7dd19bbaff8f_17 e f⟩
example : tests check_7dd19bbaff8f_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第十九条（节选）　本市加强海水淡化人才培养，鼓励高等院校建设海水淡化相关学科，支持引进海水淡化产业关键技术、装备研发制造人才，壮大海水淡化专业技术人才和高技能人才队伍。
地方行动与政策成效分开记录
-/
def check_7dd19bbaff8f_19 : Rule :=
  ⟨"本市", ["加强"], "海水淡化人才培养，鼓励高等院校建设海水淡化相关学科，支持引进海水淡化产业关键技术、装备研发制造人才，壮大海水淡化专业技术人才和高技能人才队伍"⟩
theorem rule_7dd19bbaff8f_19 (e : Evidence) (f : String → Fact) :
    ((review check_7dd19bbaff8f_19 e).1 = .recorded ↔
      check_7dd19bbaff8f_19.verbs ≠ [] ∧ e.scope check_7dd19bbaff8f_19.context = .yes ∧
      e.sameSubject check_7dd19bbaff8f_19.subject = .yes ∧
      ∀ v ∈ check_7dd19bbaff8f_19.verbs, e.measure v check_7dd19bbaff8f_19.subject = .yes) ∧
    review check_7dd19bbaff8f_19 {e with outcome := f} = ((review check_7dd19bbaff8f_19 e).1, f check_7dd19bbaff8f_19.subject) :=
  ⟨recorded_iff check_7dd19bbaff8f_19 e, outcome_independent check_7dd19bbaff8f_19 e f⟩
example : tests check_7dd19bbaff8f_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第六条（节选）　本市积极推进京津冀协同创新发展，加强与京冀科技创新资源的开放共享，共建科技成果转化平台、科技产业园区和技术交易市场联盟、产业技术创新联盟；
地方行动与政策成效分开记录
-/
def check_6fa23c517bf7_6 : Rule :=
  ⟨"本市积极", ["推进"], "京津冀协同创新发展，加强与京冀科技创新资源的开放共享，共建科技成果转化平台、科技产业园区和技术交易市场联盟、产业技术创新联盟"⟩
theorem rule_6fa23c517bf7_6 (e : Evidence) (f : String → Fact) :
    ((review check_6fa23c517bf7_6 e).1 = .recorded ↔
      check_6fa23c517bf7_6.verbs ≠ [] ∧ e.scope check_6fa23c517bf7_6.context = .yes ∧
      e.sameSubject check_6fa23c517bf7_6.subject = .yes ∧
      ∀ v ∈ check_6fa23c517bf7_6.verbs, e.measure v check_6fa23c517bf7_6.subject = .yes) ∧
    review check_6fa23c517bf7_6 {e with outcome := f} = ((review check_6fa23c517bf7_6 e).1, f check_6fa23c517bf7_6.subject) :=
  ⟨recorded_iff check_6fa23c517bf7_6 e, outcome_independent check_6fa23c517bf7_6 e f⟩
example : tests check_6fa23c517bf7_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第六条（节选）　建立养老服务联席会议制度，健全组织协调监督机制，研究解决养老服务工作中的重大问题。
地方行动与政策成效分开记录
-/
def check_c1f051990a50_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "养老服务联席会议制度，健全组织协调监督机制，研究解决养老服务工作中的重大问题"⟩
theorem rule_c1f051990a50_6 (e : Evidence) (f : String → Fact) :
    ((review check_c1f051990a50_6 e).1 = .recorded ↔
      check_c1f051990a50_6.verbs ≠ [] ∧ e.scope check_c1f051990a50_6.context = .yes ∧
      e.sameSubject check_c1f051990a50_6.subject = .yes ∧
      ∀ v ∈ check_c1f051990a50_6.verbs, e.measure v check_c1f051990a50_6.subject = .yes) ∧
    review check_c1f051990a50_6 {e with outcome := f} = ((review check_c1f051990a50_6 e).1, f check_c1f051990a50_6.subject) :=
  ⟨recorded_iff check_c1f051990a50_6 e, outcome_independent check_c1f051990a50_6 e f⟩
example : tests check_c1f051990a50_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第八条（节选）　本市设立历史风貌建筑保护专家咨询委员会（以下简称专家咨询委员会），负责历史风貌建筑保护的有关评审工作。
地方行动与政策成效分开记录
-/
def check_69180cb24895_8 : Rule :=
  ⟨"本市", ["设立"], "历史风貌建筑保护专家咨询委员会（以下简称专家咨询委员会），负责历史风貌建筑保护的有关评审工作"⟩
theorem rule_69180cb24895_8 (e : Evidence) (f : String → Fact) :
    ((review check_69180cb24895_8 e).1 = .recorded ↔
      check_69180cb24895_8.verbs ≠ [] ∧ e.scope check_69180cb24895_8.context = .yes ∧
      e.sameSubject check_69180cb24895_8.subject = .yes ∧
      ∀ v ∈ check_69180cb24895_8.verbs, e.measure v check_69180cb24895_8.subject = .yes) ∧
    review check_69180cb24895_8 {e with outcome := f} = ((review check_69180cb24895_8 e).1, f check_69180cb24895_8.subject) :=
  ⟨recorded_iff check_69180cb24895_8 e, outcome_independent check_69180cb24895_8 e f⟩
example : tests check_69180cb24895_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第十一条（节选）　本市加强城市更新的信息化、数字化、智能化建设，强化城市更新科技创新，鼓励研发新技术、新工艺、新材料，加快科技成果推广应用，拓展数字化赋能应用场景，推动智慧城市建设。
地方行动与政策成效分开记录
-/
def check_b8083ba54a43_11 : Rule :=
  ⟨"本市", ["加强"], "城市更新的信息化、数字化、智能化建设，强化城市更新科技创新，鼓励研发新技术、新工艺、新材料，加快科技成果推广应用，拓展数字化赋能应用场景，推动智慧城市建设"⟩
theorem rule_b8083ba54a43_11 (e : Evidence) (f : String → Fact) :
    ((review check_b8083ba54a43_11 e).1 = .recorded ↔
      check_b8083ba54a43_11.verbs ≠ [] ∧ e.scope check_b8083ba54a43_11.context = .yes ∧
      e.sameSubject check_b8083ba54a43_11.subject = .yes ∧
      ∀ v ∈ check_b8083ba54a43_11.verbs, e.measure v check_b8083ba54a43_11.subject = .yes) ∧
    review check_b8083ba54a43_11 {e with outcome := f} = ((review check_b8083ba54a43_11 e).1, f check_b8083ba54a43_11.subject) :=
  ⟨recorded_iff check_b8083ba54a43_11 e, outcome_independent check_b8083ba54a43_11 e f⟩
example : tests check_b8083ba54a43_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第十九条（节选）　本市强化城市设计对城市更新的引导作用，明确房屋、小区、社区、城区、城市等不同尺度的设计管理要求，融入城市更新专项规划、片区策划、项目实施方案全过程，引导城市更新项目落地实施。
地方行动与政策成效分开记录
-/
def check_b8083ba54a43_19 : Rule :=
  ⟨"本市", ["强化"], "城市设计对城市更新的引导作用，明确房屋、小区、社区、城区、城市等不同尺度的设计管理要求，融入城市更新专项规划、片区策划、项目实施方案全过程，引导城市更新项目落地实施"⟩
theorem rule_b8083ba54a43_19 (e : Evidence) (f : String → Fact) :
    ((review check_b8083ba54a43_19 e).1 = .recorded ↔
      check_b8083ba54a43_19.verbs ≠ [] ∧ e.scope check_b8083ba54a43_19.context = .yes ∧
      e.sameSubject check_b8083ba54a43_19.subject = .yes ∧
      ∀ v ∈ check_b8083ba54a43_19.verbs, e.measure v check_b8083ba54a43_19.subject = .yes) ∧
    review check_b8083ba54a43_19 {e with outcome := f} = ((review check_b8083ba54a43_19 e).1, f check_b8083ba54a43_19.subject) :=
  ⟨recorded_iff check_b8083ba54a43_19 e, outcome_independent check_b8083ba54a43_19 e f⟩
example : tests check_b8083ba54a43_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第三十八条（节选）　本市加强房屋使用全生命周期安全管理，落实房屋使用安全主体责任和监管责任，加强房屋安全日常巡查和安全体检，及时发现和处置安全隐患。
地方行动与政策成效分开记录
-/
def check_b8083ba54a43_38 : Rule :=
  ⟨"本市", ["加强"], "房屋使用全生命周期安全管理，落实房屋使用安全主体责任和监管责任，加强房屋安全日常巡查和安全体检，及时发现和处置安全隐患"⟩
theorem rule_b8083ba54a43_38 (e : Evidence) (f : String → Fact) :
    ((review check_b8083ba54a43_38 e).1 = .recorded ↔
      check_b8083ba54a43_38.verbs ≠ [] ∧ e.scope check_b8083ba54a43_38.context = .yes ∧
      e.sameSubject check_b8083ba54a43_38.subject = .yes ∧
      ∀ v ∈ check_b8083ba54a43_38.verbs, e.measure v check_b8083ba54a43_38.subject = .yes) ∧
    review check_b8083ba54a43_38 {e with outcome := f} = ((review check_b8083ba54a43_38 e).1, f check_b8083ba54a43_38.subject) :=
  ⟨recorded_iff check_b8083ba54a43_38 e, outcome_independent check_b8083ba54a43_38 e f⟩
example : tests check_b8083ba54a43_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第六条（节选）　本市建立以基本医疗保险为主体，补充医疗保险、医疗救助、商业健康保险等为补充的、多层次的医疗保障制度体系。
地方行动与政策成效分开记录
-/
def check_83ad3ddb4c04_6 : Rule :=
  ⟨"本市", ["建立"], "以基本医疗保险为主体，补充医疗保险、医疗救助、商业健康保险等为补充的、多层次的医疗保障制度体系"⟩
theorem rule_83ad3ddb4c04_6 (e : Evidence) (f : String → Fact) :
    ((review check_83ad3ddb4c04_6 e).1 = .recorded ↔
      check_83ad3ddb4c04_6.verbs ≠ [] ∧ e.scope check_83ad3ddb4c04_6.context = .yes ∧
      e.sameSubject check_83ad3ddb4c04_6.subject = .yes ∧
      ∀ v ∈ check_83ad3ddb4c04_6.verbs, e.measure v check_83ad3ddb4c04_6.subject = .yes) ∧
    review check_83ad3ddb4c04_6 {e with outcome := f} = ((review check_83ad3ddb4c04_6 e).1, f check_83ad3ddb4c04_6.subject) :=
  ⟨recorded_iff check_83ad3ddb4c04_6 e, outcome_independent check_83ad3ddb4c04_6 e f⟩
example : tests check_83ad3ddb4c04_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第三十四条（节选）　本市健全完善基本医疗保险服务医师、药师管理制度，实行名录管理。
地方行动与政策成效分开记录
-/
def check_83ad3ddb4c04_34 : Rule :=
  ⟨"本市", ["健全"], "完善基本医疗保险服务医师、药师管理制度，实行名录管理"⟩
theorem rule_83ad3ddb4c04_34 (e : Evidence) (f : String → Fact) :
    ((review check_83ad3ddb4c04_34 e).1 = .recorded ↔
      check_83ad3ddb4c04_34.verbs ≠ [] ∧ e.scope check_83ad3ddb4c04_34.context = .yes ∧
      e.sameSubject check_83ad3ddb4c04_34.subject = .yes ∧
      ∀ v ∈ check_83ad3ddb4c04_34.verbs, e.measure v check_83ad3ddb4c04_34.subject = .yes) ∧
    review check_83ad3ddb4c04_34 {e with outcome := f} = ((review check_83ad3ddb4c04_34 e).1, f check_83ad3ddb4c04_34.subject) :=
  ⟨recorded_iff check_83ad3ddb4c04_34 e, outcome_independent check_83ad3ddb4c04_34 e f⟩
example : tests check_83ad3ddb4c04_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第三十八条（节选）　市医疗保障行政部门建立健全基本医疗保险基金总额预算管理下的复合式医保支付方式，引导定点医药机构合理控制医疗费用，提高基本医疗保险基金使用效率。
地方行动与政策成效分开记录
-/
def check_83ad3ddb4c04_38 : Rule :=
  ⟨"市医疗保障行政部门", ["建立健全"], "基本医疗保险基金总额预算管理下的复合式医保支付方式，引导定点医药机构合理控制医疗费用，提高基本医疗保险基金使用效率"⟩
theorem rule_83ad3ddb4c04_38 (e : Evidence) (f : String → Fact) :
    ((review check_83ad3ddb4c04_38 e).1 = .recorded ↔
      check_83ad3ddb4c04_38.verbs ≠ [] ∧ e.scope check_83ad3ddb4c04_38.context = .yes ∧
      e.sameSubject check_83ad3ddb4c04_38.subject = .yes ∧
      ∀ v ∈ check_83ad3ddb4c04_38.verbs, e.measure v check_83ad3ddb4c04_38.subject = .yes) ∧
    review check_83ad3ddb4c04_38 {e with outcome := f} = ((review check_83ad3ddb4c04_38 e).1, f check_83ad3ddb4c04_38.subject) :=
  ⟨recorded_iff check_83ad3ddb4c04_38 e, outcome_independent check_83ad3ddb4c04_38 e f⟩
example : tests check_83ad3ddb4c04_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第四十八条（节选）　本市加强大运河文化遗产保护、传承和利用人才队伍建设，发挥高等学校、研究机构智力优势，培养高水平、专业化人才，加大紧缺人才、高端人才和行业领军人才引进力度，完善人才服务等配套措施，为大运河文化遗产保护、传承和利用提供人才支撑。
地方行动与政策成效分开记录
-/
def check_3456a7933764_48 : Rule :=
  ⟨"本市", ["加强"], "大运河文化遗产保护、传承和利用人才队伍建设，发挥高等学校、研究机构智力优势，培养高水平、专业化人才，加大紧缺人才、高端人才和行业领军人才引进力度，完善人才服务等配套措施，为大运河文化遗产保护、传承和利用提供人才支撑"⟩
theorem rule_3456a7933764_48 (e : Evidence) (f : String → Fact) :
    ((review check_3456a7933764_48 e).1 = .recorded ↔
      check_3456a7933764_48.verbs ≠ [] ∧ e.scope check_3456a7933764_48.context = .yes ∧
      e.sameSubject check_3456a7933764_48.subject = .yes ∧
      ∀ v ∈ check_3456a7933764_48.verbs, e.measure v check_3456a7933764_48.subject = .yes) ∧
    review check_3456a7933764_48 {e with outcome := f} = ((review check_3456a7933764_48 e).1, f check_3456a7933764_48.subject) :=
  ⟨recorded_iff check_3456a7933764_48 e, outcome_independent check_3456a7933764_48 e f⟩
example : tests check_3456a7933764_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第二十五条（节选）　本市建立新生儿疾病筛查制度。
地方行动与政策成效分开记录
-/
def check_2f6c88a4c174_25 : Rule :=
  ⟨"本市", ["建立"], "新生儿疾病筛查制度"⟩
theorem rule_2f6c88a4c174_25 (e : Evidence) (f : String → Fact) :
    ((review check_2f6c88a4c174_25 e).1 = .recorded ↔
      check_2f6c88a4c174_25.verbs ≠ [] ∧ e.scope check_2f6c88a4c174_25.context = .yes ∧
      e.sameSubject check_2f6c88a4c174_25.subject = .yes ∧
      ∀ v ∈ check_2f6c88a4c174_25.verbs, e.measure v check_2f6c88a4c174_25.subject = .yes) ∧
    review check_2f6c88a4c174_25 {e with outcome := f} = ((review check_2f6c88a4c174_25 e).1, f check_2f6c88a4c174_25.subject) :=
  ⟨recorded_iff check_2f6c88a4c174_25 e, outcome_independent check_2f6c88a4c174_25 e f⟩
example : tests check_2f6c88a4c174_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第二条（节选）　本市推进基层医疗卫生机构实行家庭医生签约服务。
地方行动与政策成效分开记录
-/
def check_6fb6a990c229_2 : Rule :=
  ⟨"本市", ["推进"], "基层医疗卫生机构实行家庭医生签约服务"⟩
theorem rule_6fb6a990c229_2 (e : Evidence) (f : String → Fact) :
    ((review check_6fb6a990c229_2 e).1 = .recorded ↔
      check_6fb6a990c229_2.verbs ≠ [] ∧ e.scope check_6fb6a990c229_2.context = .yes ∧
      e.sameSubject check_6fb6a990c229_2.subject = .yes ∧
      ∀ v ∈ check_6fb6a990c229_2.verbs, e.measure v check_6fb6a990c229_2.subject = .yes) ∧
    review check_6fb6a990c229_2 {e with outcome := f} = ((review check_6fb6a990c229_2 e).1, f check_6fb6a990c229_2.subject) :=
  ⟨recorded_iff check_6fb6a990c229_2 e, outcome_independent check_6fb6a990c229_2 e f⟩
example : tests check_6fb6a990c229_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六十二条（节选）　本市推进市容和环境卫生社会治理创新，坚持政府统筹协调，广泛开展社会动员，整合各类资源力量，推动全社会参与市容和环境卫生管理工作，营造共建共治共享的工作格局。
地方行动与政策成效分开记录
-/
def check_d33e5e249ba3_62 : Rule :=
  ⟨"本市", ["推进"], "市容和环境卫生社会治理创新，坚持政府统筹协调，广泛开展社会动员，整合各类资源力量，推动全社会参与市容和环境卫生管理工作，营造共建共治共享的工作格局"⟩
theorem rule_d33e5e249ba3_62 (e : Evidence) (f : String → Fact) :
    ((review check_d33e5e249ba3_62 e).1 = .recorded ↔
      check_d33e5e249ba3_62.verbs ≠ [] ∧ e.scope check_d33e5e249ba3_62.context = .yes ∧
      e.sameSubject check_d33e5e249ba3_62.subject = .yes ∧
      ∀ v ∈ check_d33e5e249ba3_62.verbs, e.measure v check_d33e5e249ba3_62.subject = .yes) ∧
    review check_d33e5e249ba3_62 {e with outcome := f} = ((review check_d33e5e249ba3_62 e).1, f check_d33e5e249ba3_62.subject) :=
  ⟨recorded_iff check_d33e5e249ba3_62 e, outcome_independent check_d33e5e249ba3_62 e f⟩
example : tests check_d33e5e249ba3_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第十一条（节选）　本市建立健全纵向横向联动、政府社会互动、群众参与齐动的平安建设工作机制，坚持系统治理、综合治理、依法治理、源头治理与专项治理相结合，深化“战区制、主官上、权下放”党建引领基层治理体制机制创新，统筹各类资源力量，营造共建共治共享的平安建设格局。
地方行动与政策成效分开记录
-/
def check_28bde0b0a6f8_11 : Rule :=
  ⟨"本市", ["建立健全"], "纵向横向联动、政府社会互动、群众参与齐动的平安建设工作机制，坚持系统治理、综合治理、依法治理、源头治理与专项治理相结合，深化“战区制、主官上、权下放”党建引领基层治理体制机制创新，统筹各类资源力量，营造共建共治共享的平安建设格局"⟩
theorem rule_28bde0b0a6f8_11 (e : Evidence) (f : String → Fact) :
    ((review check_28bde0b0a6f8_11 e).1 = .recorded ↔
      check_28bde0b0a6f8_11.verbs ≠ [] ∧ e.scope check_28bde0b0a6f8_11.context = .yes ∧
      e.sameSubject check_28bde0b0a6f8_11.subject = .yes ∧
      ∀ v ∈ check_28bde0b0a6f8_11.verbs, e.measure v check_28bde0b0a6f8_11.subject = .yes) ∧
    review check_28bde0b0a6f8_11 {e with outcome := f} = ((review check_28bde0b0a6f8_11 e).1, f check_28bde0b0a6f8_11.subject) :=
  ⟨recorded_iff check_28bde0b0a6f8_11 e, outcome_independent check_28bde0b0a6f8_11 e f⟩
example : tests check_28bde0b0a6f8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第二十六条（节选）　本市坚持以铸牢中华民族共同体意识为主线，深化民族团结进步教育，促进各民族交往交流交融，推动实现各民族共同团结奋斗、共同繁荣发展。
地方行动与政策成效分开记录
-/
def check_28bde0b0a6f8_26 : Rule :=
  ⟨"本市", ["坚持"], "以铸牢中华民族共同体意识为主线，深化民族团结进步教育，促进各民族交往交流交融，推动实现各民族共同团结奋斗、共同繁荣发展"⟩
theorem rule_28bde0b0a6f8_26 (e : Evidence) (f : String → Fact) :
    ((review check_28bde0b0a6f8_26 e).1 = .recorded ↔
      check_28bde0b0a6f8_26.verbs ≠ [] ∧ e.scope check_28bde0b0a6f8_26.context = .yes ∧
      e.sameSubject check_28bde0b0a6f8_26.subject = .yes ∧
      ∀ v ∈ check_28bde0b0a6f8_26.verbs, e.measure v check_28bde0b0a6f8_26.subject = .yes) ∧
    review check_28bde0b0a6f8_26 {e with outcome := f} = ((review check_28bde0b0a6f8_26 e).1, f check_28bde0b0a6f8_26.subject) :=
  ⟨recorded_iff check_28bde0b0a6f8_26 e, outcome_independent check_28bde0b0a6f8_26 e f⟩
example : tests check_28bde0b0a6f8_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三十一条（节选）　本市完善社会矛盾纠纷多元预防调处化解综合机制，发挥市、区、乡镇（街道）社会治安综合治理中心作用，加强矛盾纠纷源头预防，拓宽多元化解渠道，健全信访工作机制，综合发挥和解、调解、仲裁、公证、行政裁决、行政复议、诉讼等途径的作用，对各类矛盾纠纷做到早发现、早预警、早介入、早解决，促进社会矛盾纠纷及时有效预防和化解。
地方行动与政策成效分开记录
-/
def check_28bde0b0a6f8_31 : Rule :=
  ⟨"本市", ["完善"], "社会矛盾纠纷多元预防调处化解综合机制，发挥市、区、乡镇（街道）社会治安综合治理中心作用，加强矛盾纠纷源头预防，拓宽多元化解渠道，健全信访工作机制，综合发挥和解、调解、仲裁、公证、行政裁决、行政复议、诉讼等途径的作用，对各类矛盾纠纷做到早发现、早预警、早介入、早解决，促进社会矛盾纠纷及时有效预防和化解"⟩
theorem rule_28bde0b0a6f8_31 (e : Evidence) (f : String → Fact) :
    ((review check_28bde0b0a6f8_31 e).1 = .recorded ↔
      check_28bde0b0a6f8_31.verbs ≠ [] ∧ e.scope check_28bde0b0a6f8_31.context = .yes ∧
      e.sameSubject check_28bde0b0a6f8_31.subject = .yes ∧
      ∀ v ∈ check_28bde0b0a6f8_31.verbs, e.measure v check_28bde0b0a6f8_31.subject = .yes) ∧
    review check_28bde0b0a6f8_31 {e with outcome := f} = ((review check_28bde0b0a6f8_31 e).1, f check_28bde0b0a6f8_31.subject) :=
  ⟨recorded_iff check_28bde0b0a6f8_31 e, outcome_independent check_28bde0b0a6f8_31 e f⟩
example : tests check_28bde0b0a6f8_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第八条（节选）　本市加强京津冀等跨区域志愿服务的协作和权益保障，共同促进志愿服务事业发展。
地方行动与政策成效分开记录
-/
def check_b53dc4842997_8 : Rule :=
  ⟨"本市", ["加强"], "京津冀等跨区域志愿服务的协作和权益保障，共同促进志愿服务事业发展"⟩
theorem rule_b53dc4842997_8 (e : Evidence) (f : String → Fact) :
    ((review check_b53dc4842997_8 e).1 = .recorded ↔
      check_b53dc4842997_8.verbs ≠ [] ∧ e.scope check_b53dc4842997_8.context = .yes ∧
      e.sameSubject check_b53dc4842997_8.subject = .yes ∧
      ∀ v ∈ check_b53dc4842997_8.verbs, e.measure v check_b53dc4842997_8.subject = .yes) ∧
    review check_b53dc4842997_8 {e with outcome := f} = ((review check_b53dc4842997_8 e).1, f check_b53dc4842997_8.subject) :=
  ⟨recorded_iff check_b53dc4842997_8 e, outcome_independent check_b53dc4842997_8 e f⟩
example : tests check_b53dc4842997_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三条（节选）　本市坚持新发展理念，以天津港为中心推进北方国际航运枢纽建设，健全现代航运服务体系，提升口岸营商环境，全面建成智慧绿色、安全高效、繁荣创新、港城融合的国际性综合交通枢纽，推动天津北方国际航运枢纽成为京津冀协同发展的重要支撑、服务“一带一路”的重要支点、陆海深度融合的重要平台。
地方行动与政策成效分开记录
-/
def check_72f30b0c0fa3_3 : Rule :=
  ⟨"本市", ["坚持"], "新发展理念，以天津港为中心推进北方国际航运枢纽建设，健全现代航运服务体系，提升口岸营商环境，全面建成智慧绿色、安全高效、繁荣创新、港城融合的国际性综合交通枢纽，推动天津北方国际航运枢纽成为京津冀协同发展的重要支撑、服务“一带一路”的重要支点、陆海深度融合的重要平台"⟩
theorem rule_72f30b0c0fa3_3 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_3 e).1 = .recorded ↔
      check_72f30b0c0fa3_3.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_3.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_3.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_3.verbs, e.measure v check_72f30b0c0fa3_3.subject = .yes) ∧
    review check_72f30b0c0fa3_3 {e with outcome := f} = ((review check_72f30b0c0fa3_3 e).1, f check_72f30b0c0fa3_3.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_3 e, outcome_independent check_72f30b0c0fa3_3 e f⟩
example : tests check_72f30b0c0fa3_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第十条（节选）　本市统筹优化临港产业布局，推动构建现代化临港产业体系，支持临港装备制造、粮油精深加工、海洋装备等优势主导产业和新能源装备、新材料、航空航天配套设备等新兴制造产业创新发展，打造港口枢纽经济。
地方行动与政策成效分开记录
-/
def check_72f30b0c0fa3_10 : Rule :=
  ⟨"本市", ["统筹"], "优化临港产业布局，推动构建现代化临港产业体系，支持临港装备制造、粮油精深加工、海洋装备等优势主导产业和新能源装备、新材料、航空航天配套设备等新兴制造产业创新发展，打造港口枢纽经济"⟩
theorem rule_72f30b0c0fa3_10 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_10 e).1 = .recorded ↔
      check_72f30b0c0fa3_10.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_10.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_10.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_10.verbs, e.measure v check_72f30b0c0fa3_10.subject = .yes) ∧
    review check_72f30b0c0fa3_10 {e with outcome := f} = ((review check_72f30b0c0fa3_10 e).1, f check_72f30b0c0fa3_10.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_10 e, outcome_independent check_72f30b0c0fa3_10 e f⟩
example : tests check_72f30b0c0fa3_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第四十一条（节选）　本市采取措施配合国家有关部门优化船舶登记流程，简化登记手续，完善登记内容，为船舶营运、融资、保险、修造、交易等提供便捷高效的船舶登记服务。
地方行动与政策成效分开记录
-/
def check_72f30b0c0fa3_41 : Rule :=
  ⟨"本市", ["采取"], "措施配合国家有关部门优化船舶登记流程，简化登记手续，完善登记内容，为船舶营运、融资、保险、修造、交易等提供便捷高效的船舶登记服务"⟩
theorem rule_72f30b0c0fa3_41 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_41 e).1 = .recorded ↔
      check_72f30b0c0fa3_41.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_41.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_41.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_41.verbs, e.measure v check_72f30b0c0fa3_41.subject = .yes) ∧
    review check_72f30b0c0fa3_41 {e with outcome := f} = ((review check_72f30b0c0fa3_41 e).1, f check_72f30b0c0fa3_41.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_41 e, outcome_independent check_72f30b0c0fa3_41 e f⟩
example : tests check_72f30b0c0fa3_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第三十七条（节选）　本市鼓励科技馆、博物馆、天文馆等专业科普活动场所开展以生物多样性保护、防震减灾、信息技术等为主题的科普旅游。
地方行动与政策成效分开记录
-/
def check_5945dc7423fb_37 : Rule :=
  ⟨"本市", ["鼓励"], "科技馆、博物馆、天文馆等专业科普活动场所开展以生物多样性保护、防震减灾、信息技术等为主题的科普旅游"⟩
theorem rule_5945dc7423fb_37 (e : Evidence) (f : String → Fact) :
    ((review check_5945dc7423fb_37 e).1 = .recorded ↔
      check_5945dc7423fb_37.verbs ≠ [] ∧ e.scope check_5945dc7423fb_37.context = .yes ∧
      e.sameSubject check_5945dc7423fb_37.subject = .yes ∧
      ∀ v ∈ check_5945dc7423fb_37.verbs, e.measure v check_5945dc7423fb_37.subject = .yes) ∧
    review check_5945dc7423fb_37 {e with outcome := f} = ((review check_5945dc7423fb_37 e).1, f check_5945dc7423fb_37.subject) :=
  ⟨recorded_iff check_5945dc7423fb_37 e, outcome_independent check_5945dc7423fb_37 e f⟩
example : tests check_5945dc7423fb_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第三十条（节选）　本市强化对标准化发展的金融、信用等政策支持，将标准化纳入科技、产业、贸易等政策规划，加强与标准化相关要求的协同衔接。
地方行动与政策成效分开记录
-/
def check_59b6e4cc1dc8_30 : Rule :=
  ⟨"本市", ["强化"], "对标准化发展的金融、信用等政策支持，将标准化纳入科技、产业、贸易等政策规划，加强与标准化相关要求的协同衔接"⟩
theorem rule_59b6e4cc1dc8_30 (e : Evidence) (f : String → Fact) :
    ((review check_59b6e4cc1dc8_30 e).1 = .recorded ↔
      check_59b6e4cc1dc8_30.verbs ≠ [] ∧ e.scope check_59b6e4cc1dc8_30.context = .yes ∧
      e.sameSubject check_59b6e4cc1dc8_30.subject = .yes ∧
      ∀ v ∈ check_59b6e4cc1dc8_30.verbs, e.measure v check_59b6e4cc1dc8_30.subject = .yes) ∧
    review check_59b6e4cc1dc8_30 {e with outcome := f} = ((review check_59b6e4cc1dc8_30 e).1, f check_59b6e4cc1dc8_30.subject) :=
  ⟨recorded_iff check_59b6e4cc1dc8_30 e, outcome_independent check_59b6e4cc1dc8_30 e f⟩
example : tests check_59b6e4cc1dc8_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第十四条（节选）　本市加强高素质档案人才队伍建设，建立档案专家库，加强专家型和应用型人才培养。
地方行动与政策成效分开记录
-/
def check_a01d2347a516_14 : Rule :=
  ⟨"本市", ["加强"], "高素质档案人才队伍建设，建立档案专家库，加强专家型和应用型人才培养"⟩
theorem rule_a01d2347a516_14 (e : Evidence) (f : String → Fact) :
    ((review check_a01d2347a516_14 e).1 = .recorded ↔
      check_a01d2347a516_14.verbs ≠ [] ∧ e.scope check_a01d2347a516_14.context = .yes ∧
      e.sameSubject check_a01d2347a516_14.subject = .yes ∧
      ∀ v ∈ check_a01d2347a516_14.verbs, e.measure v check_a01d2347a516_14.subject = .yes) ∧
    review check_a01d2347a516_14 {e with outcome := f} = ((review check_a01d2347a516_14 e).1, f check_a01d2347a516_14.subject) :=
  ⟨recorded_iff check_a01d2347a516_14 e, outcome_independent check_a01d2347a516_14 e f⟩
example : tests check_a01d2347a516_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第三十七条（节选）　市和区人民政府及其有关部门引导民营经济组织与各类企业、高等学校、科研院所、职业学校、科研服务机构等建立创新联合体，开展关键核心技术攻关，加强技术交流和成果转移转化，推进产学研深度融合。
地方行动与政策成效分开记录
-/
def check_faf73ea8e947_37 : Rule :=
  ⟨"市和区人民政府及其有关部门", ["引导"], "民营经济组织与各类企业、高等学校、科研院所、职业学校、科研服务机构等建立创新联合体，开展关键核心技术攻关，加强技术交流和成果转移转化，推进产学研深度融合"⟩
theorem rule_faf73ea8e947_37 (e : Evidence) (f : String → Fact) :
    ((review check_faf73ea8e947_37 e).1 = .recorded ↔
      check_faf73ea8e947_37.verbs ≠ [] ∧ e.scope check_faf73ea8e947_37.context = .yes ∧
      e.sameSubject check_faf73ea8e947_37.subject = .yes ∧
      ∀ v ∈ check_faf73ea8e947_37.verbs, e.measure v check_faf73ea8e947_37.subject = .yes) ∧
    review check_faf73ea8e947_37 {e with outcome := f} = ((review check_faf73ea8e947_37 e).1, f check_faf73ea8e947_37.subject) :=
  ⟨recorded_iff check_faf73ea8e947_37 e, outcome_independent check_faf73ea8e947_37 e f⟩
example : tests check_faf73ea8e947_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第四十八条（节选）　本市发挥海港空港优势，推进铁路物流基地、港口物流枢纽、航空转运中心、快递物流园区等物流中心建设，优化铁路、公路集疏运体系，发展多式联运、网络货运、保税物流，推动航运经纪、航运金融等现代航运服务业发展，为包括民营经济组织在内的各类经济组织物流运输提供支持。
地方行动与政策成效分开记录
-/
def check_faf73ea8e947_48 : Rule :=
  ⟨"本市", ["发挥"], "海港空港优势，推进铁路物流基地、港口物流枢纽、航空转运中心、快递物流园区等物流中心建设，优化铁路、公路集疏运体系，发展多式联运、网络货运、保税物流，推动航运经纪、航运金融等现代航运服务业发展，为包括民营经济组织在内的各类经济组织物流运输提供支持"⟩
theorem rule_faf73ea8e947_48 (e : Evidence) (f : String → Fact) :
    ((review check_faf73ea8e947_48 e).1 = .recorded ↔
      check_faf73ea8e947_48.verbs ≠ [] ∧ e.scope check_faf73ea8e947_48.context = .yes ∧
      e.sameSubject check_faf73ea8e947_48.subject = .yes ∧
      ∀ v ∈ check_faf73ea8e947_48.verbs, e.measure v check_faf73ea8e947_48.subject = .yes) ∧
    review check_faf73ea8e947_48 {e with outcome := f} = ((review check_faf73ea8e947_48 e).1, f check_faf73ea8e947_48.subject) :=
  ⟨recorded_iff check_faf73ea8e947_48 e, outcome_independent check_faf73ea8e947_48 e f⟩
example : tests check_faf73ea8e947_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第九条（节选）　本市强化永定河流域保护科技创新支撑与引领，支持相关科学技术研究开发和推广应用，推进数字孪生永定河建设，运用现代信息技术提升永定河流域治理管理数字化、网络化、智能化水平。
地方行动与政策成效分开记录
-/
def check_1565e1b7abde_9 : Rule :=
  ⟨"本市", ["强化"], "永定河流域保护科技创新支撑与引领，支持相关科学技术研究开发和推广应用，推进数字孪生永定河建设，运用现代信息技术提升永定河流域治理管理数字化、网络化、智能化水平"⟩
theorem rule_1565e1b7abde_9 (e : Evidence) (f : String → Fact) :
    ((review check_1565e1b7abde_9 e).1 = .recorded ↔
      check_1565e1b7abde_9.verbs ≠ [] ∧ e.scope check_1565e1b7abde_9.context = .yes ∧
      e.sameSubject check_1565e1b7abde_9.subject = .yes ∧
      ∀ v ∈ check_1565e1b7abde_9.verbs, e.measure v check_1565e1b7abde_9.subject = .yes) ∧
    review check_1565e1b7abde_9 {e with outcome := f} = ((review check_1565e1b7abde_9 e).1, f check_1565e1b7abde_9.subject) :=
  ⟨recorded_iff check_1565e1b7abde_9 e, outcome_independent check_1565e1b7abde_9 e f⟩
example : tests check_1565e1b7abde_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第二十条（节选）　市人民政府组织有关部门加强永定新河入海河口治理，对入海河口进行清淤疏浚，维持行洪、排涝和纳潮畅通，采取有效措施防止海水入侵和倒灌，保障河口防洪安全。
地方行动与政策成效分开记录
-/
def check_1565e1b7abde_20 : Rule :=
  ⟨"市人民政府组织有关部门", ["加强"], "永定新河入海河口治理，对入海河口进行清淤疏浚，维持行洪、排涝和纳潮畅通，采取有效措施防止海水入侵和倒灌，保障河口防洪安全"⟩
theorem rule_1565e1b7abde_20 (e : Evidence) (f : String → Fact) :
    ((review check_1565e1b7abde_20 e).1 = .recorded ↔
      check_1565e1b7abde_20.verbs ≠ [] ∧ e.scope check_1565e1b7abde_20.context = .yes ∧
      e.sameSubject check_1565e1b7abde_20.subject = .yes ∧
      ∀ v ∈ check_1565e1b7abde_20.verbs, e.measure v check_1565e1b7abde_20.subject = .yes) ∧
    review check_1565e1b7abde_20 {e with outcome := f} = ((review check_1565e1b7abde_20 e).1, f check_1565e1b7abde_20.subject) :=
  ⟨recorded_iff check_1565e1b7abde_20 e, outcome_independent check_1565e1b7abde_20 e f⟩
example : tests check_1565e1b7abde_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第二十八条（节选）　本市坚持以水定城、以水定地、以水定人、以水定产，严格落实水资源刚性约束制度，加强永定河流域水资源保护和节约集约利用。
地方行动与政策成效分开记录
-/
def check_1565e1b7abde_28 : Rule :=
  ⟨"本市", ["坚持"], "以水定城、以水定地、以水定人、以水定产，严格落实水资源刚性约束制度，加强永定河流域水资源保护和节约集约利用"⟩
theorem rule_1565e1b7abde_28 (e : Evidence) (f : String → Fact) :
    ((review check_1565e1b7abde_28 e).1 = .recorded ↔
      check_1565e1b7abde_28.verbs ≠ [] ∧ e.scope check_1565e1b7abde_28.context = .yes ∧
      e.sameSubject check_1565e1b7abde_28.subject = .yes ∧
      ∀ v ∈ check_1565e1b7abde_28.verbs, e.measure v check_1565e1b7abde_28.subject = .yes) ∧
    review check_1565e1b7abde_28 {e with outcome := f} = ((review check_1565e1b7abde_28 e).1, f check_1565e1b7abde_28.subject) :=
  ⟨recorded_iff check_1565e1b7abde_28 e, outcome_independent check_1565e1b7abde_28 e f⟩
example : tests check_1565e1b7abde_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第三十五条（节选）　本市加强永定河流域生态保护与修复，坚持保护优先、自然恢复为主，强化污染防治，改善水环境质量，促进水生态健康，建设绿色生态河流廊道，提升永定河流域生态环境系统质量和稳定性。
地方行动与政策成效分开记录
-/
def check_1565e1b7abde_35 : Rule :=
  ⟨"本市", ["加强"], "永定河流域生态保护与修复，坚持保护优先、自然恢复为主，强化污染防治，改善水环境质量，促进水生态健康，建设绿色生态河流廊道，提升永定河流域生态环境系统质量和稳定性"⟩
theorem rule_1565e1b7abde_35 (e : Evidence) (f : String → Fact) :
    ((review check_1565e1b7abde_35 e).1 = .recorded ↔
      check_1565e1b7abde_35.verbs ≠ [] ∧ e.scope check_1565e1b7abde_35.context = .yes ∧
      e.sameSubject check_1565e1b7abde_35.subject = .yes ∧
      ∀ v ∈ check_1565e1b7abde_35.verbs, e.measure v check_1565e1b7abde_35.subject = .yes) ∧
    review check_1565e1b7abde_35 {e with outcome := f} = ((review check_1565e1b7abde_35 e).1, f check_1565e1b7abde_35.subject) :=
  ⟨recorded_iff check_1565e1b7abde_35 e, outcome_independent check_1565e1b7abde_35 e f⟩
example : tests check_1565e1b7abde_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第二十八条（节选）　本市推进“互联网+普法”，运用大数据、云计算、人工智能等现代科技手段，加强智慧普法建设，利用网站、新媒体平台等开展法治宣传教育。
地方行动与政策成效分开记录
-/
def check_aac27703cae1_28 : Rule :=
  ⟨"本市", ["推进"], "“互联网+普法”，运用大数据、云计算、人工智能等现代科技手段，加强智慧普法建设，利用网站、新媒体平台等开展法治宣传教育"⟩
theorem rule_aac27703cae1_28 (e : Evidence) (f : String → Fact) :
    ((review check_aac27703cae1_28 e).1 = .recorded ↔
      check_aac27703cae1_28.verbs ≠ [] ∧ e.scope check_aac27703cae1_28.context = .yes ∧
      e.sameSubject check_aac27703cae1_28.subject = .yes ∧
      ∀ v ∈ check_aac27703cae1_28.verbs, e.measure v check_aac27703cae1_28.subject = .yes) ∧
    review check_aac27703cae1_28 {e with outcome := f} = ((review check_aac27703cae1_28 e).1, f check_aac27703cae1_28.subject) :=
  ⟨recorded_iff check_aac27703cae1_28 e, outcome_independent check_aac27703cae1_28 e f⟩
example : tests check_aac27703cae1_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第三十五条（节选）　本市鼓励保险公司承保火灾保险，建立火灾风险评价机制，引导居民投保火灾保险。
地方行动与政策成效分开记录
-/
def check_cc42897975d9_35 : Rule :=
  ⟨"本市", ["鼓励"], "保险公司承保火灾保险，建立火灾风险评价机制，引导居民投保火灾保险"⟩
theorem rule_cc42897975d9_35 (e : Evidence) (f : String → Fact) :
    ((review check_cc42897975d9_35 e).1 = .recorded ↔
      check_cc42897975d9_35.verbs ≠ [] ∧ e.scope check_cc42897975d9_35.context = .yes ∧
      e.sameSubject check_cc42897975d9_35.subject = .yes ∧
      ∀ v ∈ check_cc42897975d9_35.verbs, e.measure v check_cc42897975d9_35.subject = .yes) ∧
    review check_cc42897975d9_35 {e with outcome := f} = ((review check_cc42897975d9_35 e).1, f check_cc42897975d9_35.subject) :=
  ⟨recorded_iff check_cc42897975d9_35 e, outcome_independent check_cc42897975d9_35 e f⟩
example : tests check_cc42897975d9_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第四十五条（节选）　消防救援机构依法实施火灾事故调查，调查火灾原因，统计火灾损失，依法参与火灾事故处理，并按照有关规定开展火灾事故延伸调查。
地方行动与政策成效分开记录
-/
def check_cc42897975d9_45 : Rule :=
  ⟨"消防救援机构依法", ["实施"], "火灾事故调查，调查火灾原因，统计火灾损失，依法参与火灾事故处理，并按照有关规定开展火灾事故延伸调查"⟩
theorem rule_cc42897975d9_45 (e : Evidence) (f : String → Fact) :
    ((review check_cc42897975d9_45 e).1 = .recorded ↔
      check_cc42897975d9_45.verbs ≠ [] ∧ e.scope check_cc42897975d9_45.context = .yes ∧
      e.sameSubject check_cc42897975d9_45.subject = .yes ∧
      ∀ v ∈ check_cc42897975d9_45.verbs, e.measure v check_cc42897975d9_45.subject = .yes) ∧
    review check_cc42897975d9_45 {e with outcome := f} = ((review check_cc42897975d9_45 e).1, f check_cc42897975d9_45.subject) :=
  ⟨recorded_iff check_cc42897975d9_45 e, outcome_independent check_cc42897975d9_45 e f⟩
example : tests check_cc42897975d9_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第五十条（节选）　本市建立消防监督管理协作机制。
地方行动与政策成效分开记录
-/
def check_cc42897975d9_50 : Rule :=
  ⟨"本市", ["建立"], "消防监督管理协作机制"⟩
theorem rule_cc42897975d9_50 (e : Evidence) (f : String → Fact) :
    ((review check_cc42897975d9_50 e).1 = .recorded ↔
      check_cc42897975d9_50.verbs ≠ [] ∧ e.scope check_cc42897975d9_50.context = .yes ∧
      e.sameSubject check_cc42897975d9_50.subject = .yes ∧
      ∀ v ∈ check_cc42897975d9_50.verbs, e.measure v check_cc42897975d9_50.subject = .yes) ∧
    review check_cc42897975d9_50 {e with outcome := f} = ((review check_cc42897975d9_50 e).1, f check_cc42897975d9_50.subject) :=
  ⟨recorded_iff check_cc42897975d9_50 e, outcome_independent check_cc42897975d9_50 e f⟩
example : tests check_cc42897975d9_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第二十二条（节选）　本市坚持生态优先、绿色发展，健全湿地保护政策支持和科技支撑机制，保障湿地生态功能和永续利用，实现生态效益、社会效益、经济效益相统一。
地方行动与政策成效分开记录
-/
def check_39ebd596ca3b_22 : Rule :=
  ⟨"本市", ["坚持"], "生态优先、绿色发展，健全湿地保护政策支持和科技支撑机制，保障湿地生态功能和永续利用，实现生态效益、社会效益、经济效益相统一"⟩
theorem rule_39ebd596ca3b_22 (e : Evidence) (f : String → Fact) :
    ((review check_39ebd596ca3b_22 e).1 = .recorded ↔
      check_39ebd596ca3b_22.verbs ≠ [] ∧ e.scope check_39ebd596ca3b_22.context = .yes ∧
      e.sameSubject check_39ebd596ca3b_22.subject = .yes ∧
      ∀ v ∈ check_39ebd596ca3b_22.verbs, e.measure v check_39ebd596ca3b_22.subject = .yes) ∧
    review check_39ebd596ca3b_22 {e with outcome := f} = ((review check_39ebd596ca3b_22 e).1, f check_39ebd596ca3b_22.subject) :=
  ⟨recorded_iff check_39ebd596ca3b_22 e, outcome_independent check_39ebd596ca3b_22 e f⟩
example : tests check_39ebd596ca3b_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第四十二条（节选）　本市坚持全民共治、源头防控，加强水、气、声、渣、光等环境污染要素治理，防治大气、水、土壤、海洋等污染，保障生态环境安全。
地方行动与政策成效分开记录
-/
def check_bff3b40f8659_42 : Rule :=
  ⟨"本市", ["坚持"], "全民共治、源头防控，加强水、气、声、渣、光等环境污染要素治理，防治大气、水、土壤、海洋等污染，保障生态环境安全"⟩
theorem rule_bff3b40f8659_42 (e : Evidence) (f : String → Fact) :
    ((review check_bff3b40f8659_42 e).1 = .recorded ↔
      check_bff3b40f8659_42.verbs ≠ [] ∧ e.scope check_bff3b40f8659_42.context = .yes ∧
      e.sameSubject check_bff3b40f8659_42.subject = .yes ∧
      ∀ v ∈ check_bff3b40f8659_42.verbs, e.measure v check_bff3b40f8659_42.subject = .yes) ∧
    review check_bff3b40f8659_42 {e with outcome := f} = ((review check_bff3b40f8659_42 e).1, f check_bff3b40f8659_42.subject) :=
  ⟨recorded_iff check_bff3b40f8659_42 e, outcome_independent check_bff3b40f8659_42 e f⟩
example : tests check_bff3b40f8659_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第四十三条（节选）　加强大气环境保护，以产业结构调整、能源结构调整、运输结构调整和空间布局调整为重点，深化燃煤、工业、机动车船、扬尘和建设项目污染防治，推动大气环境质量持续改善。
地方行动与政策成效分开记录
-/
def check_bff3b40f8659_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "大气环境保护，以产业结构调整、能源结构调整、运输结构调整和空间布局调整为重点，深化燃煤、工业、机动车船、扬尘和建设项目污染防治，推动大气环境质量持续改善"⟩
theorem rule_bff3b40f8659_43 (e : Evidence) (f : String → Fact) :
    ((review check_bff3b40f8659_43 e).1 = .recorded ↔
      check_bff3b40f8659_43.verbs ≠ [] ∧ e.scope check_bff3b40f8659_43.context = .yes ∧
      e.sameSubject check_bff3b40f8659_43.subject = .yes ∧
      ∀ v ∈ check_bff3b40f8659_43.verbs, e.measure v check_bff3b40f8659_43.subject = .yes) ∧
    review check_bff3b40f8659_43 {e with outcome := f} = ((review check_bff3b40f8659_43 e).1, f check_bff3b40f8659_43.subject) :=
  ⟨recorded_iff check_bff3b40f8659_43 e, outcome_independent check_bff3b40f8659_43 e f⟩
example : tests check_bff3b40f8659_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第四十四条（节选）　加强水环境保护，预防、控制和减少工业废水、城镇和农村污水、农业种植养殖对地表水体、地下水体和海域的污染，改善水环境质量。
地方行动与政策成效分开记录
-/
def check_bff3b40f8659_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "水环境保护，预防、控制和减少工业废水、城镇和农村污水、农业种植养殖对地表水体、地下水体和海域的污染，改善水环境质量"⟩
theorem rule_bff3b40f8659_44 (e : Evidence) (f : String → Fact) :
    ((review check_bff3b40f8659_44 e).1 = .recorded ↔
      check_bff3b40f8659_44.verbs ≠ [] ∧ e.scope check_bff3b40f8659_44.context = .yes ∧
      e.sameSubject check_bff3b40f8659_44.subject = .yes ∧
      ∀ v ∈ check_bff3b40f8659_44.verbs, e.measure v check_bff3b40f8659_44.subject = .yes) ∧
    review check_bff3b40f8659_44 {e with outcome := f} = ((review check_bff3b40f8659_44 e).1, f check_bff3b40f8659_44.subject) :=
  ⟨recorded_iff check_bff3b40f8659_44 e, outcome_independent check_bff3b40f8659_44 e f⟩
example : tests check_bff3b40f8659_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第四十五条（节选）　加强土壤环境保护，开展土壤污染的预防、风险管控和修复工作，重点保护未污染土壤，推动土壤资源永续利用。
地方行动与政策成效分开记录
-/
def check_bff3b40f8659_45 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "土壤环境保护，开展土壤污染的预防、风险管控和修复工作，重点保护未污染土壤，推动土壤资源永续利用"⟩
theorem rule_bff3b40f8659_45 (e : Evidence) (f : String → Fact) :
    ((review check_bff3b40f8659_45 e).1 = .recorded ↔
      check_bff3b40f8659_45.verbs ≠ [] ∧ e.scope check_bff3b40f8659_45.context = .yes ∧
      e.sameSubject check_bff3b40f8659_45.subject = .yes ∧
      ∀ v ∈ check_bff3b40f8659_45.verbs, e.measure v check_bff3b40f8659_45.subject = .yes) ∧
    review check_bff3b40f8659_45 {e with outcome := f} = ((review check_bff3b40f8659_45 e).1, f check_bff3b40f8659_45.subject) :=
  ⟨recorded_iff check_bff3b40f8659_45 e, outcome_independent check_bff3b40f8659_45 e f⟩
example : tests check_bff3b40f8659_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第十条（节选）　市和区平安建设工作组织协调部门统筹协调社会矛盾纠纷调处化解综合机制建设，组织推动社会治安综合治理中心规范运行、发挥作用。
地方行动与政策成效分开记录
-/
def check_2aa8d306f41a_10 : Rule :=
  ⟨"市和区平安建设工作组织协调部门", ["统筹"], "协调社会矛盾纠纷调处化解综合机制建设，组织推动社会治安综合治理中心规范运行、发挥作用"⟩
theorem rule_2aa8d306f41a_10 (e : Evidence) (f : String → Fact) :
    ((review check_2aa8d306f41a_10 e).1 = .recorded ↔
      check_2aa8d306f41a_10.verbs ≠ [] ∧ e.scope check_2aa8d306f41a_10.context = .yes ∧
      e.sameSubject check_2aa8d306f41a_10.subject = .yes ∧
      ∀ v ∈ check_2aa8d306f41a_10.verbs, e.measure v check_2aa8d306f41a_10.subject = .yes) ∧
    review check_2aa8d306f41a_10 {e with outcome := f} = ((review check_2aa8d306f41a_10 e).1, f check_2aa8d306f41a_10.subject) :=
  ⟨recorded_iff check_2aa8d306f41a_10 e, outcome_independent check_2aa8d306f41a_10 e f⟩
example : tests check_2aa8d306f41a_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第十八条（节选）　本市建立健全公共法律服务中心、各类调解组织与社会治安综合治理中心的对接机制，建立调解专家库，统筹组织人民调解、行政调解、行业性专业性调解、律师调解等调解力量进驻社会治安综合治理中心依法开展调解工作。
地方行动与政策成效分开记录
-/
def check_2aa8d306f41a_18 : Rule :=
  ⟨"本市", ["建立健全"], "公共法律服务中心、各类调解组织与社会治安综合治理中心的对接机制，建立调解专家库，统筹组织人民调解、行政调解、行业性专业性调解、律师调解等调解力量进驻社会治安综合治理中心依法开展调解工作"⟩
theorem rule_2aa8d306f41a_18 (e : Evidence) (f : String → Fact) :
    ((review check_2aa8d306f41a_18 e).1 = .recorded ↔
      check_2aa8d306f41a_18.verbs ≠ [] ∧ e.scope check_2aa8d306f41a_18.context = .yes ∧
      e.sameSubject check_2aa8d306f41a_18.subject = .yes ∧
      ∀ v ∈ check_2aa8d306f41a_18.verbs, e.measure v check_2aa8d306f41a_18.subject = .yes) ∧
    review check_2aa8d306f41a_18 {e with outcome := f} = ((review check_2aa8d306f41a_18 e).1, f check_2aa8d306f41a_18.subject) :=
  ⟨recorded_iff check_2aa8d306f41a_18 e, outcome_independent check_2aa8d306f41a_18 e f⟩
example : tests check_2aa8d306f41a_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二十七条（节选）　本市推进社会信用体系建设，加强诚信教育和诚信文化建设，培养公众诚信意识，营造诚信社会环境，完善守信激励和失信惩戒机制，有效预防和减少因不诚信行为引发的矛盾纠纷。
地方行动与政策成效分开记录
-/
def check_2aa8d306f41a_27 : Rule :=
  ⟨"本市", ["推进"], "社会信用体系建设，加强诚信教育和诚信文化建设，培养公众诚信意识，营造诚信社会环境，完善守信激励和失信惩戒机制，有效预防和减少因不诚信行为引发的矛盾纠纷"⟩
theorem rule_2aa8d306f41a_27 (e : Evidence) (f : String → Fact) :
    ((review check_2aa8d306f41a_27 e).1 = .recorded ↔
      check_2aa8d306f41a_27.verbs ≠ [] ∧ e.scope check_2aa8d306f41a_27.context = .yes ∧
      e.sameSubject check_2aa8d306f41a_27.subject = .yes ∧
      ∀ v ∈ check_2aa8d306f41a_27.verbs, e.measure v check_2aa8d306f41a_27.subject = .yes) ∧
    review check_2aa8d306f41a_27 {e with outcome := f} = ((review check_2aa8d306f41a_27 e).1, f check_2aa8d306f41a_27.subject) :=
  ⟨recorded_iff check_2aa8d306f41a_27 e, outcome_independent check_2aa8d306f41a_27 e f⟩
example : tests check_2aa8d306f41a_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第十七条（节选）　本市探索将碳排放评价纳入规划和建设项目环境影响评价。
地方行动与政策成效分开记录
-/
def check_c4127df071bb_17 : Rule :=
  ⟨"本市", ["探索"], "将碳排放评价纳入规划和建设项目环境影响评价"⟩
theorem rule_c4127df071bb_17 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_17 e).1 = .recorded ↔
      check_c4127df071bb_17.verbs ≠ [] ∧ e.scope check_c4127df071bb_17.context = .yes ∧
      e.sameSubject check_c4127df071bb_17.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_17.verbs, e.measure v check_c4127df071bb_17.subject = .yes) ∧
    review check_c4127df071bb_17 {e with outcome := f} = ((review check_c4127df071bb_17 e).1, f check_c4127df071bb_17.subject) :=
  ⟨recorded_iff check_c4127df071bb_17 e, outcome_independent check_c4127df071bb_17 e f⟩
example : tests check_c4127df071bb_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第二十五条（节选）　支持风能、太阳能、地热能、生物质能等非化石能源发展，逐步扩大非化石能源消费，统筹推进氢能利用，推动低碳能源替代高碳能源。
地方行动与政策成效分开记录
-/
def check_c4127df071bb_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "风能、太阳能、地热能、生物质能等非化石能源发展，逐步扩大非化石能源消费，统筹推进氢能利用，推动低碳能源替代高碳能源"⟩
theorem rule_c4127df071bb_25 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_25 e).1 = .recorded ↔
      check_c4127df071bb_25.verbs ≠ [] ∧ e.scope check_c4127df071bb_25.context = .yes ∧
      e.sameSubject check_c4127df071bb_25.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_25.verbs, e.measure v check_c4127df071bb_25.subject = .yes) ∧
    review check_c4127df071bb_25 {e with outcome := f} = ((review check_c4127df071bb_25 e).1, f check_c4127df071bb_25.subject) :=
  ⟨recorded_iff check_c4127df071bb_25 e, outcome_independent check_c4127df071bb_25 e f⟩
example : tests check_c4127df071bb_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第五十三条（节选）　本市采取措施提升生态碳汇能力，强化国土空间规划和用途管控，严守生态保护红线，加强自然保护地的生态保护和恢复，提高自然生态空间承载力，增强生态系统稳定性，有效发挥森林、湿地、海洋、土壤等的固碳作用，提升生态系统碳汇增量。
地方行动与政策成效分开记录
-/
def check_c4127df071bb_53 : Rule :=
  ⟨"本市", ["采取"], "措施提升生态碳汇能力，强化国土空间规划和用途管控，严守生态保护红线，加强自然保护地的生态保护和恢复，提高自然生态空间承载力，增强生态系统稳定性，有效发挥森林、湿地、海洋、土壤等的固碳作用，提升生态系统碳汇增量"⟩
theorem rule_c4127df071bb_53 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_53 e).1 = .recorded ↔
      check_c4127df071bb_53.verbs ≠ [] ∧ e.scope check_c4127df071bb_53.context = .yes ∧
      e.sameSubject check_c4127df071bb_53.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_53.verbs, e.measure v check_c4127df071bb_53.subject = .yes) ∧
    review check_c4127df071bb_53 {e with outcome := f} = ((review check_c4127df071bb_53 e).1, f check_c4127df071bb_53.subject) :=
  ⟨recorded_iff check_c4127df071bb_53 e, outcome_independent check_c4127df071bb_53 e f⟩
example : tests check_c4127df071bb_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第五十六条（节选）　本市加强海洋生态系统的保护，强化海洋自然保护区等区域的保护和管理，加强海洋生态环境监测、保护和生态修复，增强海洋碳汇能力。
地方行动与政策成效分开记录
-/
def check_c4127df071bb_56 : Rule :=
  ⟨"本市", ["加强"], "海洋生态系统的保护，强化海洋自然保护区等区域的保护和管理，加强海洋生态环境监测、保护和生态修复，增强海洋碳汇能力"⟩
theorem rule_c4127df071bb_56 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_56 e).1 = .recorded ↔
      check_c4127df071bb_56.verbs ≠ [] ∧ e.scope check_c4127df071bb_56.context = .yes ∧
      e.sameSubject check_c4127df071bb_56.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_56.verbs, e.measure v check_c4127df071bb_56.subject = .yes) ∧
    review check_c4127df071bb_56 {e with outcome := f} = ((review check_c4127df071bb_56 e).1, f check_c4127df071bb_56.subject) :=
  ⟨recorded_iff check_c4127df071bb_56 e, outcome_independent check_c4127df071bb_56 e f⟩
example : tests check_c4127df071bb_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第三条（节选）　本市推进政务诚信、商务诚信、社会诚信和司法公信等社会信用体系建设，倡导和褒扬诚实守信，依法惩戒失信行为。
地方行动与政策成效分开记录
-/
def check_3f085cebdfae_3 : Rule :=
  ⟨"本市", ["推进"], "政务诚信、商务诚信、社会诚信和司法公信等社会信用体系建设，倡导和褒扬诚实守信，依法惩戒失信行为"⟩
theorem rule_3f085cebdfae_3 (e : Evidence) (f : String → Fact) :
    ((review check_3f085cebdfae_3 e).1 = .recorded ↔
      check_3f085cebdfae_3.verbs ≠ [] ∧ e.scope check_3f085cebdfae_3.context = .yes ∧
      e.sameSubject check_3f085cebdfae_3.subject = .yes ∧
      ∀ v ∈ check_3f085cebdfae_3.verbs, e.measure v check_3f085cebdfae_3.subject = .yes) ∧
    review check_3f085cebdfae_3 {e with outcome := f} = ((review check_3f085cebdfae_3 e).1, f check_3f085cebdfae_3.subject) :=
  ⟨recorded_iff check_3f085cebdfae_3 e, outcome_independent check_3f085cebdfae_3 e f⟩
example : tests check_3f085cebdfae_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第五十八条（节选）　本市加强医疗卫生、社会保障、教育科研、文化体育、环境保护、基层治理等领域的社会诚信建设，促进形成崇尚诚信、践行诚信的社会风尚，营造诚信和谐的社会氛围。
地方行动与政策成效分开记录
-/
def check_3f085cebdfae_58 : Rule :=
  ⟨"本市", ["加强"], "医疗卫生、社会保障、教育科研、文化体育、环境保护、基层治理等领域的社会诚信建设，促进形成崇尚诚信、践行诚信的社会风尚，营造诚信和谐的社会氛围"⟩
theorem rule_3f085cebdfae_58 (e : Evidence) (f : String → Fact) :
    ((review check_3f085cebdfae_58 e).1 = .recorded ↔
      check_3f085cebdfae_58.verbs ≠ [] ∧ e.scope check_3f085cebdfae_58.context = .yes ∧
      e.sameSubject check_3f085cebdfae_58.subject = .yes ∧
      ∀ v ∈ check_3f085cebdfae_58.verbs, e.measure v check_3f085cebdfae_58.subject = .yes) ∧
    review check_3f085cebdfae_58 {e with outcome := f} = ((review check_3f085cebdfae_58 e).1, f check_3f085cebdfae_58.subject) :=
  ⟨recorded_iff check_3f085cebdfae_58 e, outcome_independent check_3f085cebdfae_58 e f⟩
example : tests check_3f085cebdfae_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第十条（节选）　本市坚持人才引领发展的战略地位，深化人才发展体制机制改革，全方位培养、引进、用好人才，营造符合科技创新规律和人才成长规律的环境，充分发挥人才第一资源作用。
地方行动与政策成效分开记录
-/
def check_31d3ab42cd18_10 : Rule :=
  ⟨"本市", ["坚持"], "人才引领发展的战略地位，深化人才发展体制机制改革，全方位培养、引进、用好人才，营造符合科技创新规律和人才成长规律的环境，充分发挥人才第一资源作用"⟩
theorem rule_31d3ab42cd18_10 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_10 e).1 = .recorded ↔
      check_31d3ab42cd18_10.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_10.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_10.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_10.verbs, e.measure v check_31d3ab42cd18_10.subject = .yes) ∧
    review check_31d3ab42cd18_10 {e with outcome := f} = ((review check_31d3ab42cd18_10 e).1, f check_31d3ab42cd18_10.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_10 e, outcome_independent check_31d3ab42cd18_10 e f⟩
example : tests check_31d3ab42cd18_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第十六条（节选）　本市完善关键核心技术攻关机制，主动服务国家重大战略需求，积极争取国家科技重大专项、国家重点研发计划等重大任务。
地方行动与政策成效分开记录
-/
def check_31d3ab42cd18_16 : Rule :=
  ⟨"本市", ["完善"], "关键核心技术攻关机制，主动服务国家重大战略需求，积极争取国家科技重大专项、国家重点研发计划等重大任务"⟩
theorem rule_31d3ab42cd18_16 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_16 e).1 = .recorded ↔
      check_31d3ab42cd18_16.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_16.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_16.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_16.verbs, e.measure v check_31d3ab42cd18_16.subject = .yes) ∧
    review check_31d3ab42cd18_16 {e with outcome := f} = ((review check_31d3ab42cd18_16 e).1, f check_31d3ab42cd18_16.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_16 e, outcome_independent check_31d3ab42cd18_16 e f⟩
example : tests check_31d3ab42cd18_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第十九条（节选）　本市支持高等学校建设世界一流大学和一流学科，加强基础学科建设和基础研究人才培养，增强基础研究自主布局能力，推动多学科交叉融合。
地方行动与政策成效分开记录
-/
def check_31d3ab42cd18_19 : Rule :=
  ⟨"本市", ["支持"], "高等学校建设世界一流大学和一流学科，加强基础学科建设和基础研究人才培养，增强基础研究自主布局能力，推动多学科交叉融合"⟩
theorem rule_31d3ab42cd18_19 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_19 e).1 = .recorded ↔
      check_31d3ab42cd18_19.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_19.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_19.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_19.verbs, e.measure v check_31d3ab42cd18_19.subject = .yes) ∧
    review check_31d3ab42cd18_19 {e with outcome := f} = ((review check_31d3ab42cd18_19 e).1, f check_31d3ab42cd18_19.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_19 e, outcome_independent check_31d3ab42cd18_19 e f⟩
example : tests check_31d3ab42cd18_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二十五条（节选）　市和区人民政府引导各类金融机构对符合条件的高新技术项目等给予信贷支持；
地方行动与政策成效分开记录
-/
def check_31d3ab42cd18_25 : Rule :=
  ⟨"市和区人民政府", ["引导"], "各类金融机构对符合条件的高新技术项目等给予信贷支持"⟩
theorem rule_31d3ab42cd18_25 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_25 e).1 = .recorded ↔
      check_31d3ab42cd18_25.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_25.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_25.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_25.verbs, e.measure v check_31d3ab42cd18_25.subject = .yes) ∧
    review check_31d3ab42cd18_25 {e with outcome := f} = ((review check_31d3ab42cd18_25 e).1, f check_31d3ab42cd18_25.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_25 e, outcome_independent check_31d3ab42cd18_25 e f⟩
example : tests check_31d3ab42cd18_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第四十条（节选）　本市设立促进杰出青年科技人才成长的杰出青年科学基金项目，加快培养和造就进入科技前沿的优秀青年科学家。
地方行动与政策成效分开记录
-/
def check_31d3ab42cd18_40 : Rule :=
  ⟨"本市", ["设立"], "促进杰出青年科技人才成长的杰出青年科学基金项目，加快培养和造就进入科技前沿的优秀青年科学家"⟩
theorem rule_31d3ab42cd18_40 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_40 e).1 = .recorded ↔
      check_31d3ab42cd18_40.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_40.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_40.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_40.verbs, e.measure v check_31d3ab42cd18_40.subject = .yes) ∧
    review check_31d3ab42cd18_40 {e with outcome := f} = ((review check_31d3ab42cd18_40 e).1, f check_31d3ab42cd18_40.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_40 e, outcome_independent check_31d3ab42cd18_40 e f⟩
example : tests check_31d3ab42cd18_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第九条（节选）　本市建立统一指挥、专常兼备、反应灵敏、上下联动的应急管理体制和综合协调、分类管理、分级负责、属地管理为主的工作体系。
地方行动与政策成效分开记录
-/
def check_17aebc376d83_9 : Rule :=
  ⟨"本市", ["建立"], "统一指挥、专常兼备、反应灵敏、上下联动的应急管理体制和综合协调、分类管理、分级负责、属地管理为主的工作体系"⟩
theorem rule_17aebc376d83_9 (e : Evidence) (f : String → Fact) :
    ((review check_17aebc376d83_9 e).1 = .recorded ↔
      check_17aebc376d83_9.verbs ≠ [] ∧ e.scope check_17aebc376d83_9.context = .yes ∧
      e.sameSubject check_17aebc376d83_9.subject = .yes ∧
      ∀ v ∈ check_17aebc376d83_9.verbs, e.measure v check_17aebc376d83_9.subject = .yes) ∧
    review check_17aebc376d83_9 {e with outcome := f} = ((review check_17aebc376d83_9 e).1, f check_17aebc376d83_9.subject) :=
  ⟨recorded_iff check_17aebc376d83_9 e, outcome_independent check_17aebc376d83_9 e f⟩
example : tests check_17aebc376d83_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第十九条（节选）　本市建立健全突发事件风险评估体系，对可能发生的突发事件进行综合性评估，有针对性地采取有效防范措施，减少突发事件的发生，最大限度减轻突发事件的影响。
地方行动与政策成效分开记录
-/
def check_17aebc376d83_19 : Rule :=
  ⟨"本市", ["建立健全"], "突发事件风险评估体系，对可能发生的突发事件进行综合性评估，有针对性地采取有效防范措施，减少突发事件的发生，最大限度减轻突发事件的影响"⟩
theorem rule_17aebc376d83_19 (e : Evidence) (f : String → Fact) :
    ((review check_17aebc376d83_19 e).1 = .recorded ↔
      check_17aebc376d83_19.verbs ≠ [] ∧ e.scope check_17aebc376d83_19.context = .yes ∧
      e.sameSubject check_17aebc376d83_19.subject = .yes ∧
      ∀ v ∈ check_17aebc376d83_19.verbs, e.measure v check_17aebc376d83_19.subject = .yes) ∧
    review check_17aebc376d83_19 {e with outcome := f} = ((review check_17aebc376d83_19 e).1, f check_17aebc376d83_19.subject) :=
  ⟨recorded_iff check_17aebc376d83_19 e, outcome_independent check_17aebc376d83_19 e f⟩
example : tests check_17aebc376d83_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第二十条（节选）　鼓励支持企业开展突发公共卫生事件相关产品和技术研发，承接转化国内外科技成果。
地方行动与政策成效分开记录
-/
def check_65f63c8970f6_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "支持企业开展突发公共卫生事件相关产品和技术研发，承接转化国内外科技成果"⟩
theorem rule_65f63c8970f6_20 (e : Evidence) (f : String → Fact) :
    ((review check_65f63c8970f6_20 e).1 = .recorded ↔
      check_65f63c8970f6_20.verbs ≠ [] ∧ e.scope check_65f63c8970f6_20.context = .yes ∧
      e.sameSubject check_65f63c8970f6_20.subject = .yes ∧
      ∀ v ∈ check_65f63c8970f6_20.verbs, e.measure v check_65f63c8970f6_20.subject = .yes) ∧
    review check_65f63c8970f6_20 {e with outcome := f} = ((review check_65f63c8970f6_20 e).1, f check_65f63c8970f6_20.subject) :=
  ⟨recorded_iff check_65f63c8970f6_20 e, outcome_independent check_65f63c8970f6_20 e f⟩
example : tests check_65f63c8970f6_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第十一条（节选）　推动京津冀区域加强红色资源保护与传承工作交流，健全红色旅游开发、红色资源理论研究、红色题材作品创作等方面的合作机制，推动区域红色资源的协同保护与发展。
地方行动与政策成效分开记录
-/
def check_73ae437a02ae_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "京津冀区域加强红色资源保护与传承工作交流，健全红色旅游开发、红色资源理论研究、红色题材作品创作等方面的合作机制，推动区域红色资源的协同保护与发展"⟩
theorem rule_73ae437a02ae_11 (e : Evidence) (f : String → Fact) :
    ((review check_73ae437a02ae_11 e).1 = .recorded ↔
      check_73ae437a02ae_11.verbs ≠ [] ∧ e.scope check_73ae437a02ae_11.context = .yes ∧
      e.sameSubject check_73ae437a02ae_11.subject = .yes ∧
      ∀ v ∈ check_73ae437a02ae_11.verbs, e.measure v check_73ae437a02ae_11.subject = .yes) ∧
    review check_73ae437a02ae_11 {e with outcome := f} = ((review check_73ae437a02ae_11 e).1, f check_73ae437a02ae_11.subject) :=
  ⟨recorded_iff check_73ae437a02ae_11 e, outcome_independent check_73ae437a02ae_11 e f⟩
example : tests check_73ae437a02ae_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第六条（节选）　本市鼓励和支持绿化科学技术研究，推广应用绿化先进技术，保护生物多样性，发展特色乡土植物。
同一事项的两项地方行动记录
-/
def check_99faa2112e8c_6 : Rule :=
  ⟨"本市", ["鼓励", "支持"], "绿化科学技术研究，推广应用绿化先进技术，保护生物多样性，发展特色乡土植物"⟩
theorem rule_99faa2112e8c_6 (e : Evidence) (f : String → Fact) :
    ((review check_99faa2112e8c_6 e).1 = .recorded ↔
      check_99faa2112e8c_6.verbs ≠ [] ∧ e.scope check_99faa2112e8c_6.context = .yes ∧
      e.sameSubject check_99faa2112e8c_6.subject = .yes ∧
      ∀ v ∈ check_99faa2112e8c_6.verbs, e.measure v check_99faa2112e8c_6.subject = .yes) ∧
    review check_99faa2112e8c_6 {e with outcome := f} = ((review check_99faa2112e8c_6 e).1, f check_99faa2112e8c_6.subject) :=
  ⟨recorded_iff check_99faa2112e8c_6 e, outcome_independent check_99faa2112e8c_6 e f⟩
example : tests check_99faa2112e8c_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第十六条（节选）　加强城市公园、森林公园、郊野公园、乡村公园、绿道网络建设，构筑生态修复和保护系统，为公众提供更多绿色空间。
地方行动与政策成效分开记录
-/
def check_99faa2112e8c_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "城市公园、森林公园、郊野公园、乡村公园、绿道网络建设，构筑生态修复和保护系统，为公众提供更多绿色空间"⟩
theorem rule_99faa2112e8c_16 (e : Evidence) (f : String → Fact) :
    ((review check_99faa2112e8c_16 e).1 = .recorded ↔
      check_99faa2112e8c_16.verbs ≠ [] ∧ e.scope check_99faa2112e8c_16.context = .yes ∧
      e.sameSubject check_99faa2112e8c_16.subject = .yes ∧
      ∀ v ∈ check_99faa2112e8c_16.verbs, e.measure v check_99faa2112e8c_16.subject = .yes) ∧
    review check_99faa2112e8c_16 {e with outcome := f} = ((review check_99faa2112e8c_16 e).1, f check_99faa2112e8c_16.subject) :=
  ⟨recorded_iff check_99faa2112e8c_16 e, outcome_independent check_99faa2112e8c_16 e f⟩
example : tests check_99faa2112e8c_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第六条（节选）　本市加强对职业教育产教融合的宣传，宣传和展示职业教育产教融合成果和技术技能人才成长成才的典型事迹；
地方行动与政策成效分开记录
-/
def check_d81165adba48_6 : Rule :=
  ⟨"本市", ["加强"], "对职业教育产教融合的宣传，宣传和展示职业教育产教融合成果和技术技能人才成长成才的典型事迹"⟩
theorem rule_d81165adba48_6 (e : Evidence) (f : String → Fact) :
    ((review check_d81165adba48_6 e).1 = .recorded ↔
      check_d81165adba48_6.verbs ≠ [] ∧ e.scope check_d81165adba48_6.context = .yes ∧
      e.sameSubject check_d81165adba48_6.subject = .yes ∧
      ∀ v ∈ check_d81165adba48_6.verbs, e.measure v check_d81165adba48_6.subject = .yes) ∧
    review check_d81165adba48_6 {e with outcome := f} = ((review check_d81165adba48_6 e).1, f check_d81165adba48_6.subject) :=
  ⟨recorded_iff check_d81165adba48_6 e, outcome_independent check_d81165adba48_6 e f⟩
example : tests check_d81165adba48_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第二十五条（节选）　市国有资产监督管理机构和发展改革、教育等部门支持国有企业、产教融合型企业等建立完善职业教育兼职教师资源库，选派人员到职业学校兼职任教；
地方行动与政策成效分开记录
-/
def check_d81165adba48_25 : Rule :=
  ⟨"市国有资产监督管理机构和发展改革、教育等部门", ["支持"], "国有企业、产教融合型企业等建立完善职业教育兼职教师资源库，选派人员到职业学校兼职任教"⟩
theorem rule_d81165adba48_25 (e : Evidence) (f : String → Fact) :
    ((review check_d81165adba48_25 e).1 = .recorded ↔
      check_d81165adba48_25.verbs ≠ [] ∧ e.scope check_d81165adba48_25.context = .yes ∧
      e.sameSubject check_d81165adba48_25.subject = .yes ∧
      ∀ v ∈ check_d81165adba48_25.verbs, e.measure v check_d81165adba48_25.subject = .yes) ∧
    review check_d81165adba48_25 {e with outcome := f} = ((review check_d81165adba48_25 e).1, f check_d81165adba48_25.subject) :=
  ⟨recorded_iff check_d81165adba48_25 e, outcome_independent check_d81165adba48_25 e f⟩
example : tests check_d81165adba48_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第十一条（节选）　本市建立并完善适应经济社会发展需要，中职、高职专科、职教本科、专业硕士层次职业教育有效贯通，职业教育与普通教育相互融通，职业学校教育与职业培训并重，产教深度融合、对外深入合作，服务全民终身学习的现代职业教育体系。
地方行动与政策成效分开记录
-/
def check_8b2b9d4ca953_11 : Rule :=
  ⟨"本市", ["建立"], "并完善适应经济社会发展需要，中职、高职专科、职教本科、专业硕士层次职业教育有效贯通，职业教育与普通教育相互融通，职业学校教育与职业培训并重，产教深度融合、对外深入合作，服务全民终身学习的现代职业教育体系"⟩
theorem rule_8b2b9d4ca953_11 (e : Evidence) (f : String → Fact) :
    ((review check_8b2b9d4ca953_11 e).1 = .recorded ↔
      check_8b2b9d4ca953_11.verbs ≠ [] ∧ e.scope check_8b2b9d4ca953_11.context = .yes ∧
      e.sameSubject check_8b2b9d4ca953_11.subject = .yes ∧
      ∀ v ∈ check_8b2b9d4ca953_11.verbs, e.measure v check_8b2b9d4ca953_11.subject = .yes) ∧
    review check_8b2b9d4ca953_11 {e with outcome := f} = ((review check_8b2b9d4ca953_11 e).1, f check_8b2b9d4ca953_11.subject) :=
  ⟨recorded_iff check_8b2b9d4ca953_11 e, outcome_independent check_8b2b9d4ca953_11 e f⟩
example : tests check_8b2b9d4ca953_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第四十七条（节选）　市和区人民政府鼓励职业教育领域的对外交流与合作，支持有条件的学校以“鲁班工坊”模式赴境外办学，共同建设国际化专业、开展师资培训、开发教学资源，推进优质职业教育资源和优质产品技术共享，服务“一带一路”建设。
地方行动与政策成效分开记录
-/
def check_8b2b9d4ca953_47 : Rule :=
  ⟨"市和区人民政府", ["鼓励"], "职业教育领域的对外交流与合作，支持有条件的学校以“鲁班工坊”模式赴境外办学，共同建设国际化专业、开展师资培训、开发教学资源，推进优质职业教育资源和优质产品技术共享，服务“一带一路”建设"⟩
theorem rule_8b2b9d4ca953_47 (e : Evidence) (f : String → Fact) :
    ((review check_8b2b9d4ca953_47 e).1 = .recorded ↔
      check_8b2b9d4ca953_47.verbs ≠ [] ∧ e.scope check_8b2b9d4ca953_47.context = .yes ∧
      e.sameSubject check_8b2b9d4ca953_47.subject = .yes ∧
      ∀ v ∈ check_8b2b9d4ca953_47.verbs, e.measure v check_8b2b9d4ca953_47.subject = .yes) ∧
    review check_8b2b9d4ca953_47 {e with outcome := f} = ((review check_8b2b9d4ca953_47 e).1, f check_8b2b9d4ca953_47.subject) :=
  ⟨recorded_iff check_8b2b9d4ca953_47 e, outcome_independent check_8b2b9d4ca953_47 e f⟩
example : tests check_8b2b9d4ca953_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第四十七条（节选）　本市鼓励开展节水技术和产品研发，重点支持用水精准计量、水资源高效循环利用、精准节水灌溉控制、管网漏损监测智能化、非常规水利用等先进技术及适用设备研发，促进节水科技成果转化。
地方行动与政策成效分开记录
-/
def check_4d01c3ceb63c_47 : Rule :=
  ⟨"本市", ["鼓励"], "开展节水技术和产品研发，重点支持用水精准计量、水资源高效循环利用、精准节水灌溉控制、管网漏损监测智能化、非常规水利用等先进技术及适用设备研发，促进节水科技成果转化"⟩
theorem rule_4d01c3ceb63c_47 (e : Evidence) (f : String → Fact) :
    ((review check_4d01c3ceb63c_47 e).1 = .recorded ↔
      check_4d01c3ceb63c_47.verbs ≠ [] ∧ e.scope check_4d01c3ceb63c_47.context = .yes ∧
      e.sameSubject check_4d01c3ceb63c_47.subject = .yes ∧
      ∀ v ∈ check_4d01c3ceb63c_47.verbs, e.measure v check_4d01c3ceb63c_47.subject = .yes) ∧
    review check_4d01c3ceb63c_47 {e with outcome := f} = ((review check_4d01c3ceb63c_47 e).1, f check_4d01c3ceb63c_47.subject) :=
  ⟨recorded_iff check_4d01c3ceb63c_47 e, outcome_independent check_4d01c3ceb63c_47 e f⟩
example : tests check_4d01c3ceb63c_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第三十七条（节选）　本市采取资金补助等方式，鼓励和支持在农村开发利用沼气、太阳能等可再生能源和新能源。
地方行动与政策成效分开记录
-/
def check_bd5974a5473a_37 : Rule :=
  ⟨"本市", ["采取"], "资金补助等方式，鼓励和支持在农村开发利用沼气、太阳能等可再生能源和新能源"⟩
theorem rule_bd5974a5473a_37 (e : Evidence) (f : String → Fact) :
    ((review check_bd5974a5473a_37 e).1 = .recorded ↔
      check_bd5974a5473a_37.verbs ≠ [] ∧ e.scope check_bd5974a5473a_37.context = .yes ∧
      e.sameSubject check_bd5974a5473a_37.subject = .yes ∧
      ∀ v ∈ check_bd5974a5473a_37.verbs, e.measure v check_bd5974a5473a_37.subject = .yes) ∧
    review check_bd5974a5473a_37 {e with outcome := f} = ((review check_bd5974a5473a_37 e).1, f check_bd5974a5473a_37.subject) :=
  ⟨recorded_iff check_bd5974a5473a_37 e, outcome_independent check_bd5974a5473a_37 e f⟩
example : tests check_bd5974a5473a_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第四十条（节选）　本市促进各种交通运输方式协调发展和有效衔接，优化交通运输结构，建设节能型综合交通运输体系；
地方行动与政策成效分开记录
-/
def check_bd5974a5473a_40 : Rule :=
  ⟨"本市", ["促进"], "各种交通运输方式协调发展和有效衔接，优化交通运输结构，建设节能型综合交通运输体系"⟩
theorem rule_bd5974a5473a_40 (e : Evidence) (f : String → Fact) :
    ((review check_bd5974a5473a_40 e).1 = .recorded ↔
      check_bd5974a5473a_40.verbs ≠ [] ∧ e.scope check_bd5974a5473a_40.context = .yes ∧
      e.sameSubject check_bd5974a5473a_40.subject = .yes ∧
      ∀ v ∈ check_bd5974a5473a_40.verbs, e.measure v check_bd5974a5473a_40.subject = .yes) ∧
    review check_bd5974a5473a_40 {e with outcome := f} = ((review check_bd5974a5473a_40 e).1, f check_bd5974a5473a_40.subject) :=
  ⟨recorded_iff check_bd5974a5473a_40 e, outcome_independent check_bd5974a5473a_40 e f⟩
example : tests check_bd5974a5473a_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第三十四条（节选）　市和区人民政府建立由野生动物保护主管部门和市场监管、公安、交通运输、城市管理、水务、卫生健康、邮政等部门组成的野生动物保护联合执法工作协调机制，定期沟通、研究野生动物保护重大事项，加强线索移交、勘验鉴定、督查督办等方面协同合作，加大对违法猎捕、交易、利用、运输、携带、寄递野生动物及其制品，以及破坏野生动物栖息地等行为的查处力度。
地方行动与政策成效分开记录
-/
def check_898ca07b41fa_34 : Rule :=
  ⟨"市和区人民政府", ["建立"], "由野生动物保护主管部门和市场监管、公安、交通运输、城市管理、水务、卫生健康、邮政等部门组成的野生动物保护联合执法工作协调机制，定期沟通、研究野生动物保护重大事项，加强线索移交、勘验鉴定、督查督办等方面协同合作，加大对违法猎捕、交易、利用、运输、携带、寄递野生动物及其制品，以及破坏野生动物栖息地等行为的查处力度"⟩
theorem rule_898ca07b41fa_34 (e : Evidence) (f : String → Fact) :
    ((review check_898ca07b41fa_34 e).1 = .recorded ↔
      check_898ca07b41fa_34.verbs ≠ [] ∧ e.scope check_898ca07b41fa_34.context = .yes ∧
      e.sameSubject check_898ca07b41fa_34.subject = .yes ∧
      ∀ v ∈ check_898ca07b41fa_34.verbs, e.measure v check_898ca07b41fa_34.subject = .yes) ∧
    review check_898ca07b41fa_34 {e with outcome := f} = ((review check_898ca07b41fa_34 e).1, f check_898ca07b41fa_34.subject) :=
  ⟨recorded_iff check_898ca07b41fa_34 e, outcome_independent check_898ca07b41fa_34 e f⟩
example : tests check_898ca07b41fa_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
