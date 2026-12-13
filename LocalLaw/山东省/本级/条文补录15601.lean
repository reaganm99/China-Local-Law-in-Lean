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
第四十四条（节选）　支持涉海企业参与国际标准制定。
地方行动与政策成效分开记录
-/
def check_4568229a5cfb_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "涉海企业参与国际标准制定"⟩
theorem rule_4568229a5cfb_44 (e : Evidence) (f : String → Fact) :
    ((review check_4568229a5cfb_44 e).1 = .recorded ↔
      check_4568229a5cfb_44.verbs ≠ [] ∧ e.scope check_4568229a5cfb_44.context = .yes ∧
      e.sameSubject check_4568229a5cfb_44.subject = .yes ∧
      ∀ v ∈ check_4568229a5cfb_44.verbs, e.measure v check_4568229a5cfb_44.subject = .yes) ∧
    review check_4568229a5cfb_44 {e with outcome := f} = ((review check_4568229a5cfb_44 e).1, f check_4568229a5cfb_44.subject) :=
  ⟨recorded_iff check_4568229a5cfb_44 e, outcome_independent check_4568229a5cfb_44 e f⟩
example : tests check_4568229a5cfb_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第二条（节选）　省人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，实行民主集中制原则，依法集体行使职权。
地方行动与政策成效分开记录
-/
def check_54d1c01650ec_2 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，实行民主集中制原则，依法集体行使职权"⟩
theorem rule_54d1c01650ec_2 (e : Evidence) (f : String → Fact) :
    ((review check_54d1c01650ec_2 e).1 = .recorded ↔
      check_54d1c01650ec_2.verbs ≠ [] ∧ e.scope check_54d1c01650ec_2.context = .yes ∧
      e.sameSubject check_54d1c01650ec_2.subject = .yes ∧
      ∀ v ∈ check_54d1c01650ec_2.verbs, e.measure v check_54d1c01650ec_2.subject = .yes) ∧
    review check_54d1c01650ec_2 {e with outcome := f} = ((review check_54d1c01650ec_2 e).1, f check_54d1c01650ec_2.subject) :=
  ⟨recorded_iff check_54d1c01650ec_2 e, outcome_independent check_54d1c01650ec_2 e f⟩
example : tests check_54d1c01650ec_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，践行和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_54d1c01650ec_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，践行和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_54d1c01650ec_3 (e : Evidence) (f : String → Fact) :
    ((review check_54d1c01650ec_3 e).1 = .recorded ↔
      check_54d1c01650ec_3.verbs ≠ [] ∧ e.scope check_54d1c01650ec_3.context = .yes ∧
      e.sameSubject check_54d1c01650ec_3.subject = .yes ∧
      ∀ v ∈ check_54d1c01650ec_3.verbs, e.measure v check_54d1c01650ec_3.subject = .yes) ∧
    review check_54d1c01650ec_3 {e with outcome := f} = ((review check_54d1c01650ec_3 e).1, f check_54d1c01650ec_3.subject) :=
  ⟨recorded_iff check_54d1c01650ec_3 e, outcome_independent check_54d1c01650ec_3 e f⟩
example : tests check_54d1c01650ec_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第四条（节选）　职工代表大会实行民主集中制。
地方行动与政策成效分开记录
-/
def check_fcd91a0acfee_4 : Rule :=
  ⟨"职工代表大会", ["实行"], "民主集中制"⟩
theorem rule_fcd91a0acfee_4 (e : Evidence) (f : String → Fact) :
    ((review check_fcd91a0acfee_4 e).1 = .recorded ↔
      check_fcd91a0acfee_4.verbs ≠ [] ∧ e.scope check_fcd91a0acfee_4.context = .yes ∧
      e.sameSubject check_fcd91a0acfee_4.subject = .yes ∧
      ∀ v ∈ check_fcd91a0acfee_4.verbs, e.measure v check_fcd91a0acfee_4.subject = .yes) ∧
    review check_fcd91a0acfee_4 {e with outcome := f} = ((review check_fcd91a0acfee_4 e).1, f check_fcd91a0acfee_4.subject) :=
  ⟨recorded_iff check_fcd91a0acfee_4 e, outcome_independent check_fcd91a0acfee_4 e f⟩
example : tests check_fcd91a0acfee_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第六条（节选）　推进体育体制改革，逐步形成体育行政部门管理，体育社会团体运作，社会各方面兴办和支持体育事业的机制。
地方行动与政策成效分开记录
-/
def check_3c17d88d1e05_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "体育体制改革，逐步形成体育行政部门管理，体育社会团体运作，社会各方面兴办和支持体育事业的机制"⟩
theorem rule_3c17d88d1e05_6 (e : Evidence) (f : String → Fact) :
    ((review check_3c17d88d1e05_6 e).1 = .recorded ↔
      check_3c17d88d1e05_6.verbs ≠ [] ∧ e.scope check_3c17d88d1e05_6.context = .yes ∧
      e.sameSubject check_3c17d88d1e05_6.subject = .yes ∧
      ∀ v ∈ check_3c17d88d1e05_6.verbs, e.measure v check_3c17d88d1e05_6.subject = .yes) ∧
    review check_3c17d88d1e05_6 {e with outcome := f} = ((review check_3c17d88d1e05_6 e).1, f check_3c17d88d1e05_6.subject) :=
  ⟨recorded_iff check_3c17d88d1e05_6 e, outcome_independent check_3c17d88d1e05_6 e f⟩
example : tests check_3c17d88d1e05_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第二十条（节选）　各级人民政府和体育、旅游等部门鼓励发展体育旅游，重点开发冰雪运动旅游、山地户外旅游、水上运动旅游、汽车摩托车旅游、航空运动旅游、健身气功养生旅游等体育旅游新产品；
地方行动与政策成效分开记录
-/
def check_e295a5e49ce0_20 : Rule :=
  ⟨"各级人民政府和体育、旅游等部门", ["鼓励"], "发展体育旅游，重点开发冰雪运动旅游、山地户外旅游、水上运动旅游、汽车摩托车旅游、航空运动旅游、健身气功养生旅游等体育旅游新产品"⟩
theorem rule_e295a5e49ce0_20 (e : Evidence) (f : String → Fact) :
    ((review check_e295a5e49ce0_20 e).1 = .recorded ↔
      check_e295a5e49ce0_20.verbs ≠ [] ∧ e.scope check_e295a5e49ce0_20.context = .yes ∧
      e.sameSubject check_e295a5e49ce0_20.subject = .yes ∧
      ∀ v ∈ check_e295a5e49ce0_20.verbs, e.measure v check_e295a5e49ce0_20.subject = .yes) ∧
    review check_e295a5e49ce0_20 {e with outcome := f} = ((review check_e295a5e49ce0_20 e).1, f check_e295a5e49ce0_20.subject) :=
  ⟨recorded_iff check_e295a5e49ce0_20 e, outcome_independent check_e295a5e49ce0_20 e f⟩
example : tests check_e295a5e49ce0_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第五条（节选）　实行农科教结合，加快新技术的推广应用。
地方行动与政策成效分开记录
-/
def check_207bebde888f_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "农科教结合，加快新技术的推广应用"⟩
theorem rule_207bebde888f_5 (e : Evidence) (f : String → Fact) :
    ((review check_207bebde888f_5 e).1 = .recorded ↔
      check_207bebde888f_5.verbs ≠ [] ∧ e.scope check_207bebde888f_5.context = .yes ∧
      e.sameSubject check_207bebde888f_5.subject = .yes ∧
      ∀ v ∈ check_207bebde888f_5.verbs, e.measure v check_207bebde888f_5.subject = .yes) ∧
    review check_207bebde888f_5 {e with outcome := f} = ((review check_207bebde888f_5 e).1, f check_207bebde888f_5.subject) :=
  ⟨recorded_iff check_207bebde888f_5 e, outcome_independent check_207bebde888f_5 e f⟩
example : tests check_207bebde888f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第二十七条（节选）　鼓励和支持研发、生产、销售、使用全生物降解农用薄膜。
同一事项的两项地方行动记录
-/
def check_f1aa2e44d4e4_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "研发、生产、销售、使用全生物降解农用薄膜"⟩
theorem rule_f1aa2e44d4e4_27 (e : Evidence) (f : String → Fact) :
    ((review check_f1aa2e44d4e4_27 e).1 = .recorded ↔
      check_f1aa2e44d4e4_27.verbs ≠ [] ∧ e.scope check_f1aa2e44d4e4_27.context = .yes ∧
      e.sameSubject check_f1aa2e44d4e4_27.subject = .yes ∧
      ∀ v ∈ check_f1aa2e44d4e4_27.verbs, e.measure v check_f1aa2e44d4e4_27.subject = .yes) ∧
    review check_f1aa2e44d4e4_27 {e with outcome := f} = ((review check_f1aa2e44d4e4_27 e).1, f check_f1aa2e44d4e4_27.subject) :=
  ⟨recorded_iff check_f1aa2e44d4e4_27 e, outcome_independent check_f1aa2e44d4e4_27 e f⟩
example : tests check_f1aa2e44d4e4_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五十四条（节选）　鼓励和支持农产品行业协会、技术产业联盟等组织制定高于推荐性标准相关技术要求的团体标准，并督促其成员执行。
同一事项的两项地方行动记录
-/
def check_f1aa2e44d4e4_54 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "农产品行业协会、技术产业联盟等组织制定高于推荐性标准相关技术要求的团体标准，并督促其成员执行"⟩
theorem rule_f1aa2e44d4e4_54 (e : Evidence) (f : String → Fact) :
    ((review check_f1aa2e44d4e4_54 e).1 = .recorded ↔
      check_f1aa2e44d4e4_54.verbs ≠ [] ∧ e.scope check_f1aa2e44d4e4_54.context = .yes ∧
      e.sameSubject check_f1aa2e44d4e4_54.subject = .yes ∧
      ∀ v ∈ check_f1aa2e44d4e4_54.verbs, e.measure v check_f1aa2e44d4e4_54.subject = .yes) ∧
    review check_f1aa2e44d4e4_54 {e with outcome := f} = ((review check_f1aa2e44d4e4_54 e).1, f check_f1aa2e44d4e4_54.subject) :=
  ⟨recorded_iff check_f1aa2e44d4e4_54 e, outcome_independent check_f1aa2e44d4e4_54 e f⟩
example : tests check_f1aa2e44d4e4_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第二十五条（节选）　推动建立政府主导、县级统管、公司运营的农村供水运行和管护机制。
地方行动与政策成效分开记录
-/
def check_dc4831d2befc_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立政府主导、县级统管、公司运营的农村供水运行和管护机制"⟩
theorem rule_dc4831d2befc_25 (e : Evidence) (f : String → Fact) :
    ((review check_dc4831d2befc_25 e).1 = .recorded ↔
      check_dc4831d2befc_25.verbs ≠ [] ∧ e.scope check_dc4831d2befc_25.context = .yes ∧
      e.sameSubject check_dc4831d2befc_25.subject = .yes ∧
      ∀ v ∈ check_dc4831d2befc_25.verbs, e.measure v check_dc4831d2befc_25.subject = .yes) ∧
    review check_dc4831d2befc_25 {e with outcome := f} = ((review check_dc4831d2befc_25 e).1, f check_dc4831d2befc_25.subject) :=
  ⟨recorded_iff check_dc4831d2befc_25 e, outcome_independent check_dc4831d2befc_25 e f⟩
example : tests check_dc4831d2befc_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第十二条（节选）　县级以上的地方各级人民代表大会常务委员会设立代表工作委员会，作为常务委员会的工作机构。
地方行动与政策成效分开记录
-/
def check_23bea56af515_12 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会", ["设立"], "代表工作委员会，作为常务委员会的工作机构"⟩
theorem rule_23bea56af515_12 (e : Evidence) (f : String → Fact) :
    ((review check_23bea56af515_12 e).1 = .recorded ↔
      check_23bea56af515_12.verbs ≠ [] ∧ e.scope check_23bea56af515_12.context = .yes ∧
      e.sameSubject check_23bea56af515_12.subject = .yes ∧
      ∀ v ∈ check_23bea56af515_12.verbs, e.measure v check_23bea56af515_12.subject = .yes) ∧
    review check_23bea56af515_12 {e with outcome := f} = ((review check_23bea56af515_12 e).1, f check_23bea56af515_12.subject) :=
  ⟨recorded_iff check_23bea56af515_12 e, outcome_independent check_23bea56af515_12 e f⟩
example : tests check_23bea56af515_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第十一条（节选）　提倡健康适龄的国家工作人员每五年献血一次以上；
地方行动与政策成效分开记录
-/
def check_0a7041358959_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["提倡"], "健康适龄的国家工作人员每五年献血一次以上"⟩
theorem rule_0a7041358959_11 (e : Evidence) (f : String → Fact) :
    ((review check_0a7041358959_11 e).1 = .recorded ↔
      check_0a7041358959_11.verbs ≠ [] ∧ e.scope check_0a7041358959_11.context = .yes ∧
      e.sameSubject check_0a7041358959_11.subject = .yes ∧
      ∀ v ∈ check_0a7041358959_11.verbs, e.measure v check_0a7041358959_11.subject = .yes) ∧
    review check_0a7041358959_11 {e with outcome := f} = ((review check_0a7041358959_11 e).1, f check_0a7041358959_11.subject) :=
  ⟨recorded_iff check_0a7041358959_11 e, outcome_independent check_0a7041358959_11 e f⟩
example : tests check_0a7041358959_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第七条（节选）　鼓励创新开发区管理体制，探索优化“管委会＋公司”等运营模式，将开发、建设、运营、招商、服务等事项通过政府购买服务等市场化方式委托给专业公司或者专业团队。
地方行动与政策成效分开记录
-/
def check_18d6218f977b_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "创新开发区管理体制，探索优化“管委会＋公司”等运营模式，将开发、建设、运营、招商、服务等事项通过政府购买服务等市场化方式委托给专业公司或者专业团队"⟩
theorem rule_18d6218f977b_7 (e : Evidence) (f : String → Fact) :
    ((review check_18d6218f977b_7 e).1 = .recorded ↔
      check_18d6218f977b_7.verbs ≠ [] ∧ e.scope check_18d6218f977b_7.context = .yes ∧
      e.sameSubject check_18d6218f977b_7.subject = .yes ∧
      ∀ v ∈ check_18d6218f977b_7.verbs, e.measure v check_18d6218f977b_7.subject = .yes) ∧
    review check_18d6218f977b_7 {e with outcome := f} = ((review check_18d6218f977b_7 e).1, f check_18d6218f977b_7.subject) :=
  ⟨recorded_iff check_18d6218f977b_7 e, outcome_independent check_18d6218f977b_7 e f⟩
example : tests check_18d6218f977b_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第二十三条（节选）　支持开发区与高等学校、科研机构联合开展共性关键技术、前沿引领技术、现代工程技术、颠覆性技术攻关和产业化应用，引领主导产业高端化发展。
地方行动与政策成效分开记录
-/
def check_18d6218f977b_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "开发区与高等学校、科研机构联合开展共性关键技术、前沿引领技术、现代工程技术、颠覆性技术攻关和产业化应用，引领主导产业高端化发展"⟩
theorem rule_18d6218f977b_23 (e : Evidence) (f : String → Fact) :
    ((review check_18d6218f977b_23 e).1 = .recorded ↔
      check_18d6218f977b_23.verbs ≠ [] ∧ e.scope check_18d6218f977b_23.context = .yes ∧
      e.sameSubject check_18d6218f977b_23.subject = .yes ∧
      ∀ v ∈ check_18d6218f977b_23.verbs, e.measure v check_18d6218f977b_23.subject = .yes) ∧
    review check_18d6218f977b_23 {e with outcome := f} = ((review check_18d6218f977b_23 e).1, f check_18d6218f977b_23.subject) :=
  ⟨recorded_iff check_18d6218f977b_23 e, outcome_independent check_18d6218f977b_23 e f⟩
example : tests check_18d6218f977b_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第二十九条（节选）　建立健全责任明晰、措施具体、程序严密、配套完善的容错免责机制和澄清保护机制，实行免责正面和负面清单管理。
地方行动与政策成效分开记录
-/
def check_1de61ddd5cf9_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "责任明晰、措施具体、程序严密、配套完善的容错免责机制和澄清保护机制，实行免责正面和负面清单管理"⟩
theorem rule_1de61ddd5cf9_29 (e : Evidence) (f : String → Fact) :
    ((review check_1de61ddd5cf9_29 e).1 = .recorded ↔
      check_1de61ddd5cf9_29.verbs ≠ [] ∧ e.scope check_1de61ddd5cf9_29.context = .yes ∧
      e.sameSubject check_1de61ddd5cf9_29.subject = .yes ∧
      ∀ v ∈ check_1de61ddd5cf9_29.verbs, e.measure v check_1de61ddd5cf9_29.subject = .yes) ∧
    review check_1de61ddd5cf9_29 {e with outcome := f} = ((review check_1de61ddd5cf9_29 e).1, f check_1de61ddd5cf9_29.subject) :=
  ⟨recorded_iff check_1de61ddd5cf9_29 e, outcome_independent check_1de61ddd5cf9_29 e f⟩
example : tests check_1de61ddd5cf9_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第十九条（节选）　鼓励标准与知识产权融合发展，支持建立技术、专利、标准、品牌协同机制，在重要行业、战略性新兴产业、关键共性技术等领域利用自主创新技术制定团体标准、企业标准，推动科技创新成果转化为团体标准、企业标准，培育形成知名品牌。
地方行动与政策成效分开记录
-/
def check_9a2c971c9263_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "标准与知识产权融合发展，支持建立技术、专利、标准、品牌协同机制，在重要行业、战略性新兴产业、关键共性技术等领域利用自主创新技术制定团体标准、企业标准，推动科技创新成果转化为团体标准、企业标准，培育形成知名品牌"⟩
theorem rule_9a2c971c9263_19 (e : Evidence) (f : String → Fact) :
    ((review check_9a2c971c9263_19 e).1 = .recorded ↔
      check_9a2c971c9263_19.verbs ≠ [] ∧ e.scope check_9a2c971c9263_19.context = .yes ∧
      e.sameSubject check_9a2c971c9263_19.subject = .yes ∧
      ∀ v ∈ check_9a2c971c9263_19.verbs, e.measure v check_9a2c971c9263_19.subject = .yes) ∧
    review check_9a2c971c9263_19 {e with outcome := f} = ((review check_9a2c971c9263_19 e).1, f check_9a2c971c9263_19.subject) :=
  ⟨recorded_iff check_9a2c971c9263_19 e, outcome_independent check_9a2c971c9263_19 e f⟩
example : tests check_9a2c971c9263_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第四十三条（节选）　建立健全水资源使用权确权登记和水权交易转让制度，推进区域、行业和用水户水资源确权登记和水权交易，鼓励新增用水通过水权交易方式取得，实现水资源权属和功能管理。
地方行动与政策成效分开记录
-/
def check_c2914e3a6f34_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "水资源使用权确权登记和水权交易转让制度，推进区域、行业和用水户水资源确权登记和水权交易，鼓励新增用水通过水权交易方式取得，实现水资源权属和功能管理"⟩
theorem rule_c2914e3a6f34_43 (e : Evidence) (f : String → Fact) :
    ((review check_c2914e3a6f34_43 e).1 = .recorded ↔
      check_c2914e3a6f34_43.verbs ≠ [] ∧ e.scope check_c2914e3a6f34_43.context = .yes ∧
      e.sameSubject check_c2914e3a6f34_43.subject = .yes ∧
      ∀ v ∈ check_c2914e3a6f34_43.verbs, e.measure v check_c2914e3a6f34_43.subject = .yes) ∧
    review check_c2914e3a6f34_43 {e with outcome := f} = ((review check_c2914e3a6f34_43 e).1, f check_c2914e3a6f34_43.subject) :=
  ⟨recorded_iff check_c2914e3a6f34_43 e, outcome_independent check_c2914e3a6f34_43 e f⟩
example : tests check_c2914e3a6f34_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第五条（节选）　鼓励、支持社会力量参与消防宣传教育、消防队伍建设、消防志愿服务、消防公益捐赠等活动。
同一事项的两项地方行动记录
-/
def check_ca9dd422bfcd_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会力量参与消防宣传教育、消防队伍建设、消防志愿服务、消防公益捐赠等活动"⟩
theorem rule_ca9dd422bfcd_5 (e : Evidence) (f : String → Fact) :
    ((review check_ca9dd422bfcd_5 e).1 = .recorded ↔
      check_ca9dd422bfcd_5.verbs ≠ [] ∧ e.scope check_ca9dd422bfcd_5.context = .yes ∧
      e.sameSubject check_ca9dd422bfcd_5.subject = .yes ∧
      ∀ v ∈ check_ca9dd422bfcd_5.verbs, e.measure v check_ca9dd422bfcd_5.subject = .yes) ∧
    review check_ca9dd422bfcd_5 {e with outcome := f} = ((review check_ca9dd422bfcd_5 e).1, f check_ca9dd422bfcd_5.subject) :=
  ⟨recorded_iff check_ca9dd422bfcd_5 e, outcome_independent check_ca9dd422bfcd_5 e f⟩
example : tests check_ca9dd422bfcd_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第十一条（节选）　鼓励、支持高等学校、科研机构加强生物多样性保护相关学科建设和人才培养，建立生物多样性保护科研基地，加强生物多样性保护科研能力建设，推进生物多样性保护与可持续利用技术研究、开发和应用，提高生物多样性保护技术水平。
同一事项的两项地方行动记录
-/
def check_94236d90bf1d_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "高等学校、科研机构加强生物多样性保护相关学科建设和人才培养，建立生物多样性保护科研基地，加强生物多样性保护科研能力建设，推进生物多样性保护与可持续利用技术研究、开发和应用，提高生物多样性保护技术水平"⟩
theorem rule_94236d90bf1d_11 (e : Evidence) (f : String → Fact) :
    ((review check_94236d90bf1d_11 e).1 = .recorded ↔
      check_94236d90bf1d_11.verbs ≠ [] ∧ e.scope check_94236d90bf1d_11.context = .yes ∧
      e.sameSubject check_94236d90bf1d_11.subject = .yes ∧
      ∀ v ∈ check_94236d90bf1d_11.verbs, e.measure v check_94236d90bf1d_11.subject = .yes) ∧
    review check_94236d90bf1d_11 {e with outcome := f} = ((review check_94236d90bf1d_11 e).1, f check_94236d90bf1d_11.subject) :=
  ⟨recorded_iff check_94236d90bf1d_11 e, outcome_independent check_94236d90bf1d_11 e f⟩
example : tests check_94236d90bf1d_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第三十八条（节选）　建立社会科学普及与应用成果评价机制。
地方行动与政策成效分开记录
-/
def check_43925676c8d7_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "社会科学普及与应用成果评价机制"⟩
theorem rule_43925676c8d7_38 (e : Evidence) (f : String → Fact) :
    ((review check_43925676c8d7_38 e).1 = .recorded ↔
      check_43925676c8d7_38.verbs ≠ [] ∧ e.scope check_43925676c8d7_38.context = .yes ∧
      e.sameSubject check_43925676c8d7_38.subject = .yes ∧
      ∀ v ∈ check_43925676c8d7_38.verbs, e.measure v check_43925676c8d7_38.subject = .yes) ∧
    review check_43925676c8d7_38 {e with outcome := f} = ((review check_43925676c8d7_38 e).1, f check_43925676c8d7_38.subject) :=
  ⟨recorded_iff check_43925676c8d7_38 e, outcome_independent check_43925676c8d7_38 e f⟩
example : tests check_43925676c8d7_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第四十二条（节选）　鼓励和支持国外科学技术研究开发机构、高等学校、企业等各类创新主体在本省依法设立研究开发中心。
同一事项的两项地方行动记录
-/
def check_4b91f803c4ce_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "国外科学技术研究开发机构、高等学校、企业等各类创新主体在本省依法设立研究开发中心"⟩
theorem rule_4b91f803c4ce_42 (e : Evidence) (f : String → Fact) :
    ((review check_4b91f803c4ce_42 e).1 = .recorded ↔
      check_4b91f803c4ce_42.verbs ≠ [] ∧ e.scope check_4b91f803c4ce_42.context = .yes ∧
      e.sameSubject check_4b91f803c4ce_42.subject = .yes ∧
      ∀ v ∈ check_4b91f803c4ce_42.verbs, e.measure v check_4b91f803c4ce_42.subject = .yes) ∧
    review check_4b91f803c4ce_42 {e with outcome := f} = ((review check_4b91f803c4ce_42 e).1, f check_4b91f803c4ce_42.subject) :=
  ⟨recorded_iff check_4b91f803c4ce_42 e, outcome_independent check_4b91f803c4ce_42 e f⟩
example : tests check_4b91f803c4ce_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第十五条（节选）　建立红色文化遗存保护名录制度。
地方行动与政策成效分开记录
-/
def check_da4d6a09815e_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "红色文化遗存保护名录制度"⟩
theorem rule_da4d6a09815e_15 (e : Evidence) (f : String → Fact) :
    ((review check_da4d6a09815e_15 e).1 = .recorded ↔
      check_da4d6a09815e_15.verbs ≠ [] ∧ e.scope check_da4d6a09815e_15.context = .yes ∧
      e.sameSubject check_da4d6a09815e_15.subject = .yes ∧
      ∀ v ∈ check_da4d6a09815e_15.verbs, e.measure v check_da4d6a09815e_15.subject = .yes) ∧
    review check_da4d6a09815e_15 {e with outcome := f} = ((review check_da4d6a09815e_15 e).1, f check_da4d6a09815e_15.subject) :=
  ⟨recorded_iff check_da4d6a09815e_15 e, outcome_independent check_da4d6a09815e_15 e f⟩
example : tests check_da4d6a09815e_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第五十一条（节选）　职业学校、职业培训机构开展校企合作、提供社会服务或者以实习实训为目的举办企业、开展经营活动取得的收入用于改善办学条件；
地方行动与政策成效分开记录
-/
def check_e10d17b81038_51 : Rule :=
  ⟨"职业学校、职业培训机构", ["开展"], "校企合作、提供社会服务或者以实习实训为目的举办企业、开展经营活动取得的收入用于改善办学条件"⟩
theorem rule_e10d17b81038_51 (e : Evidence) (f : String → Fact) :
    ((review check_e10d17b81038_51 e).1 = .recorded ↔
      check_e10d17b81038_51.verbs ≠ [] ∧ e.scope check_e10d17b81038_51.context = .yes ∧
      e.sameSubject check_e10d17b81038_51.subject = .yes ∧
      ∀ v ∈ check_e10d17b81038_51.verbs, e.measure v check_e10d17b81038_51.subject = .yes) ∧
    review check_e10d17b81038_51 {e with outcome := f} = ((review check_e10d17b81038_51 e).1, f check_e10d17b81038_51.subject) :=
  ⟨recorded_iff check_e10d17b81038_51 e, outcome_independent check_e10d17b81038_51 e f⟩
example : tests check_e10d17b81038_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第三十三条（节选）　保税港区管委会设立支持企业发展专项资金，对符合区域功能和产业政策的企业给予扶持。
地方行动与政策成效分开记录
-/
def check_39e54b726faf_33 : Rule :=
  ⟨"保税港区管委会设立支持企业", ["发展"], "专项资金，对符合区域功能和产业政策的企业给予扶持"⟩
theorem rule_39e54b726faf_33 (e : Evidence) (f : String → Fact) :
    ((review check_39e54b726faf_33 e).1 = .recorded ↔
      check_39e54b726faf_33.verbs ≠ [] ∧ e.scope check_39e54b726faf_33.context = .yes ∧
      e.sameSubject check_39e54b726faf_33.subject = .yes ∧
      ∀ v ∈ check_39e54b726faf_33.verbs, e.measure v check_39e54b726faf_33.subject = .yes) ∧
    review check_39e54b726faf_33 {e with outcome := f} = ((review check_39e54b726faf_33 e).1, f check_39e54b726faf_33.subject) :=
  ⟨recorded_iff check_39e54b726faf_33 e, outcome_independent check_39e54b726faf_33 e f⟩
example : tests check_39e54b726faf_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第十六条（节选）　本省推动建立健全省内跨行政区域的预防未成年人犯罪工作联动机制，加强信息共享、经验交流、联动协作，规范未成年人跨行政区域违法犯罪协同处置。
地方行动与政策成效分开记录
-/
def check_0384efc776c0_16 : Rule :=
  ⟨"本省", ["推动"], "建立健全省内跨行政区域的预防未成年人犯罪工作联动机制，加强信息共享、经验交流、联动协作，规范未成年人跨行政区域违法犯罪协同处置"⟩
theorem rule_0384efc776c0_16 (e : Evidence) (f : String → Fact) :
    ((review check_0384efc776c0_16 e).1 = .recorded ↔
      check_0384efc776c0_16.verbs ≠ [] ∧ e.scope check_0384efc776c0_16.context = .yes ∧
      e.sameSubject check_0384efc776c0_16.subject = .yes ∧
      ∀ v ∈ check_0384efc776c0_16.verbs, e.measure v check_0384efc776c0_16.subject = .yes) ∧
    review check_0384efc776c0_16 {e with outcome := f} = ((review check_0384efc776c0_16 e).1, f check_0384efc776c0_16.subject) :=
  ⟨recorded_iff check_0384efc776c0_16 e, outcome_independent check_0384efc776c0_16 e f⟩
example : tests check_0384efc776c0_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
