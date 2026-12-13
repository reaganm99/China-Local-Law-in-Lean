import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第四十六条（节选）　自贸试验区应当发挥区位优势和产业特色，完善合作方式，推动与其他园区互动协调发展，打造区域贸易和投资合作先行区，推动产业园区高标准建设。
工作措施与目标分列核对
-/
def check_4568229a5cfb_46 : Rule :=
  ⟨"自贸试验区应当", ["发挥"], "区位优势和产业特色，完善合作方式，推动与其他园区互动协调发展，打造区域贸易和投资合作先行区，推动产业园区高标准建设"⟩
theorem rule_4568229a5cfb_46 (e : Evidence) (f : String → Fact) :
    ((review check_4568229a5cfb_46 e).1 = .recorded ↔
      check_4568229a5cfb_46.verbs ≠ [] ∧ e.scope check_4568229a5cfb_46.context = .yes ∧
      e.sameSubject check_4568229a5cfb_46.subject = .yes ∧
      ∀ v ∈ check_4568229a5cfb_46.verbs, e.measure v check_4568229a5cfb_46.subject = .yes) ∧
    review check_4568229a5cfb_46 {e with outcome := f} = ((review check_4568229a5cfb_46 e).1, f check_4568229a5cfb_46.subject) :=
  ⟨recorded_iff check_4568229a5cfb_46 e, outcome_independent check_4568229a5cfb_46 e f⟩
example : tests check_4568229a5cfb_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第五十六条（节选）　支持自贸试验区发展专业化、国际化的律师、仲裁、调解、鉴定等法律服务机构，支持境内外高端法律服务人才在自贸试验区依法开展专业法律服务。
工作措施与目标分列核对
-/
def check_4568229a5cfb_56 : Rule :=
  ⟨"", ["支持"], "自贸试验区发展专业化、国际化的律师、仲裁、调解、鉴定等法律服务机构，支持境内外高端法律服务人才在自贸试验区依法开展专业法律服务"⟩
theorem rule_4568229a5cfb_56 (e : Evidence) (f : String → Fact) :
    ((review check_4568229a5cfb_56 e).1 = .recorded ↔
      check_4568229a5cfb_56.verbs ≠ [] ∧ e.scope check_4568229a5cfb_56.context = .yes ∧
      e.sameSubject check_4568229a5cfb_56.subject = .yes ∧
      ∀ v ∈ check_4568229a5cfb_56.verbs, e.measure v check_4568229a5cfb_56.subject = .yes) ∧
    review check_4568229a5cfb_56 {e with outcome := f} = ((review check_4568229a5cfb_56 e).1, f check_4568229a5cfb_56.subject) :=
  ⟨recorded_iff check_4568229a5cfb_56 e, outcome_independent check_4568229a5cfb_56 e f⟩
example : tests check_4568229a5cfb_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第三十七条（节选）　支持保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品，发挥保险增加信用、分散风险作用，支持中小企业融资。
工作措施与目标分列核对
-/
def check_6e5a65df1ffb_37 : Rule :=
  ⟨"", ["支持"], "保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品，发挥保险增加信用、分散风险作用，支持中小企业融资"⟩
theorem rule_6e5a65df1ffb_37 (e : Evidence) (f : String → Fact) :
    ((review check_6e5a65df1ffb_37 e).1 = .recorded ↔
      check_6e5a65df1ffb_37.verbs ≠ [] ∧ e.scope check_6e5a65df1ffb_37.context = .yes ∧
      e.sameSubject check_6e5a65df1ffb_37.subject = .yes ∧
      ∀ v ∈ check_6e5a65df1ffb_37.verbs, e.measure v check_6e5a65df1ffb_37.subject = .yes) ∧
    review check_6e5a65df1ffb_37 {e with outcome := f} = ((review check_6e5a65df1ffb_37 e).1, f check_6e5a65df1ffb_37.subject) :=
  ⟨recorded_iff check_6e5a65df1ffb_37 e, outcome_independent check_6e5a65df1ffb_37 e f⟩
example : tests check_6e5a65df1ffb_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第六条（节选）　义务教育实行省人民政府统筹规划实施、设区的市人民政府组织实施、县（市、区）人民政府为主管理的体制。
工作措施与目标分列核对
-/
def check_98ff8c4e68c3_6 : Rule :=
  ⟨"义务教育实行省人民政府统筹规划实施、设区的市人民政府", ["组织"], "实施、县（市、区）人民政府为主管理的体制"⟩
theorem rule_98ff8c4e68c3_6 (e : Evidence) (f : String → Fact) :
    ((review check_98ff8c4e68c3_6 e).1 = .recorded ↔
      check_98ff8c4e68c3_6.verbs ≠ [] ∧ e.scope check_98ff8c4e68c3_6.context = .yes ∧
      e.sameSubject check_98ff8c4e68c3_6.subject = .yes ∧
      ∀ v ∈ check_98ff8c4e68c3_6.verbs, e.measure v check_98ff8c4e68c3_6.subject = .yes) ∧
    review check_98ff8c4e68c3_6 {e with outcome := f} = ((review check_98ff8c4e68c3_6 e).1, f check_98ff8c4e68c3_6.subject) :=
  ⟨recorded_iff check_98ff8c4e68c3_6 e, outcome_independent check_98ff8c4e68c3_6 e f⟩
example : tests check_98ff8c4e68c3_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第十四条（节选）　县（市、区）人民政府工作部门应当支持乡镇人民政府依托统一的政府公共服务平台，为辖区群众提供优质便捷的在线公共服务，并提供经费和技术支持。
工作措施与目标分列核对
-/
def check_4b1bbe0b176b_14 : Rule :=
  ⟨"县（市、区）人民政府工作部门应当", ["支持"], "乡镇人民政府依托统一的政府公共服务平台，为辖区群众提供优质便捷的在线公共服务，并提供经费和技术支持"⟩
theorem rule_4b1bbe0b176b_14 (e : Evidence) (f : String → Fact) :
    ((review check_4b1bbe0b176b_14 e).1 = .recorded ↔
      check_4b1bbe0b176b_14.verbs ≠ [] ∧ e.scope check_4b1bbe0b176b_14.context = .yes ∧
      e.sameSubject check_4b1bbe0b176b_14.subject = .yes ∧
      ∀ v ∈ check_4b1bbe0b176b_14.verbs, e.measure v check_4b1bbe0b176b_14.subject = .yes) ∧
    review check_4b1bbe0b176b_14 {e with outcome := f} = ((review check_4b1bbe0b176b_14 e).1, f check_4b1bbe0b176b_14.subject) :=
  ⟨recorded_iff check_4b1bbe0b176b_14 e, outcome_independent check_4b1bbe0b176b_14 e f⟩
example : tests check_4b1bbe0b176b_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第二十八条（节选）　鼓励和支持金融机构、地方金融组织创新金融产品和服务模式，探索实行差异化金融信贷方式，对企业技术改造项目提供多元化融资支持。
两项措施逐项核对
-/
def check_c5d6378a7c8d_28 : Rule :=
  ⟨"", ["鼓励", "支持"], "金融机构、地方金融组织创新金融产品和服务模式，探索实行差异化金融信贷方式，对企业技术改造项目提供多元化融资支持"⟩
theorem rule_c5d6378a7c8d_28 (e : Evidence) (f : String → Fact) :
    ((review check_c5d6378a7c8d_28 e).1 = .recorded ↔
      check_c5d6378a7c8d_28.verbs ≠ [] ∧ e.scope check_c5d6378a7c8d_28.context = .yes ∧
      e.sameSubject check_c5d6378a7c8d_28.subject = .yes ∧
      ∀ v ∈ check_c5d6378a7c8d_28.verbs, e.measure v check_c5d6378a7c8d_28.subject = .yes) ∧
    review check_c5d6378a7c8d_28 {e with outcome := f} = ((review check_c5d6378a7c8d_28 e).1, f check_c5d6378a7c8d_28.subject) :=
  ⟨recorded_iff check_c5d6378a7c8d_28 e, outcome_independent check_c5d6378a7c8d_28 e f⟩
example : tests check_c5d6378a7c8d_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第十八条（节选）　各级人民政府和体育主管部门鼓励、支持社会力量建设健身场馆和设施，组建提供体育健身、体质测定、健康咨询、康复理疗、体医结合等服务的单位，依法参与公共体育设施的建设、运营和管理。
两项措施逐项核对
-/
def check_e295a5e49ce0_18 : Rule :=
  ⟨"各级人民政府和体育主管部门", ["鼓励", "支持"], "社会力量建设健身场馆和设施，组建提供体育健身、体质测定、健康咨询、康复理疗、体医结合等服务的单位，依法参与公共体育设施的建设、运营和管理"⟩
theorem rule_e295a5e49ce0_18 (e : Evidence) (f : String → Fact) :
    ((review check_e295a5e49ce0_18 e).1 = .recorded ↔
      check_e295a5e49ce0_18.verbs ≠ [] ∧ e.scope check_e295a5e49ce0_18.context = .yes ∧
      e.sameSubject check_e295a5e49ce0_18.subject = .yes ∧
      ∀ v ∈ check_e295a5e49ce0_18.verbs, e.measure v check_e295a5e49ce0_18.subject = .yes) ∧
    review check_e295a5e49ce0_18 {e with outcome := f} = ((review check_e295a5e49ce0_18 e).1, f check_e295a5e49ce0_18.subject) :=
  ⟨recorded_iff check_e295a5e49ce0_18 e, outcome_independent check_e295a5e49ce0_18 e f⟩
example : tests check_e295a5e49ce0_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第六条（节选）　各级人民政府鼓励和支持农业机械科研单位和生产企业引进及开发先进、适用的农业机械，鼓励和支持农业生产经营组织和农业劳动者使用先进、适用的农业机械。
两项措施逐项核对
-/
def check_cac238dd912a_6 : Rule :=
  ⟨"各级人民政府", ["鼓励", "支持"], "农业机械科研单位和生产企业引进及开发先进、适用的农业机械，鼓励和支持农业生产经营组织和农业劳动者使用先进、适用的农业机械"⟩
theorem rule_cac238dd912a_6 (e : Evidence) (f : String → Fact) :
    ((review check_cac238dd912a_6 e).1 = .recorded ↔
      check_cac238dd912a_6.verbs ≠ [] ∧ e.scope check_cac238dd912a_6.context = .yes ∧
      e.sameSubject check_cac238dd912a_6.subject = .yes ∧
      ∀ v ∈ check_cac238dd912a_6.verbs, e.measure v check_cac238dd912a_6.subject = .yes) ∧
    review check_cac238dd912a_6 {e with outcome := f} = ((review check_cac238dd912a_6 e).1, f check_cac238dd912a_6.subject) :=
  ⟨recorded_iff check_cac238dd912a_6 e, outcome_independent check_cac238dd912a_6 e f⟩
example : tests check_cac238dd912a_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第二十七条（节选）　鼓励华侨投资企业依法通过信贷、发行股票和债券等方式融资，鼓励金融机构对符合条件的华侨投资企业提供信贷支持。
工作措施与目标分列核对
-/
def check_bd37acf5fbc1_27 : Rule :=
  ⟨"", ["鼓励"], "华侨投资企业依法通过信贷、发行股票和债券等方式融资，鼓励金融机构对符合条件的华侨投资企业提供信贷支持"⟩
theorem rule_bd37acf5fbc1_27 (e : Evidence) (f : String → Fact) :
    ((review check_bd37acf5fbc1_27 e).1 = .recorded ↔
      check_bd37acf5fbc1_27.verbs ≠ [] ∧ e.scope check_bd37acf5fbc1_27.context = .yes ∧
      e.sameSubject check_bd37acf5fbc1_27.subject = .yes ∧
      ∀ v ∈ check_bd37acf5fbc1_27.verbs, e.measure v check_bd37acf5fbc1_27.subject = .yes) ∧
    review check_bd37acf5fbc1_27 {e with outcome := f} = ((review check_bd37acf5fbc1_27 e).1, f check_bd37acf5fbc1_27.subject) :=
  ⟨recorded_iff check_bd37acf5fbc1_27 e, outcome_independent check_bd37acf5fbc1_27 e f⟩
example : tests check_bd37acf5fbc1_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第二条（节选）　本省各级人民代表大会常务委员会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_3e603cd6703c_2 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_3e603cd6703c_2 (e : Evidence) (f : String → Fact) :
    ((review check_3e603cd6703c_2 e).1 = .recorded ↔
      check_3e603cd6703c_2.verbs ≠ [] ∧ e.scope check_3e603cd6703c_2.context = .yes ∧
      e.sameSubject check_3e603cd6703c_2.subject = .yes ∧
      ∀ v ∈ check_3e603cd6703c_2.verbs, e.measure v check_3e603cd6703c_2.subject = .yes) ∧
    review check_3e603cd6703c_2 {e with outcome := f} = ((review check_3e603cd6703c_2 e).1, f check_3e603cd6703c_2.subject) :=
  ⟨recorded_iff check_3e603cd6703c_2 e, outcome_independent check_3e603cd6703c_2 e f⟩
example : tests check_3e603cd6703c_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第四十六条（节选）　乡镇人民代表大会和县（市、区）人民代表大会常务委员会在街道设立的工作机构开展备案审查工作，参照适用本条例的有关规定。
工作措施与目标分列核对
-/
def check_3e603cd6703c_46 : Rule :=
  ⟨"乡镇人民代表大会和县（市、区）人民代表大会常务委员会在街道设立的工作机构", ["开展"], "备案审查工作，参照适用本条例的有关规定"⟩
theorem rule_3e603cd6703c_46 (e : Evidence) (f : String → Fact) :
    ((review check_3e603cd6703c_46 e).1 = .recorded ↔
      check_3e603cd6703c_46.verbs ≠ [] ∧ e.scope check_3e603cd6703c_46.context = .yes ∧
      e.sameSubject check_3e603cd6703c_46.subject = .yes ∧
      ∀ v ∈ check_3e603cd6703c_46.verbs, e.measure v check_3e603cd6703c_46.subject = .yes) ∧
    review check_3e603cd6703c_46 {e with outcome := f} = ((review check_3e603cd6703c_46 e).1, f check_3e603cd6703c_46.subject) :=
  ⟨recorded_iff check_3e603cd6703c_46 e, outcome_independent check_3e603cd6703c_46 e f⟩
example : tests check_3e603cd6703c_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第十一条（节选）　省人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_0a3ad8d73c99_11 : Rule :=
  ⟨"省人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_0a3ad8d73c99_11 (e : Evidence) (f : String → Fact) :
    ((review check_0a3ad8d73c99_11 e).1 = .recorded ↔
      check_0a3ad8d73c99_11.verbs ≠ [] ∧ e.scope check_0a3ad8d73c99_11.context = .yes ∧
      e.sameSubject check_0a3ad8d73c99_11.subject = .yes ∧
      ∀ v ∈ check_0a3ad8d73c99_11.verbs, e.measure v check_0a3ad8d73c99_11.subject = .yes) ∧
    review check_0a3ad8d73c99_11 {e with outcome := f} = ((review check_0a3ad8d73c99_11 e).1, f check_0a3ad8d73c99_11.subject) :=
  ⟨recorded_iff check_0a3ad8d73c99_11 e, outcome_independent check_0a3ad8d73c99_11 e f⟩
example : tests check_0a3ad8d73c99_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第九十条（节选）　省人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_0a3ad8d73c99_90 : Rule :=
  ⟨"省人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_0a3ad8d73c99_90 (e : Evidence) (f : String → Fact) :
    ((review check_0a3ad8d73c99_90 e).1 = .recorded ↔
      check_0a3ad8d73c99_90.verbs ≠ [] ∧ e.scope check_0a3ad8d73c99_90.context = .yes ∧
      e.sameSubject check_0a3ad8d73c99_90.subject = .yes ∧
      ∀ v ∈ check_0a3ad8d73c99_90.verbs, e.measure v check_0a3ad8d73c99_90.subject = .yes) ∧
    review check_0a3ad8d73c99_90 {e with outcome := f} = ((review check_0a3ad8d73c99_90 e).1, f check_0a3ad8d73c99_90.subject) :=
  ⟨recorded_iff check_0a3ad8d73c99_90 e, outcome_independent check_0a3ad8d73c99_90 e f⟩
example : tests check_0a3ad8d73c99_90 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第十四条（节选）　宗教团体依法开展宗教教育培训，对宗教教职人员和信教公民进行爱国主义和法治教育，培养爱国爱教、遵纪守法的宗教教职人员，引导信教公民依法开展宗教活动。
工作措施与目标分列核对
-/
def check_7c497a7af6eb_14 : Rule :=
  ⟨"宗教团体依法", ["开展"], "宗教教育培训，对宗教教职人员和信教公民进行爱国主义和法治教育，培养爱国爱教、遵纪守法的宗教教职人员，引导信教公民依法开展宗教活动"⟩
theorem rule_7c497a7af6eb_14 (e : Evidence) (f : String → Fact) :
    ((review check_7c497a7af6eb_14 e).1 = .recorded ↔
      check_7c497a7af6eb_14.verbs ≠ [] ∧ e.scope check_7c497a7af6eb_14.context = .yes ∧
      e.sameSubject check_7c497a7af6eb_14.subject = .yes ∧
      ∀ v ∈ check_7c497a7af6eb_14.verbs, e.measure v check_7c497a7af6eb_14.subject = .yes) ∧
    review check_7c497a7af6eb_14 {e with outcome := f} = ((review check_7c497a7af6eb_14 e).1, f check_7c497a7af6eb_14.subject) :=
  ⟨recorded_iff check_7c497a7af6eb_14 e, outcome_independent check_7c497a7af6eb_14 e f⟩
example : tests check_7c497a7af6eb_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第二十四条（节选）　县级以上的地方各级人民代表大会常务委员会组织本级人民代表大会代表开展闭会期间的活动。
工作措施与目标分列核对
-/
def check_23bea56af515_24 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["组织"], "本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_23bea56af515_24 (e : Evidence) (f : String → Fact) :
    ((review check_23bea56af515_24 e).1 = .recorded ↔
      check_23bea56af515_24.verbs ≠ [] ∧ e.scope check_23bea56af515_24.context = .yes ∧
      e.sameSubject check_23bea56af515_24.subject = .yes ∧
      ∀ v ∈ check_23bea56af515_24.verbs, e.measure v check_23bea56af515_24.subject = .yes) ∧
    review check_23bea56af515_24 {e with outcome := f} = ((review check_23bea56af515_24 e).1, f check_23bea56af515_24.subject) :=
  ⟨recorded_iff check_23bea56af515_24 e, outcome_independent check_23bea56af515_24 e f⟩
example : tests check_23bea56af515_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第五十条（节选）　鼓励有条件的地方在残疾人生活用水、用气、采暖等方面给予优惠。
工作措施与目标分列核对
-/
def check_e6aa27b1e2a6_50 : Rule :=
  ⟨"", ["鼓励"], "有条件的地方在残疾人生活用水、用气、采暖等方面给予优惠"⟩
theorem rule_e6aa27b1e2a6_50 (e : Evidence) (f : String → Fact) :
    ((review check_e6aa27b1e2a6_50 e).1 = .recorded ↔
      check_e6aa27b1e2a6_50.verbs ≠ [] ∧ e.scope check_e6aa27b1e2a6_50.context = .yes ∧
      e.sameSubject check_e6aa27b1e2a6_50.subject = .yes ∧
      ∀ v ∈ check_e6aa27b1e2a6_50.verbs, e.measure v check_e6aa27b1e2a6_50.subject = .yes) ∧
    review check_e6aa27b1e2a6_50 {e with outcome := f} = ((review check_e6aa27b1e2a6_50 e).1, f check_e6aa27b1e2a6_50.subject) :=
  ⟨recorded_iff check_e6aa27b1e2a6_50 e, outcome_independent check_e6aa27b1e2a6_50 e f⟩
example : tests check_e6aa27b1e2a6_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第三十九条（节选）　鼓励开发区探索创新、干事创业。
工作措施与目标分列核对
-/
def check_18d6218f977b_39 : Rule :=
  ⟨"", ["鼓励"], "开发区探索创新、干事创业"⟩
theorem rule_18d6218f977b_39 (e : Evidence) (f : String → Fact) :
    ((review check_18d6218f977b_39 e).1 = .recorded ↔
      check_18d6218f977b_39.verbs ≠ [] ∧ e.scope check_18d6218f977b_39.context = .yes ∧
      e.sameSubject check_18d6218f977b_39.subject = .yes ∧
      ∀ v ∈ check_18d6218f977b_39.verbs, e.measure v check_18d6218f977b_39.subject = .yes) ∧
    review check_18d6218f977b_39 {e with outcome := f} = ((review check_18d6218f977b_39 e).1, f check_18d6218f977b_39.subject) :=
  ⟨recorded_iff check_18d6218f977b_39 e, outcome_independent check_18d6218f977b_39 e f⟩
example : tests check_18d6218f977b_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第二十八条（节选）　鼓励公民、法人和其他组织依法设立志愿服务发展基金，用于志愿者培训、表彰、权益保障、困难救助以及志愿服务项目支持、活动开展等。
工作措施与目标分列核对
-/
def check_bc1e5508ad48_28 : Rule :=
  ⟨"", ["鼓励"], "公民、法人和其他组织依法设立志愿服务发展基金，用于志愿者培训、表彰、权益保障、困难救助以及志愿服务项目支持、活动开展等"⟩
theorem rule_bc1e5508ad48_28 (e : Evidence) (f : String → Fact) :
    ((review check_bc1e5508ad48_28 e).1 = .recorded ↔
      check_bc1e5508ad48_28.verbs ≠ [] ∧ e.scope check_bc1e5508ad48_28.context = .yes ∧
      e.sameSubject check_bc1e5508ad48_28.subject = .yes ∧
      ∀ v ∈ check_bc1e5508ad48_28.verbs, e.measure v check_bc1e5508ad48_28.subject = .yes) ∧
    review check_bc1e5508ad48_28 {e with outcome := f} = ((review check_bc1e5508ad48_28 e).1, f check_bc1e5508ad48_28.subject) :=
  ⟨recorded_iff check_bc1e5508ad48_28 e, outcome_independent check_bc1e5508ad48_28 e f⟩
example : tests check_bc1e5508ad48_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第十五条（节选）　鼓励快递业与铁路、公路、水路、民航等运输行业联动发展，支持在车站、码头、机场等交通枢纽配套建设快递仓储设施、运输通道和接驳场所。
工作措施与目标分列核对
-/
def check_95a1acd2776b_15 : Rule :=
  ⟨"", ["鼓励"], "快递业与铁路、公路、水路、民航等运输行业联动发展，支持在车站、码头、机场等交通枢纽配套建设快递仓储设施、运输通道和接驳场所"⟩
theorem rule_95a1acd2776b_15 (e : Evidence) (f : String → Fact) :
    ((review check_95a1acd2776b_15 e).1 = .recorded ↔
      check_95a1acd2776b_15.verbs ≠ [] ∧ e.scope check_95a1acd2776b_15.context = .yes ∧
      e.sameSubject check_95a1acd2776b_15.subject = .yes ∧
      ∀ v ∈ check_95a1acd2776b_15.verbs, e.measure v check_95a1acd2776b_15.subject = .yes) ∧
    review check_95a1acd2776b_15 {e with outcome := f} = ((review check_95a1acd2776b_15 e).1, f check_95a1acd2776b_15.subject) :=
  ⟨recorded_iff check_95a1acd2776b_15 e, outcome_independent check_95a1acd2776b_15 e f⟩
example : tests check_95a1acd2776b_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第四条（节选）　鼓励和支持自然人、法人和其他组织践行社会主义核心价值观，弘扬中华民族传统美德和慈善文化，通过多种方式依法参与、支持、开展慈善活动。
两项措施逐项核对
-/
def check_5f75e283cdf8_4 : Rule :=
  ⟨"", ["鼓励", "支持"], "自然人、法人和其他组织践行社会主义核心价值观，弘扬中华民族传统美德和慈善文化，通过多种方式依法参与、支持、开展慈善活动"⟩
theorem rule_5f75e283cdf8_4 (e : Evidence) (f : String → Fact) :
    ((review check_5f75e283cdf8_4 e).1 = .recorded ↔
      check_5f75e283cdf8_4.verbs ≠ [] ∧ e.scope check_5f75e283cdf8_4.context = .yes ∧
      e.sameSubject check_5f75e283cdf8_4.subject = .yes ∧
      ∀ v ∈ check_5f75e283cdf8_4.verbs, e.measure v check_5f75e283cdf8_4.subject = .yes) ∧
    review check_5f75e283cdf8_4 {e with outcome := f} = ((review check_5f75e283cdf8_4 e).1, f check_5f75e283cdf8_4.subject) :=
  ⟨recorded_iff check_5f75e283cdf8_4 e, outcome_independent check_5f75e283cdf8_4 e f⟩
example : tests check_5f75e283cdf8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第五条（节选）　本省加强民营经济组织经营者队伍建设，培育和弘扬企业家精神，引导民营经济组织经营者践行社会主义核心价值观，爱国敬业、守法经营、创业创新、回报社会，坚定做中国特色社会主义的建设者、中国式现代化的促进者。
工作措施与目标分列核对
-/
def check_84990a8038d7_5 : Rule :=
  ⟨"本省", ["加强"], "民营经济组织经营者队伍建设，培育和弘扬企业家精神，引导民营经济组织经营者践行社会主义核心价值观，爱国敬业、守法经营、创业创新、回报社会，坚定做中国特色社会主义的建设者、中国式现代化的促进者"⟩
theorem rule_84990a8038d7_5 (e : Evidence) (f : String → Fact) :
    ((review check_84990a8038d7_5 e).1 = .recorded ↔
      check_84990a8038d7_5.verbs ≠ [] ∧ e.scope check_84990a8038d7_5.context = .yes ∧
      e.sameSubject check_84990a8038d7_5.subject = .yes ∧
      ∀ v ∈ check_84990a8038d7_5.verbs, e.measure v check_84990a8038d7_5.subject = .yes) ∧
    review check_84990a8038d7_5 {e with outcome := f} = ((review check_84990a8038d7_5 e).1, f check_84990a8038d7_5.subject) :=
  ⟨recorded_iff check_84990a8038d7_5 e, outcome_independent check_84990a8038d7_5 e f⟩
example : tests check_84990a8038d7_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第三十二条（节选）　本省实行城乡一体的生活垃圾处理模式，利用城镇生活垃圾处理设施对集中收集的农村生活垃圾进行处理。
工作措施与目标分列核对
-/
def check_199caf521fb5_32 : Rule :=
  ⟨"本省", ["实行"], "城乡一体的生活垃圾处理模式，利用城镇生活垃圾处理设施对集中收集的农村生活垃圾进行处理"⟩
theorem rule_199caf521fb5_32 (e : Evidence) (f : String → Fact) :
    ((review check_199caf521fb5_32 e).1 = .recorded ↔
      check_199caf521fb5_32.verbs ≠ [] ∧ e.scope check_199caf521fb5_32.context = .yes ∧
      e.sameSubject check_199caf521fb5_32.subject = .yes ∧
      ∀ v ∈ check_199caf521fb5_32.verbs, e.measure v check_199caf521fb5_32.subject = .yes) ∧
    review check_199caf521fb5_32 {e with outcome := f} = ((review check_199caf521fb5_32 e).1, f check_199caf521fb5_32.subject) :=
  ⟨recorded_iff check_199caf521fb5_32 e, outcome_independent check_199caf521fb5_32 e f⟩
example : tests check_199caf521fb5_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第十四条（节选）　鼓励知识产权与技术标准有效融合，支持知识产权权利人将相关知识产权转化为国际标准、国家标准、行业标准、地方标准或者团体标准。
工作措施与目标分列核对
-/
def check_b7e696fad17c_14 : Rule :=
  ⟨"", ["鼓励"], "知识产权与技术标准有效融合，支持知识产权权利人将相关知识产权转化为国际标准、国家标准、行业标准、地方标准或者团体标准"⟩
theorem rule_b7e696fad17c_14 (e : Evidence) (f : String → Fact) :
    ((review check_b7e696fad17c_14 e).1 = .recorded ↔
      check_b7e696fad17c_14.verbs ≠ [] ∧ e.scope check_b7e696fad17c_14.context = .yes ∧
      e.sameSubject check_b7e696fad17c_14.subject = .yes ∧
      ∀ v ∈ check_b7e696fad17c_14.verbs, e.measure v check_b7e696fad17c_14.subject = .yes) ∧
    review check_b7e696fad17c_14 {e with outcome := f} = ((review check_b7e696fad17c_14 e).1, f check_b7e696fad17c_14.subject) :=
  ⟨recorded_iff check_b7e696fad17c_14 e, outcome_independent check_b7e696fad17c_14 e f⟩
example : tests check_b7e696fad17c_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第二十九条（节选）　鼓励设立行业性、专业性的知识产权纠纷人民调解组织，依法开展知识产权纠纷调解工作，提供便捷、高效的纠纷处理服务，引导当事人通过调解解决知识产权纠纷。
工作措施与目标分列核对
-/
def check_b7e696fad17c_29 : Rule :=
  ⟨"", ["鼓励"], "设立行业性、专业性的知识产权纠纷人民调解组织，依法开展知识产权纠纷调解工作，提供便捷、高效的纠纷处理服务，引导当事人通过调解解决知识产权纠纷"⟩
theorem rule_b7e696fad17c_29 (e : Evidence) (f : String → Fact) :
    ((review check_b7e696fad17c_29 e).1 = .recorded ↔
      check_b7e696fad17c_29.verbs ≠ [] ∧ e.scope check_b7e696fad17c_29.context = .yes ∧
      e.sameSubject check_b7e696fad17c_29.subject = .yes ∧
      ∀ v ∈ check_b7e696fad17c_29.verbs, e.measure v check_b7e696fad17c_29.subject = .yes) ∧
    review check_b7e696fad17c_29 {e with outcome := f} = ((review check_b7e696fad17c_29 e).1, f check_b7e696fad17c_29.subject) :=
  ⟨recorded_iff check_b7e696fad17c_29 e, outcome_independent check_b7e696fad17c_29 e f⟩
example : tests check_b7e696fad17c_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第五十六条（节选）　鼓励科学技术人员开展自由探索，营造鼓励创新、宽容失败的良好氛围。
工作措施与目标分列核对
-/
def check_4b91f803c4ce_56 : Rule :=
  ⟨"", ["鼓励"], "科学技术人员开展自由探索，营造鼓励创新、宽容失败的良好氛围"⟩
theorem rule_4b91f803c4ce_56 (e : Evidence) (f : String → Fact) :
    ((review check_4b91f803c4ce_56 e).1 = .recorded ↔
      check_4b91f803c4ce_56.verbs ≠ [] ∧ e.scope check_4b91f803c4ce_56.context = .yes ∧
      e.sameSubject check_4b91f803c4ce_56.subject = .yes ∧
      ∀ v ∈ check_4b91f803c4ce_56.verbs, e.measure v check_4b91f803c4ce_56.subject = .yes) ∧
    review check_4b91f803c4ce_56 {e with outcome := f} = ((review check_4b91f803c4ce_56 e).1, f check_4b91f803c4ce_56.subject) :=
  ⟨recorded_iff check_4b91f803c4ce_56 e, outcome_independent check_4b91f803c4ce_56 e f⟩
example : tests check_4b91f803c4ce_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第四十七条（节选）　鼓励律师事务所、公证处、基层法律服务所和司法鉴定机构等法律服务机构为经济困难的老年人提供免费或者优惠服务。
工作措施与目标分列核对
-/
def check_e3e16226b9ab_47 : Rule :=
  ⟨"", ["鼓励"], "律师事务所、公证处、基层法律服务所和司法鉴定机构等法律服务机构为经济困难的老年人提供免费或者优惠服务"⟩
theorem rule_e3e16226b9ab_47 (e : Evidence) (f : String → Fact) :
    ((review check_e3e16226b9ab_47 e).1 = .recorded ↔
      check_e3e16226b9ab_47.verbs ≠ [] ∧ e.scope check_e3e16226b9ab_47.context = .yes ∧
      e.sameSubject check_e3e16226b9ab_47.subject = .yes ∧
      ∀ v ∈ check_e3e16226b9ab_47.verbs, e.measure v check_e3e16226b9ab_47.subject = .yes) ∧
    review check_e3e16226b9ab_47 {e with outcome := f} = ((review check_e3e16226b9ab_47 e).1, f check_e3e16226b9ab_47.subject) :=
  ⟨recorded_iff check_e3e16226b9ab_47 e, outcome_independent check_e3e16226b9ab_47 e f⟩
example : tests check_e3e16226b9ab_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第五十一条（节选）　本省建立老年人专业人才库，为老年人参与社会发展创造条件。
工作措施与目标分列核对
-/
def check_e3e16226b9ab_51 : Rule :=
  ⟨"本省", ["建立"], "老年人专业人才库，为老年人参与社会发展创造条件"⟩
theorem rule_e3e16226b9ab_51 (e : Evidence) (f : String → Fact) :
    ((review check_e3e16226b9ab_51 e).1 = .recorded ↔
      check_e3e16226b9ab_51.verbs ≠ [] ∧ e.scope check_e3e16226b9ab_51.context = .yes ∧
      e.sameSubject check_e3e16226b9ab_51.subject = .yes ∧
      ∀ v ∈ check_e3e16226b9ab_51.verbs, e.measure v check_e3e16226b9ab_51.subject = .yes) ∧
    review check_e3e16226b9ab_51 {e with outcome := f} = ((review check_e3e16226b9ab_51 e).1, f check_e3e16226b9ab_51.subject) :=
  ⟨recorded_iff check_e3e16226b9ab_51 e, outcome_independent check_e3e16226b9ab_51 e f⟩
example : tests check_e3e16226b9ab_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第六条（节选）　各级工会组织依法对职业病防治工作实行群众监督并提出意见和建议，维护劳动者的合法权益。
工作措施与目标分列核对
-/
def check_35c975c35eb8_6 : Rule :=
  ⟨"各级工会", ["组织"], "依法对职业病防治工作实行群众监督并提出意见和建议，维护劳动者的合法权益"⟩
theorem rule_35c975c35eb8_6 (e : Evidence) (f : String → Fact) :
    ((review check_35c975c35eb8_6 e).1 = .recorded ↔
      check_35c975c35eb8_6.verbs ≠ [] ∧ e.scope check_35c975c35eb8_6.context = .yes ∧
      e.sameSubject check_35c975c35eb8_6.subject = .yes ∧
      ∀ v ∈ check_35c975c35eb8_6.verbs, e.measure v check_35c975c35eb8_6.subject = .yes) ∧
    review check_35c975c35eb8_6 {e with outcome := f} = ((review check_35c975c35eb8_6 e).1, f check_35c975c35eb8_6.subject) :=
  ⟨recorded_iff check_35c975c35eb8_6 e, outcome_independent check_35c975c35eb8_6 e f⟩
example : tests check_35c975c35eb8_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第二十三条（节选）　再生水、海水淡化水的水价在政府统筹协调下由供需双方协商确定。
工作措施与目标分列核对
-/
def check_227739402b9a_23 : Rule :=
  ⟨"再生水、海水淡化水的水价在政府", ["统筹"], "协调下由供需双方协商确定"⟩
theorem rule_227739402b9a_23 (e : Evidence) (f : String → Fact) :
    ((review check_227739402b9a_23 e).1 = .recorded ↔
      check_227739402b9a_23.verbs ≠ [] ∧ e.scope check_227739402b9a_23.context = .yes ∧
      e.sameSubject check_227739402b9a_23.subject = .yes ∧
      ∀ v ∈ check_227739402b9a_23.verbs, e.measure v check_227739402b9a_23.subject = .yes) ∧
    review check_227739402b9a_23 {e with outcome := f} = ((review check_227739402b9a_23 e).1, f check_227739402b9a_23.subject) :=
  ⟨recorded_iff check_227739402b9a_23 e, outcome_independent check_227739402b9a_23 e f⟩
example : tests check_227739402b9a_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第三十二条（节选）　鼓励和支持高等学校、职业技术学校、中小学校等教育机构设置非物质文化遗产课程、建立教学和研究基地，鼓励社会力量举办非物质文化遗产学校，培养、培训非物质文化遗产人才，开展非物质文化遗产传承、传播和科学研究工作。
两项措施逐项核对
-/
def check_362e5db5185c_32 : Rule :=
  ⟨"", ["鼓励", "支持"], "高等学校、职业技术学校、中小学校等教育机构设置非物质文化遗产课程、建立教学和研究基地，鼓励社会力量举办非物质文化遗产学校，培养、培训非物质文化遗产人才，开展非物质文化遗产传承、传播和科学研究工作"⟩
theorem rule_362e5db5185c_32 (e : Evidence) (f : String → Fact) :
    ((review check_362e5db5185c_32 e).1 = .recorded ↔
      check_362e5db5185c_32.verbs ≠ [] ∧ e.scope check_362e5db5185c_32.context = .yes ∧
      e.sameSubject check_362e5db5185c_32.subject = .yes ∧
      ∀ v ∈ check_362e5db5185c_32.verbs, e.measure v check_362e5db5185c_32.subject = .yes) ∧
    review check_362e5db5185c_32 {e with outcome := f} = ((review check_362e5db5185c_32 e).1, f check_362e5db5185c_32.subject) :=
  ⟨recorded_iff check_362e5db5185c_32 e, outcome_independent check_362e5db5185c_32 e f⟩
example : tests check_362e5db5185c_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
