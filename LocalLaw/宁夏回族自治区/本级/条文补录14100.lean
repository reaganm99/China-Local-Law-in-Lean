import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第三十一条（节选）　鼓励高等院校、职业学校毕业生返乡入乡就业创业。
工作措施与目标分列核对
-/
def check_c19e42ea53c4_31 : Rule :=
  ⟨"", ["鼓励"], "高等院校、职业学校毕业生返乡入乡就业创业"⟩
theorem rule_c19e42ea53c4_31 (e : Evidence) (f : String → Fact) :
    ((review check_c19e42ea53c4_31 e).1 = .recorded ↔
      check_c19e42ea53c4_31.verbs ≠ [] ∧ e.scope check_c19e42ea53c4_31.context = .yes ∧
      e.sameSubject check_c19e42ea53c4_31.subject = .yes ∧
      ∀ v ∈ check_c19e42ea53c4_31.verbs, e.measure v check_c19e42ea53c4_31.subject = .yes) ∧
    review check_c19e42ea53c4_31 {e with outcome := f} = ((review check_c19e42ea53c4_31 e).1, f check_c19e42ea53c4_31.subject) :=
  ⟨recorded_iff check_c19e42ea53c4_31 e, outcome_independent check_c19e42ea53c4_31 e f⟩
example : tests check_c19e42ea53c4_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第五十二条（节选）　鼓励、引导社会资本参与农村公益性基础设施建设。
两项措施逐项核对
-/
def check_c19e42ea53c4_52 : Rule :=
  ⟨"", ["鼓励", "引导"], "社会资本参与农村公益性基础设施建设"⟩
theorem rule_c19e42ea53c4_52 (e : Evidence) (f : String → Fact) :
    ((review check_c19e42ea53c4_52 e).1 = .recorded ↔
      check_c19e42ea53c4_52.verbs ≠ [] ∧ e.scope check_c19e42ea53c4_52.context = .yes ∧
      e.sameSubject check_c19e42ea53c4_52.subject = .yes ∧
      ∀ v ∈ check_c19e42ea53c4_52.verbs, e.measure v check_c19e42ea53c4_52.subject = .yes) ∧
    review check_c19e42ea53c4_52 {e with outcome := f} = ((review check_c19e42ea53c4_52 e).1, f check_c19e42ea53c4_52.subject) :=
  ⟨recorded_iff check_c19e42ea53c4_52 e, outcome_independent check_c19e42ea53c4_52 e f⟩
example : tests check_c19e42ea53c4_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第十一条（节选）　鼓励保险公司开发推广计划生育保险等商业保险项目，不断满足计划生育家庭的实际需求。
工作措施与目标分列核对
-/
def check_d5e54530b5b8_11 : Rule :=
  ⟨"", ["鼓励"], "保险公司开发推广计划生育保险等商业保险项目，不断满足计划生育家庭的实际需求"⟩
theorem rule_d5e54530b5b8_11 (e : Evidence) (f : String → Fact) :
    ((review check_d5e54530b5b8_11 e).1 = .recorded ↔
      check_d5e54530b5b8_11.verbs ≠ [] ∧ e.scope check_d5e54530b5b8_11.context = .yes ∧
      e.sameSubject check_d5e54530b5b8_11.subject = .yes ∧
      ∀ v ∈ check_d5e54530b5b8_11.verbs, e.measure v check_d5e54530b5b8_11.subject = .yes) ∧
    review check_d5e54530b5b8_11 {e with outcome := f} = ((review check_d5e54530b5b8_11 e).1, f check_d5e54530b5b8_11.subject) :=
  ⟨recorded_iff check_d5e54530b5b8_11 e, outcome_independent check_d5e54530b5b8_11 e f⟩
example : tests check_d5e54530b5b8_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第十三条（节选）　县级以上人民政府建立生育家庭奖励制度，对生育家庭的育儿、交通、教育、住房、就业等方面给予倾斜照顾，减轻家庭生育、养育、教育负担。
工作措施与目标分列核对
-/
def check_d5e54530b5b8_13 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "生育家庭奖励制度，对生育家庭的育儿、交通、教育、住房、就业等方面给予倾斜照顾，减轻家庭生育、养育、教育负担"⟩
theorem rule_d5e54530b5b8_13 (e : Evidence) (f : String → Fact) :
    ((review check_d5e54530b5b8_13 e).1 = .recorded ↔
      check_d5e54530b5b8_13.verbs ≠ [] ∧ e.scope check_d5e54530b5b8_13.context = .yes ∧
      e.sameSubject check_d5e54530b5b8_13.subject = .yes ∧
      ∀ v ∈ check_d5e54530b5b8_13.verbs, e.measure v check_d5e54530b5b8_13.subject = .yes) ∧
    review check_d5e54530b5b8_13 {e with outcome := f} = ((review check_d5e54530b5b8_13 e).1, f check_d5e54530b5b8_13.subject) :=
  ⟨recorded_iff check_d5e54530b5b8_13 e, outcome_independent check_d5e54530b5b8_13 e f⟩
example : tests check_d5e54530b5b8_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二十四条（节选）　鼓励企业事业单位、社会团体和其他组织给予有突出贡献的人才高薪待遇。
工作措施与目标分列核对
-/
def check_6375452b8989_24 : Rule :=
  ⟨"", ["鼓励"], "企业事业单位、社会团体和其他组织给予有突出贡献的人才高薪待遇"⟩
theorem rule_6375452b8989_24 (e : Evidence) (f : String → Fact) :
    ((review check_6375452b8989_24 e).1 = .recorded ↔
      check_6375452b8989_24.verbs ≠ [] ∧ e.scope check_6375452b8989_24.context = .yes ∧
      e.sameSubject check_6375452b8989_24.subject = .yes ∧
      ∀ v ∈ check_6375452b8989_24.verbs, e.measure v check_6375452b8989_24.subject = .yes) ∧
    review check_6375452b8989_24 {e with outcome := f} = ((review check_6375452b8989_24 e).1, f check_6375452b8989_24.subject) :=
  ⟨recorded_iff check_6375452b8989_24 e, outcome_independent check_6375452b8989_24 e f⟩
example : tests check_6375452b8989_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第十四条（节选）　鼓励和支持人民调解委员会设置专职人民调解员。
两项措施逐项核对
-/
def check_ccf5c4647fde_14 : Rule :=
  ⟨"", ["鼓励", "支持"], "人民调解委员会设置专职人民调解员"⟩
theorem rule_ccf5c4647fde_14 (e : Evidence) (f : String → Fact) :
    ((review check_ccf5c4647fde_14 e).1 = .recorded ↔
      check_ccf5c4647fde_14.verbs ≠ [] ∧ e.scope check_ccf5c4647fde_14.context = .yes ∧
      e.sameSubject check_ccf5c4647fde_14.subject = .yes ∧
      ∀ v ∈ check_ccf5c4647fde_14.verbs, e.measure v check_ccf5c4647fde_14.subject = .yes) ∧
    review check_ccf5c4647fde_14 {e with outcome := f} = ((review check_ccf5c4647fde_14 e).1, f check_ccf5c4647fde_14.subject) :=
  ⟨recorded_iff check_ccf5c4647fde_14 e, outcome_independent check_ccf5c4647fde_14 e f⟩
example : tests check_ccf5c4647fde_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第十四条（节选）　自治区依法保护市场主体的财产权和其他合法权益，保护经营者人身和财产安全。
工作措施与目标分列核对
-/
def check_5c38f80eb4a8_14 : Rule :=
  ⟨"自治区", ["依法保护"], "市场主体的财产权和其他合法权益，保护经营者人身和财产安全"⟩
theorem rule_5c38f80eb4a8_14 (e : Evidence) (f : String → Fact) :
    ((review check_5c38f80eb4a8_14 e).1 = .recorded ↔
      check_5c38f80eb4a8_14.verbs ≠ [] ∧ e.scope check_5c38f80eb4a8_14.context = .yes ∧
      e.sameSubject check_5c38f80eb4a8_14.subject = .yes ∧
      ∀ v ∈ check_5c38f80eb4a8_14.verbs, e.measure v check_5c38f80eb4a8_14.subject = .yes) ∧
    review check_5c38f80eb4a8_14 {e with outcome := f} = ((review check_5c38f80eb4a8_14 e).1, f check_5c38f80eb4a8_14.subject) :=
  ⟨recorded_iff check_5c38f80eb4a8_14 e, outcome_independent check_5c38f80eb4a8_14 e f⟩
example : tests check_5c38f80eb4a8_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第十八条（节选）　自治区实行公共资源交易目录管理制度，将目录内的公共资源交易项目纳入统一的公共资源交易平台，实现公共资源公开配置、公平交易、公正监管。
工作措施与目标分列核对
-/
def check_5c38f80eb4a8_18 : Rule :=
  ⟨"自治区", ["实行"], "公共资源交易目录管理制度，将目录内的公共资源交易项目纳入统一的公共资源交易平台，实现公共资源公开配置、公平交易、公正监管"⟩
theorem rule_5c38f80eb4a8_18 (e : Evidence) (f : String → Fact) :
    ((review check_5c38f80eb4a8_18 e).1 = .recorded ↔
      check_5c38f80eb4a8_18.verbs ≠ [] ∧ e.scope check_5c38f80eb4a8_18.context = .yes ∧
      e.sameSubject check_5c38f80eb4a8_18.subject = .yes ∧
      ∀ v ∈ check_5c38f80eb4a8_18.verbs, e.measure v check_5c38f80eb4a8_18.subject = .yes) ∧
    review check_5c38f80eb4a8_18 {e with outcome := f} = ((review check_5c38f80eb4a8_18 e).1, f check_5c38f80eb4a8_18.subject) :=
  ⟨recorded_iff check_5c38f80eb4a8_18 e, outcome_independent check_5c38f80eb4a8_18 e f⟩
example : tests check_5c38f80eb4a8_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二十五条（节选）　鼓励和促进外国投资者依法在自治区内投资，落实准入前国民待遇和负面清单管理制度，建立健全外商投资促进机制，提升投资和贸易便利化水平。
两项措施逐项核对
-/
def check_5c38f80eb4a8_25 : Rule :=
  ⟨"", ["鼓励", "促进"], "外国投资者依法在自治区内投资，落实准入前国民待遇和负面清单管理制度，建立健全外商投资促进机制，提升投资和贸易便利化水平"⟩
theorem rule_5c38f80eb4a8_25 (e : Evidence) (f : String → Fact) :
    ((review check_5c38f80eb4a8_25 e).1 = .recorded ↔
      check_5c38f80eb4a8_25.verbs ≠ [] ∧ e.scope check_5c38f80eb4a8_25.context = .yes ∧
      e.sameSubject check_5c38f80eb4a8_25.subject = .yes ∧
      ∀ v ∈ check_5c38f80eb4a8_25.verbs, e.measure v check_5c38f80eb4a8_25.subject = .yes) ∧
    review check_5c38f80eb4a8_25 {e with outcome := f} = ((review check_5c38f80eb4a8_25 e).1, f check_5c38f80eb4a8_25.subject) :=
  ⟨recorded_iff check_5c38f80eb4a8_25 e, outcome_independent check_5c38f80eb4a8_25 e f⟩
example : tests check_5c38f80eb4a8_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五十一条（节选）　自治区建立开发区亩产效益综合评价机制，优化资源要素配置，提升发展质量和效益。
工作措施与目标分列核对
-/
def check_5c38f80eb4a8_51 : Rule :=
  ⟨"自治区", ["建立"], "开发区亩产效益综合评价机制，优化资源要素配置，提升发展质量和效益"⟩
theorem rule_5c38f80eb4a8_51 (e : Evidence) (f : String → Fact) :
    ((review check_5c38f80eb4a8_51 e).1 = .recorded ↔
      check_5c38f80eb4a8_51.verbs ≠ [] ∧ e.scope check_5c38f80eb4a8_51.context = .yes ∧
      e.sameSubject check_5c38f80eb4a8_51.subject = .yes ∧
      ∀ v ∈ check_5c38f80eb4a8_51.verbs, e.measure v check_5c38f80eb4a8_51.subject = .yes) ∧
    review check_5c38f80eb4a8_51 {e with outcome := f} = ((review check_5c38f80eb4a8_51 e).1, f check_5c38f80eb4a8_51.subject) :=
  ⟨recorded_iff check_5c38f80eb4a8_51 e, outcome_independent check_5c38f80eb4a8_51 e f⟩
example : tests check_5c38f80eb4a8_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第五十二条（节选）　县级以上人民政府和有关部门加强企业家队伍建设培育，向企业经营管理者提供法律、政策、科技、管理等培训服务，鼓励企业家创新发展。
工作措施与目标分列核对
-/
def check_5c38f80eb4a8_52 : Rule :=
  ⟨"县级以上人民政府和有关部门", ["加强"], "企业家队伍建设培育，向企业经营管理者提供法律、政策、科技、管理等培训服务，鼓励企业家创新发展"⟩
theorem rule_5c38f80eb4a8_52 (e : Evidence) (f : String → Fact) :
    ((review check_5c38f80eb4a8_52 e).1 = .recorded ↔
      check_5c38f80eb4a8_52.verbs ≠ [] ∧ e.scope check_5c38f80eb4a8_52.context = .yes ∧
      e.sameSubject check_5c38f80eb4a8_52.subject = .yes ∧
      ∀ v ∈ check_5c38f80eb4a8_52.verbs, e.measure v check_5c38f80eb4a8_52.subject = .yes) ∧
    review check_5c38f80eb4a8_52 {e with outcome := f} = ((review check_5c38f80eb4a8_52 e).1, f check_5c38f80eb4a8_52.subject) :=
  ⟨recorded_iff check_5c38f80eb4a8_52 e, outcome_independent check_5c38f80eb4a8_52 e f⟩
example : tests check_5c38f80eb4a8_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第六十四条（节选）　自治区建立健全调解、仲裁、行政裁决、行政复议、诉讼等多元化纠纷解决机制，为市场主体提供高效、便捷的纠纷解决途径。
工作措施与目标分列核对
-/
def check_5c38f80eb4a8_64 : Rule :=
  ⟨"自治区", ["建立"], "健全调解、仲裁、行政裁决、行政复议、诉讼等多元化纠纷解决机制，为市场主体提供高效、便捷的纠纷解决途径"⟩
theorem rule_5c38f80eb4a8_64 (e : Evidence) (f : String → Fact) :
    ((review check_5c38f80eb4a8_64 e).1 = .recorded ↔
      check_5c38f80eb4a8_64.verbs ≠ [] ∧ e.scope check_5c38f80eb4a8_64.context = .yes ∧
      e.sameSubject check_5c38f80eb4a8_64.subject = .yes ∧
      ∀ v ∈ check_5c38f80eb4a8_64.verbs, e.measure v check_5c38f80eb4a8_64.subject = .yes) ∧
    review check_5c38f80eb4a8_64 {e with outcome := f} = ((review check_5c38f80eb4a8_64 e).1, f check_5c38f80eb4a8_64.subject) :=
  ⟨recorded_iff check_5c38f80eb4a8_64 e, outcome_independent check_5c38f80eb4a8_64 e f⟩
example : tests check_5c38f80eb4a8_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第二十四条（节选）　鼓励学校组建运动队、社团等体育训练组织，开展课余体育训练和体育竞赛。
工作措施与目标分列核对
-/
def check_d998ad322815_24 : Rule :=
  ⟨"", ["鼓励"], "学校组建运动队、社团等体育训练组织，开展课余体育训练和体育竞赛"⟩
theorem rule_d998ad322815_24 (e : Evidence) (f : String → Fact) :
    ((review check_d998ad322815_24 e).1 = .recorded ↔
      check_d998ad322815_24.verbs ≠ [] ∧ e.scope check_d998ad322815_24.context = .yes ∧
      e.sameSubject check_d998ad322815_24.subject = .yes ∧
      ∀ v ∈ check_d998ad322815_24.verbs, e.measure v check_d998ad322815_24.subject = .yes) ∧
    review check_d998ad322815_24 {e with outcome := f} = ((review check_d998ad322815_24 e).1, f check_d998ad322815_24.subject) :=
  ⟨recorded_iff check_d998ad322815_24 e, outcome_independent check_d998ad322815_24 e f⟩
example : tests check_d998ad322815_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三十二条（节选）　鼓励和支持社会力量依法举办和承办各种形式的体育竞赛。
两项措施逐项核对
-/
def check_d998ad322815_32 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量依法举办和承办各种形式的体育竞赛"⟩
theorem rule_d998ad322815_32 (e : Evidence) (f : String → Fact) :
    ((review check_d998ad322815_32 e).1 = .recorded ↔
      check_d998ad322815_32.verbs ≠ [] ∧ e.scope check_d998ad322815_32.context = .yes ∧
      e.sameSubject check_d998ad322815_32.subject = .yes ∧
      ∀ v ∈ check_d998ad322815_32.verbs, e.measure v check_d998ad322815_32.subject = .yes) ∧
    review check_d998ad322815_32 {e with outcome := f} = ((review check_d998ad322815_32 e).1, f check_d998ad322815_32.subject) :=
  ⟨recorded_iff check_d998ad322815_32 e, outcome_independent check_d998ad322815_32 e f⟩
example : tests check_d998ad322815_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第三十八条（节选）　鼓励和支持举办或者引进具有群众基础、显著特色的体育赛事活动，培育有知名度和影响力的体育赛事品牌。
两项措施逐项核对
-/
def check_d998ad322815_38 : Rule :=
  ⟨"", ["鼓励", "支持"], "举办或者引进具有群众基础、显著特色的体育赛事活动，培育有知名度和影响力的体育赛事品牌"⟩
theorem rule_d998ad322815_38 (e : Evidence) (f : String → Fact) :
    ((review check_d998ad322815_38 e).1 = .recorded ↔
      check_d998ad322815_38.verbs ≠ [] ∧ e.scope check_d998ad322815_38.context = .yes ∧
      e.sameSubject check_d998ad322815_38.subject = .yes ∧
      ∀ v ∈ check_d998ad322815_38.verbs, e.measure v check_d998ad322815_38.subject = .yes) ∧
    review check_d998ad322815_38 {e with outcome := f} = ((review check_d998ad322815_38 e).1, f check_d998ad322815_38.subject) :=
  ⟨recorded_iff check_d998ad322815_38 e, outcome_independent check_d998ad322815_38 e f⟩
example : tests check_d998ad322815_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四十条（节选）　鼓励培育、发展、引进体育用品企业，引导企业、高等学校、科研机构加大新技术、新工艺、新材料的研发投入，促进体育用品制造业发展。
工作措施与目标分列核对
-/
def check_d998ad322815_40 : Rule :=
  ⟨"", ["鼓励"], "培育、发展、引进体育用品企业，引导企业、高等学校、科研机构加大新技术、新工艺、新材料的研发投入，促进体育用品制造业发展"⟩
theorem rule_d998ad322815_40 (e : Evidence) (f : String → Fact) :
    ((review check_d998ad322815_40 e).1 = .recorded ↔
      check_d998ad322815_40.verbs ≠ [] ∧ e.scope check_d998ad322815_40.context = .yes ∧
      e.sameSubject check_d998ad322815_40.subject = .yes ∧
      ∀ v ∈ check_d998ad322815_40.verbs, e.measure v check_d998ad322815_40.subject = .yes) ∧
    review check_d998ad322815_40 {e with outcome := f} = ((review check_d998ad322815_40 e).1, f check_d998ad322815_40.subject) :=
  ⟨recorded_iff check_d998ad322815_40 e, outcome_independent check_d998ad322815_40 e f⟩
example : tests check_d998ad322815_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四十一条（节选）　自治区推动对外体育交流，发挥特色资源优势，促进区域体育产业协同发展。
工作措施与目标分列核对
-/
def check_d998ad322815_41 : Rule :=
  ⟨"自治区", ["推动"], "对外体育交流，发挥特色资源优势，促进区域体育产业协同发展"⟩
theorem rule_d998ad322815_41 (e : Evidence) (f : String → Fact) :
    ((review check_d998ad322815_41 e).1 = .recorded ↔
      check_d998ad322815_41.verbs ≠ [] ∧ e.scope check_d998ad322815_41.context = .yes ∧
      e.sameSubject check_d998ad322815_41.subject = .yes ∧
      ∀ v ∈ check_d998ad322815_41.verbs, e.measure v check_d998ad322815_41.subject = .yes) ∧
    review check_d998ad322815_41 {e with outcome := f} = ((review check_d998ad322815_41 e).1, f check_d998ad322815_41.subject) :=
  ⟨recorded_iff check_d998ad322815_41 e, outcome_independent check_d998ad322815_41 e f⟩
example : tests check_d998ad322815_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第四十二条（节选）　鼓励和支持社会资本通过参与建设体育场地设施、开展体育项目经营、开发体育产品、组建职业俱乐部等方式，投资体育产业。
两项措施逐项核对
-/
def check_d998ad322815_42 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会资本通过参与建设体育场地设施、开展体育项目经营、开发体育产品、组建职业俱乐部等方式，投资体育产业"⟩
theorem rule_d998ad322815_42 (e : Evidence) (f : String → Fact) :
    ((review check_d998ad322815_42 e).1 = .recorded ↔
      check_d998ad322815_42.verbs ≠ [] ∧ e.scope check_d998ad322815_42.context = .yes ∧
      e.sameSubject check_d998ad322815_42.subject = .yes ∧
      ∀ v ∈ check_d998ad322815_42.verbs, e.measure v check_d998ad322815_42.subject = .yes) ∧
    review check_d998ad322815_42 {e with outcome := f} = ((review check_d998ad322815_42 e).1, f check_d998ad322815_42.subject) :=
  ⟨recorded_iff check_d998ad322815_42 e, outcome_independent check_d998ad322815_42 e f⟩
example : tests check_d998ad322815_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第十九条（节选）　鼓励和支持农业科研机构、技术推广等相关单位与高等院校和企业合作，加强农业关键共性技术的研究和开发，开展农业科技成果转化与应用，提供农业生产产前、产中、产后综合配套技术服务。
两项措施逐项核对
-/
def check_5b27dbb86639_19 : Rule :=
  ⟨"", ["鼓励", "支持"], "农业科研机构、技术推广等相关单位与高等院校和企业合作，加强农业关键共性技术的研究和开发，开展农业科技成果转化与应用，提供农业生产产前、产中、产后综合配套技术服务"⟩
theorem rule_5b27dbb86639_19 (e : Evidence) (f : String → Fact) :
    ((review check_5b27dbb86639_19 e).1 = .recorded ↔
      check_5b27dbb86639_19.verbs ≠ [] ∧ e.scope check_5b27dbb86639_19.context = .yes ∧
      e.sameSubject check_5b27dbb86639_19.subject = .yes ∧
      ∀ v ∈ check_5b27dbb86639_19.verbs, e.measure v check_5b27dbb86639_19.subject = .yes) ∧
    review check_5b27dbb86639_19 {e with outcome := f} = ((review check_5b27dbb86639_19 e).1, f check_5b27dbb86639_19.subject) :=
  ⟨recorded_iff check_5b27dbb86639_19 e, outcome_independent check_5b27dbb86639_19 e f⟩
example : tests check_5b27dbb86639_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第二十六条（节选）　自治区建立科技创新券制度。
工作措施与目标分列核对
-/
def check_5b27dbb86639_26 : Rule :=
  ⟨"自治区", ["建立"], "科技创新券制度"⟩
theorem rule_5b27dbb86639_26 (e : Evidence) (f : String → Fact) :
    ((review check_5b27dbb86639_26 e).1 = .recorded ↔
      check_5b27dbb86639_26.verbs ≠ [] ∧ e.scope check_5b27dbb86639_26.context = .yes ∧
      e.sameSubject check_5b27dbb86639_26.subject = .yes ∧
      ∀ v ∈ check_5b27dbb86639_26.verbs, e.measure v check_5b27dbb86639_26.subject = .yes) ∧
    review check_5b27dbb86639_26 {e with outcome := f} = ((review check_5b27dbb86639_26 e).1, f check_5b27dbb86639_26.subject) :=
  ⟨recorded_iff check_5b27dbb86639_26 e, outcome_independent check_5b27dbb86639_26 e f⟩
example : tests check_5b27dbb86639_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第十条（节选）　鼓励全民阅读服务单位利用数字技术，开发应用多媒体阅读产品，推广网络阅读、电子阅读等数字阅读方式。
工作措施与目标分列核对
-/
def check_3627bc34ca93_10 : Rule :=
  ⟨"", ["鼓励"], "全民阅读服务单位利用数字技术，开发应用多媒体阅读产品，推广网络阅读、电子阅读等数字阅读方式"⟩
theorem rule_3627bc34ca93_10 (e : Evidence) (f : String → Fact) :
    ((review check_3627bc34ca93_10 e).1 = .recorded ↔
      check_3627bc34ca93_10.verbs ≠ [] ∧ e.scope check_3627bc34ca93_10.context = .yes ∧
      e.sameSubject check_3627bc34ca93_10.subject = .yes ∧
      ∀ v ∈ check_3627bc34ca93_10.verbs, e.measure v check_3627bc34ca93_10.subject = .yes) ∧
    review check_3627bc34ca93_10 {e with outcome := f} = ((review check_3627bc34ca93_10 e).1, f check_3627bc34ca93_10.subject) :=
  ⟨recorded_iff check_3627bc34ca93_10 e, outcome_independent check_3627bc34ca93_10 e f⟩
example : tests check_3627bc34ca93_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第十八条（节选）　鼓励和支持设立全民阅读促进协会，培育全民阅读推广机构，发展阅读推广人队伍，开展专业阅读辅导。
两项措施逐项核对
-/
def check_3627bc34ca93_18 : Rule :=
  ⟨"", ["鼓励", "支持"], "设立全民阅读促进协会，培育全民阅读推广机构，发展阅读推广人队伍，开展专业阅读辅导"⟩
theorem rule_3627bc34ca93_18 (e : Evidence) (f : String → Fact) :
    ((review check_3627bc34ca93_18 e).1 = .recorded ↔
      check_3627bc34ca93_18.verbs ≠ [] ∧ e.scope check_3627bc34ca93_18.context = .yes ∧
      e.sameSubject check_3627bc34ca93_18.subject = .yes ∧
      ∀ v ∈ check_3627bc34ca93_18.verbs, e.measure v check_3627bc34ca93_18.subject = .yes) ∧
    review check_3627bc34ca93_18 {e with outcome := f} = ((review check_3627bc34ca93_18 e).1, f check_3627bc34ca93_18.subject) :=
  ⟨recorded_iff check_3627bc34ca93_18 e, outcome_independent check_3627bc34ca93_18 e f⟩
example : tests check_3627bc34ca93_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第十九条（节选）　鼓励和支持国家机关、社会团体、企业事业单位和其他组织，根据自身特点和条件创办各种品牌的阅读活动。
两项措施逐项核对
-/
def check_3627bc34ca93_19 : Rule :=
  ⟨"", ["鼓励", "支持"], "国家机关、社会团体、企业事业单位和其他组织，根据自身特点和条件创办各种品牌的阅读活动"⟩
theorem rule_3627bc34ca93_19 (e : Evidence) (f : String → Fact) :
    ((review check_3627bc34ca93_19 e).1 = .recorded ↔
      check_3627bc34ca93_19.verbs ≠ [] ∧ e.scope check_3627bc34ca93_19.context = .yes ∧
      e.sameSubject check_3627bc34ca93_19.subject = .yes ∧
      ∀ v ∈ check_3627bc34ca93_19.verbs, e.measure v check_3627bc34ca93_19.subject = .yes) ∧
    review check_3627bc34ca93_19 {e with outcome := f} = ((review check_3627bc34ca93_19 e).1, f check_3627bc34ca93_19.subject) :=
  ⟨recorded_iff check_3627bc34ca93_19 e, outcome_independent check_3627bc34ca93_19 e f⟩
example : tests check_3627bc34ca93_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第五条（节选）　县级以上人民政府建立公共文化服务综合协调机制，统筹、协调、指导、推动本行政区域的公共文化服务工作。
工作措施与目标分列核对
-/
def check_c500cf2f13d9_5 : Rule :=
  ⟨"县级以上人民政府", ["建立"], "公共文化服务综合协调机制，统筹、协调、指导、推动本行政区域的公共文化服务工作"⟩
theorem rule_c500cf2f13d9_5 (e : Evidence) (f : String → Fact) :
    ((review check_c500cf2f13d9_5 e).1 = .recorded ↔
      check_c500cf2f13d9_5.verbs ≠ [] ∧ e.scope check_c500cf2f13d9_5.context = .yes ∧
      e.sameSubject check_c500cf2f13d9_5.subject = .yes ∧
      ∀ v ∈ check_c500cf2f13d9_5.verbs, e.measure v check_c500cf2f13d9_5.subject = .yes) ∧
    review check_c500cf2f13d9_5 {e with outcome := f} = ((review check_c500cf2f13d9_5 e).1, f check_c500cf2f13d9_5.subject) :=
  ⟨recorded_iff check_c500cf2f13d9_5 e, outcome_independent check_c500cf2f13d9_5 e f⟩
example : tests check_c500cf2f13d9_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第二十六条（节选）　鼓励和支持公共文化设施管理单位开展延时、错时服务，在法定节假日和学校寒暑假期间适当延长开放时间，并增设相应的公共文化服务项目。
两项措施逐项核对
-/
def check_c500cf2f13d9_26 : Rule :=
  ⟨"", ["鼓励", "支持"], "公共文化设施管理单位开展延时、错时服务，在法定节假日和学校寒暑假期间适当延长开放时间，并增设相应的公共文化服务项目"⟩
theorem rule_c500cf2f13d9_26 (e : Evidence) (f : String → Fact) :
    ((review check_c500cf2f13d9_26 e).1 = .recorded ↔
      check_c500cf2f13d9_26.verbs ≠ [] ∧ e.scope check_c500cf2f13d9_26.context = .yes ∧
      e.sameSubject check_c500cf2f13d9_26.subject = .yes ∧
      ∀ v ∈ check_c500cf2f13d9_26.verbs, e.measure v check_c500cf2f13d9_26.subject = .yes) ∧
    review check_c500cf2f13d9_26 {e with outcome := f} = ((review check_c500cf2f13d9_26 e).1, f check_c500cf2f13d9_26.subject) :=
  ⟨recorded_iff check_c500cf2f13d9_26 e, outcome_independent check_c500cf2f13d9_26 e f⟩
example : tests check_c500cf2f13d9_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四十条（节选）　鼓励经营性文化单位提供免费或者优惠的公共文化产品和文化活动。
工作措施与目标分列核对
-/
def check_c500cf2f13d9_40 : Rule :=
  ⟨"", ["鼓励"], "经营性文化单位提供免费或者优惠的公共文化产品和文化活动"⟩
theorem rule_c500cf2f13d9_40 (e : Evidence) (f : String → Fact) :
    ((review check_c500cf2f13d9_40 e).1 = .recorded ↔
      check_c500cf2f13d9_40.verbs ≠ [] ∧ e.scope check_c500cf2f13d9_40.context = .yes ∧
      e.sameSubject check_c500cf2f13d9_40.subject = .yes ∧
      ∀ v ∈ check_c500cf2f13d9_40.verbs, e.measure v check_c500cf2f13d9_40.subject = .yes) ∧
    review check_c500cf2f13d9_40 {e with outcome := f} = ((review check_c500cf2f13d9_40 e).1, f check_c500cf2f13d9_40.subject) :=
  ⟨recorded_iff check_c500cf2f13d9_40 e, outcome_independent check_c500cf2f13d9_40 e f⟩
example : tests check_c500cf2f13d9_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四十一条（节选）　鼓励开展群众性文化体育活动，支持群众文艺团队、文艺体育骨干、文化人才等参与公共文化服务。
工作措施与目标分列核对
-/
def check_c500cf2f13d9_41 : Rule :=
  ⟨"", ["鼓励"], "开展群众性文化体育活动，支持群众文艺团队、文艺体育骨干、文化人才等参与公共文化服务"⟩
theorem rule_c500cf2f13d9_41 (e : Evidence) (f : String → Fact) :
    ((review check_c500cf2f13d9_41 e).1 = .recorded ↔
      check_c500cf2f13d9_41.verbs ≠ [] ∧ e.scope check_c500cf2f13d9_41.context = .yes ∧
      e.sameSubject check_c500cf2f13d9_41.subject = .yes ∧
      ∀ v ∈ check_c500cf2f13d9_41.verbs, e.measure v check_c500cf2f13d9_41.subject = .yes) ∧
    review check_c500cf2f13d9_41 {e with outcome := f} = ((review check_c500cf2f13d9_41 e).1, f check_c500cf2f13d9_41.subject) :=
  ⟨recorded_iff check_c500cf2f13d9_41 e, outcome_independent check_c500cf2f13d9_41 e f⟩
example : tests check_c500cf2f13d9_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第十三条（节选）　鼓励公证机构拓展创新金融、知识产权保护、黄河流域生态保护和高质量发展等领域的公证法律服务。
工作措施与目标分列核对
-/
def check_84a55c1379d8_13 : Rule :=
  ⟨"", ["鼓励"], "公证机构拓展创新金融、知识产权保护、黄河流域生态保护和高质量发展等领域的公证法律服务"⟩
theorem rule_84a55c1379d8_13 (e : Evidence) (f : String → Fact) :
    ((review check_84a55c1379d8_13 e).1 = .recorded ↔
      check_84a55c1379d8_13.verbs ≠ [] ∧ e.scope check_84a55c1379d8_13.context = .yes ∧
      e.sameSubject check_84a55c1379d8_13.subject = .yes ∧
      ∀ v ∈ check_84a55c1379d8_13.verbs, e.measure v check_84a55c1379d8_13.subject = .yes) ∧
    review check_84a55c1379d8_13 {e with outcome := f} = ((review check_84a55c1379d8_13 e).1, f check_84a55c1379d8_13.subject) :=
  ⟨recorded_iff check_84a55c1379d8_13 e, outcome_independent check_84a55c1379d8_13 e f⟩
example : tests check_84a55c1379d8_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第五条（节选）　鼓励支持单位和个人依法参与自然保护区的保护、建设。
工作措施与目标分列核对
-/
def check_e8e069265bd5_5 : Rule :=
  ⟨"", ["鼓励"], "支持单位和个人依法参与自然保护区的保护、建设"⟩
theorem rule_e8e069265bd5_5 (e : Evidence) (f : String → Fact) :
    ((review check_e8e069265bd5_5 e).1 = .recorded ↔
      check_e8e069265bd5_5.verbs ≠ [] ∧ e.scope check_e8e069265bd5_5.context = .yes ∧
      e.sameSubject check_e8e069265bd5_5.subject = .yes ∧
      ∀ v ∈ check_e8e069265bd5_5.verbs, e.measure v check_e8e069265bd5_5.subject = .yes) ∧
    review check_e8e069265bd5_5 {e with outcome := f} = ((review check_e8e069265bd5_5 e).1, f check_e8e069265bd5_5.subject) :=
  ⟨recorded_iff check_e8e069265bd5_5 e, outcome_independent check_e8e069265bd5_5 e f⟩
example : tests check_e8e069265bd5_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第十九条（节选）　鼓励有条件的单位和其他社会组织开放所属场所，为居家老年人提供就餐、文化、健身、娱乐等服务。
工作措施与目标分列核对
-/
def check_89febef5e369_19 : Rule :=
  ⟨"", ["鼓励"], "有条件的单位和其他社会组织开放所属场所，为居家老年人提供就餐、文化、健身、娱乐等服务"⟩
theorem rule_89febef5e369_19 (e : Evidence) (f : String → Fact) :
    ((review check_89febef5e369_19 e).1 = .recorded ↔
      check_89febef5e369_19.verbs ≠ [] ∧ e.scope check_89febef5e369_19.context = .yes ∧
      e.sameSubject check_89febef5e369_19.subject = .yes ∧
      ∀ v ∈ check_89febef5e369_19.verbs, e.measure v check_89febef5e369_19.subject = .yes) ∧
    review check_89febef5e369_19 {e with outcome := f} = ((review check_89febef5e369_19 e).1, f check_89febef5e369_19.subject) :=
  ⟨recorded_iff check_89febef5e369_19 e, outcome_independent check_89febef5e369_19 e f⟩
example : tests check_89febef5e369_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第二十条（节选）　鼓励、支持养老服务组织运用互联网、物联网等技术手段，为居家老年人提供紧急呼叫、家政预约、健康咨询、物品代购、服务缴费等服务项目。
两项措施逐项核对
-/
def check_89febef5e369_20 : Rule :=
  ⟨"", ["鼓励", "支持"], "养老服务组织运用互联网、物联网等技术手段，为居家老年人提供紧急呼叫、家政预约、健康咨询、物品代购、服务缴费等服务项目"⟩
theorem rule_89febef5e369_20 (e : Evidence) (f : String → Fact) :
    ((review check_89febef5e369_20 e).1 = .recorded ↔
      check_89febef5e369_20.verbs ≠ [] ∧ e.scope check_89febef5e369_20.context = .yes ∧
      e.sameSubject check_89febef5e369_20.subject = .yes ∧
      ∀ v ∈ check_89febef5e369_20.verbs, e.measure v check_89febef5e369_20.subject = .yes) ∧
    review check_89febef5e369_20 {e with outcome := f} = ((review check_89febef5e369_20 e).1, f check_89febef5e369_20.subject) :=
  ⟨recorded_iff check_89febef5e369_20 e, outcome_independent check_89febef5e369_20 e f⟩
example : tests check_89febef5e369_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第二十二条（节选）　鼓励邻里互助养老和居家老年人互助服务。
工作措施与目标分列核对
-/
def check_89febef5e369_22 : Rule :=
  ⟨"", ["鼓励"], "邻里互助养老和居家老年人互助服务"⟩
theorem rule_89febef5e369_22 (e : Evidence) (f : String → Fact) :
    ((review check_89febef5e369_22 e).1 = .recorded ↔
      check_89febef5e369_22.verbs ≠ [] ∧ e.scope check_89febef5e369_22.context = .yes ∧
      e.sameSubject check_89febef5e369_22.subject = .yes ∧
      ∀ v ∈ check_89febef5e369_22.verbs, e.measure v check_89febef5e369_22.subject = .yes) ∧
    review check_89febef5e369_22 {e with outcome := f} = ((review check_89febef5e369_22 e).1, f check_89febef5e369_22.subject) :=
  ⟨recorded_iff check_89febef5e369_22 e, outcome_independent check_89febef5e369_22 e f⟩
example : tests check_89febef5e369_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第二十五条（节选）　鼓励、支持企业、个人和其他社会组织投资建设养老机构，提供养老服务。
两项措施逐项核对
-/
def check_89febef5e369_25 : Rule :=
  ⟨"", ["鼓励", "支持"], "企业、个人和其他社会组织投资建设养老机构，提供养老服务"⟩
theorem rule_89febef5e369_25 (e : Evidence) (f : String → Fact) :
    ((review check_89febef5e369_25 e).1 = .recorded ↔
      check_89febef5e369_25.verbs ≠ [] ∧ e.scope check_89febef5e369_25.context = .yes ∧
      e.sameSubject check_89febef5e369_25.subject = .yes ∧
      ∀ v ∈ check_89febef5e369_25.verbs, e.measure v check_89febef5e369_25.subject = .yes) ∧
    review check_89febef5e369_25 {e with outcome := f} = ((review check_89febef5e369_25 e).1, f check_89febef5e369_25.subject) :=
  ⟨recorded_iff check_89febef5e369_25 e, outcome_independent check_89febef5e369_25 e f⟩
example : tests check_89febef5e369_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第四十条（节选）　鼓励社会组织和个人以捐赠、捐助等方式支持养老服务发展。
工作措施与目标分列核对
-/
def check_89febef5e369_40 : Rule :=
  ⟨"", ["鼓励"], "社会组织和个人以捐赠、捐助等方式支持养老服务发展"⟩
theorem rule_89febef5e369_40 (e : Evidence) (f : String → Fact) :
    ((review check_89febef5e369_40 e).1 = .recorded ↔
      check_89febef5e369_40.verbs ≠ [] ∧ e.scope check_89febef5e369_40.context = .yes ∧
      e.sameSubject check_89febef5e369_40.subject = .yes ∧
      ∀ v ∈ check_89febef5e369_40.verbs, e.measure v check_89febef5e369_40.subject = .yes) ∧
    review check_89febef5e369_40 {e with outcome := f} = ((review check_89febef5e369_40 e).1, f check_89febef5e369_40.subject) :=
  ⟨recorded_iff check_89febef5e369_40 e, outcome_independent check_89febef5e369_40 e f⟩
example : tests check_89febef5e369_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二十七条（节选）　鼓励有条件的地区将农村公路建设与产业园区、乡村旅游等进行一体化建设和开发。
工作措施与目标分列核对
-/
def check_3fc55f51e8dd_27 : Rule :=
  ⟨"", ["鼓励"], "有条件的地区将农村公路建设与产业园区、乡村旅游等进行一体化建设和开发"⟩
theorem rule_3fc55f51e8dd_27 (e : Evidence) (f : String → Fact) :
    ((review check_3fc55f51e8dd_27 e).1 = .recorded ↔
      check_3fc55f51e8dd_27.verbs ≠ [] ∧ e.scope check_3fc55f51e8dd_27.context = .yes ∧
      e.sameSubject check_3fc55f51e8dd_27.subject = .yes ∧
      ∀ v ∈ check_3fc55f51e8dd_27.verbs, e.measure v check_3fc55f51e8dd_27.subject = .yes) ∧
    review check_3fc55f51e8dd_27 {e with outcome := f} = ((review check_3fc55f51e8dd_27 e).1, f check_3fc55f51e8dd_27.subject) :=
  ⟨recorded_iff check_3fc55f51e8dd_27 e, outcome_independent check_3fc55f51e8dd_27 e f⟩
example : tests check_3fc55f51e8dd_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三十条（节选）　鼓励农村客货运站（点）开展快递服务业务。
工作措施与目标分列核对
-/
def check_3fc55f51e8dd_30 : Rule :=
  ⟨"", ["鼓励"], "农村客货运站（点）开展快递服务业务"⟩
theorem rule_3fc55f51e8dd_30 (e : Evidence) (f : String → Fact) :
    ((review check_3fc55f51e8dd_30 e).1 = .recorded ↔
      check_3fc55f51e8dd_30.verbs ≠ [] ∧ e.scope check_3fc55f51e8dd_30.context = .yes ∧
      e.sameSubject check_3fc55f51e8dd_30.subject = .yes ∧
      ∀ v ∈ check_3fc55f51e8dd_30.verbs, e.measure v check_3fc55f51e8dd_30.subject = .yes) ∧
    review check_3fc55f51e8dd_30 {e with outcome := f} = ((review check_3fc55f51e8dd_30 e).1, f check_3fc55f51e8dd_30.subject) :=
  ⟨recorded_iff check_3fc55f51e8dd_30 e, outcome_independent check_3fc55f51e8dd_30 e f⟩
example : tests check_3fc55f51e8dd_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第十八条（节选）　人大常委会采取主动审查、依申请审查、移送审查、专项审查和联合审查等方式对规范性文件开展审查。
工作措施与目标分列核对
-/
def check_3643bcdc3a72_18 : Rule :=
  ⟨"人大常委会", ["采取"], "主动审查、依申请审查、移送审查、专项审查和联合审查等方式对规范性文件开展审查"⟩
theorem rule_3643bcdc3a72_18 (e : Evidence) (f : String → Fact) :
    ((review check_3643bcdc3a72_18 e).1 = .recorded ↔
      check_3643bcdc3a72_18.verbs ≠ [] ∧ e.scope check_3643bcdc3a72_18.context = .yes ∧
      e.sameSubject check_3643bcdc3a72_18.subject = .yes ∧
      ∀ v ∈ check_3643bcdc3a72_18.verbs, e.measure v check_3643bcdc3a72_18.subject = .yes) ∧
    review check_3643bcdc3a72_18 {e with outcome := f} = ((review check_3643bcdc3a72_18 e).1, f check_3643bcdc3a72_18.subject) :=
  ⟨recorded_iff check_3643bcdc3a72_18 e, outcome_independent check_3643bcdc3a72_18 e f⟩
example : tests check_3643bcdc3a72_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五十四条（节选）　鼓励和引导减少使用、积极回收塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品。
两项措施逐项核对
-/
def check_81eb94a0b204_54 : Rule :=
  ⟨"", ["鼓励", "引导"], "减少使用、积极回收塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品"⟩
theorem rule_81eb94a0b204_54 (e : Evidence) (f : String → Fact) :
    ((review check_81eb94a0b204_54 e).1 = .recorded ↔
      check_81eb94a0b204_54.verbs ≠ [] ∧ e.scope check_81eb94a0b204_54.context = .yes ∧
      e.sameSubject check_81eb94a0b204_54.subject = .yes ∧
      ∀ v ∈ check_81eb94a0b204_54.verbs, e.measure v check_81eb94a0b204_54.subject = .yes) ∧
    review check_81eb94a0b204_54 {e with outcome := f} = ((review check_81eb94a0b204_54 e).1, f check_81eb94a0b204_54.subject) :=
  ⟨recorded_iff check_81eb94a0b204_54 e, outcome_independent check_81eb94a0b204_54 e f⟩
example : tests check_81eb94a0b204_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第六条（节选）　自治区建立国土空间规划体系。
工作措施与目标分列核对
-/
def check_ff1f1d0a0ad6_6 : Rule :=
  ⟨"自治区", ["建立"], "国土空间规划体系"⟩
theorem rule_ff1f1d0a0ad6_6 (e : Evidence) (f : String → Fact) :
    ((review check_ff1f1d0a0ad6_6 e).1 = .recorded ↔
      check_ff1f1d0a0ad6_6.verbs ≠ [] ∧ e.scope check_ff1f1d0a0ad6_6.context = .yes ∧
      e.sameSubject check_ff1f1d0a0ad6_6.subject = .yes ∧
      ∀ v ∈ check_ff1f1d0a0ad6_6.verbs, e.measure v check_ff1f1d0a0ad6_6.subject = .yes) ∧
    review check_ff1f1d0a0ad6_6 {e with outcome := f} = ((review check_ff1f1d0a0ad6_6 e).1, f check_ff1f1d0a0ad6_6.subject) :=
  ⟨recorded_iff check_ff1f1d0a0ad6_6 e, outcome_independent check_ff1f1d0a0ad6_6 e f⟩
example : tests check_ff1f1d0a0ad6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第二十八条（节选）　自治区建立城乡统一的建设用地市场，保障集体经营性建设用地与国有建设用地同等入市。
工作措施与目标分列核对
-/
def check_ff1f1d0a0ad6_28 : Rule :=
  ⟨"自治区", ["建立"], "城乡统一的建设用地市场，保障集体经营性建设用地与国有建设用地同等入市"⟩
theorem rule_ff1f1d0a0ad6_28 (e : Evidence) (f : String → Fact) :
    ((review check_ff1f1d0a0ad6_28 e).1 = .recorded ↔
      check_ff1f1d0a0ad6_28.verbs ≠ [] ∧ e.scope check_ff1f1d0a0ad6_28.context = .yes ∧
      e.sameSubject check_ff1f1d0a0ad6_28.subject = .yes ∧
      ∀ v ∈ check_ff1f1d0a0ad6_28.verbs, e.measure v check_ff1f1d0a0ad6_28.subject = .yes) ∧
    review check_ff1f1d0a0ad6_28 {e with outcome := f} = ((review check_ff1f1d0a0ad6_28 e).1, f check_ff1f1d0a0ad6_28.subject) :=
  ⟨recorded_iff check_ff1f1d0a0ad6_28 e, outcome_independent check_ff1f1d0a0ad6_28 e f⟩
example : tests check_ff1f1d0a0ad6_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第六十条（节选）　自治区建立土地督察制度。
工作措施与目标分列核对
-/
def check_ff1f1d0a0ad6_60 : Rule :=
  ⟨"自治区", ["建立"], "土地督察制度"⟩
theorem rule_ff1f1d0a0ad6_60 (e : Evidence) (f : String → Fact) :
    ((review check_ff1f1d0a0ad6_60 e).1 = .recorded ↔
      check_ff1f1d0a0ad6_60.verbs ≠ [] ∧ e.scope check_ff1f1d0a0ad6_60.context = .yes ∧
      e.sameSubject check_ff1f1d0a0ad6_60.subject = .yes ∧
      ∀ v ∈ check_ff1f1d0a0ad6_60.verbs, e.measure v check_ff1f1d0a0ad6_60.subject = .yes) ∧
    review check_ff1f1d0a0ad6_60 {e with outcome := f} = ((review check_ff1f1d0a0ad6_60 e).1, f check_ff1f1d0a0ad6_60.subject) :=
  ⟨recorded_iff check_ff1f1d0a0ad6_60 e, outcome_independent check_ff1f1d0a0ad6_60 e f⟩
example : tests check_ff1f1d0a0ad6_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第九条（节选）　鼓励支持粮食仓储科技创新和推广应用，加强粮食仓储物流设施规模化、标准化和信息化建设，提高绿色科学储粮水平。
工作措施与目标分列核对
-/
def check_1fdda9137c3d_9 : Rule :=
  ⟨"", ["鼓励"], "支持粮食仓储科技创新和推广应用，加强粮食仓储物流设施规模化、标准化和信息化建设，提高绿色科学储粮水平"⟩
theorem rule_1fdda9137c3d_9 (e : Evidence) (f : String → Fact) :
    ((review check_1fdda9137c3d_9 e).1 = .recorded ↔
      check_1fdda9137c3d_9.verbs ≠ [] ∧ e.scope check_1fdda9137c3d_9.context = .yes ∧
      e.sameSubject check_1fdda9137c3d_9.subject = .yes ∧
      ∀ v ∈ check_1fdda9137c3d_9.verbs, e.measure v check_1fdda9137c3d_9.subject = .yes) ∧
    review check_1fdda9137c3d_9 {e with outcome := f} = ((review check_1fdda9137c3d_9 e).1, f check_1fdda9137c3d_9.subject) :=
  ⟨recorded_iff check_1fdda9137c3d_9 e, outcome_independent check_1fdda9137c3d_9 e f⟩
example : tests check_1fdda9137c3d_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四条（节选）　自治区建立健全奶产业发展协调机制，统筹推进奶产业高质量发展重大政策、重大项目实施，协调解决重大事项、重大问题，督促检查奶产业发展工作落实情况。
工作措施与目标分列核对
-/
def check_ebafe9aca48f_4 : Rule :=
  ⟨"自治区", ["建立"], "健全奶产业发展协调机制，统筹推进奶产业高质量发展重大政策、重大项目实施，协调解决重大事项、重大问题，督促检查奶产业发展工作落实情况"⟩
theorem rule_ebafe9aca48f_4 (e : Evidence) (f : String → Fact) :
    ((review check_ebafe9aca48f_4 e).1 = .recorded ↔
      check_ebafe9aca48f_4.verbs ≠ [] ∧ e.scope check_ebafe9aca48f_4.context = .yes ∧
      e.sameSubject check_ebafe9aca48f_4.subject = .yes ∧
      ∀ v ∈ check_ebafe9aca48f_4.verbs, e.measure v check_ebafe9aca48f_4.subject = .yes) ∧
    review check_ebafe9aca48f_4 {e with outcome := f} = ((review check_ebafe9aca48f_4 e).1, f check_ebafe9aca48f_4.subject) :=
  ⟨recorded_iff check_ebafe9aca48f_4 e, outcome_independent check_ebafe9aca48f_4 e f⟩
example : tests check_ebafe9aca48f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三十三条（节选）　鼓励和引导乳制品生产者在乳制品外包装上显著标注产地。
两项措施逐项核对
-/
def check_ebafe9aca48f_33 : Rule :=
  ⟨"", ["鼓励", "引导"], "乳制品生产者在乳制品外包装上显著标注产地"⟩
theorem rule_ebafe9aca48f_33 (e : Evidence) (f : String → Fact) :
    ((review check_ebafe9aca48f_33 e).1 = .recorded ↔
      check_ebafe9aca48f_33.verbs ≠ [] ∧ e.scope check_ebafe9aca48f_33.context = .yes ∧
      e.sameSubject check_ebafe9aca48f_33.subject = .yes ∧
      ∀ v ∈ check_ebafe9aca48f_33.verbs, e.measure v check_ebafe9aca48f_33.subject = .yes) ∧
    review check_ebafe9aca48f_33 {e with outcome := f} = ((review check_ebafe9aca48f_33 e).1, f check_ebafe9aca48f_33.subject) :=
  ⟨recorded_iff check_ebafe9aca48f_33 e, outcome_independent check_ebafe9aca48f_33 e f⟩
example : tests check_ebafe9aca48f_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三十四条（节选）　鼓励和支持乳制品生产经营者创新经营模式，拓宽乳制品销售渠道，依托电商平台开展网络营销，开设社区直供、专柜、体验店等经营实体，促进线上线下融合发展。
两项措施逐项核对
-/
def check_ebafe9aca48f_34 : Rule :=
  ⟨"", ["鼓励", "支持"], "乳制品生产经营者创新经营模式，拓宽乳制品销售渠道，依托电商平台开展网络营销，开设社区直供、专柜、体验店等经营实体，促进线上线下融合发展"⟩
theorem rule_ebafe9aca48f_34 (e : Evidence) (f : String → Fact) :
    ((review check_ebafe9aca48f_34 e).1 = .recorded ↔
      check_ebafe9aca48f_34.verbs ≠ [] ∧ e.scope check_ebafe9aca48f_34.context = .yes ∧
      e.sameSubject check_ebafe9aca48f_34.subject = .yes ∧
      ∀ v ∈ check_ebafe9aca48f_34.verbs, e.measure v check_ebafe9aca48f_34.subject = .yes) ∧
    review check_ebafe9aca48f_34 {e with outcome := f} = ((review check_ebafe9aca48f_34 e).1, f check_ebafe9aca48f_34.subject) :=
  ⟨recorded_iff check_ebafe9aca48f_34 e, outcome_independent check_ebafe9aca48f_34 e f⟩
example : tests check_ebafe9aca48f_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三十八条（节选）　鼓励科学利用盐碱地、农闲田等发展饲草生产，引导生产经营主体向区外拓展饲草种植空间。
工作措施与目标分列核对
-/
def check_ebafe9aca48f_38 : Rule :=
  ⟨"", ["鼓励"], "科学利用盐碱地、农闲田等发展饲草生产，引导生产经营主体向区外拓展饲草种植空间"⟩
theorem rule_ebafe9aca48f_38 (e : Evidence) (f : String → Fact) :
    ((review check_ebafe9aca48f_38 e).1 = .recorded ↔
      check_ebafe9aca48f_38.verbs ≠ [] ∧ e.scope check_ebafe9aca48f_38.context = .yes ∧
      e.sameSubject check_ebafe9aca48f_38.subject = .yes ∧
      ∀ v ∈ check_ebafe9aca48f_38.verbs, e.measure v check_ebafe9aca48f_38.subject = .yes) ∧
    review check_ebafe9aca48f_38 {e with outcome := f} = ((review check_ebafe9aca48f_38 e).1, f check_ebafe9aca48f_38.subject) :=
  ⟨recorded_iff check_ebafe9aca48f_38 e, outcome_independent check_ebafe9aca48f_38 e f⟩
example : tests check_ebafe9aca48f_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第四十二条（节选）　鼓励探索开展生鲜乳价格保险。
工作措施与目标分列核对
-/
def check_ebafe9aca48f_42 : Rule :=
  ⟨"", ["鼓励"], "探索开展生鲜乳价格保险"⟩
theorem rule_ebafe9aca48f_42 (e : Evidence) (f : String → Fact) :
    ((review check_ebafe9aca48f_42 e).1 = .recorded ↔
      check_ebafe9aca48f_42.verbs ≠ [] ∧ e.scope check_ebafe9aca48f_42.context = .yes ∧
      e.sameSubject check_ebafe9aca48f_42.subject = .yes ∧
      ∀ v ∈ check_ebafe9aca48f_42.verbs, e.measure v check_ebafe9aca48f_42.subject = .yes) ∧
    review check_ebafe9aca48f_42 {e with outcome := f} = ((review check_ebafe9aca48f_42 e).1, f check_ebafe9aca48f_42.subject) :=
  ⟨recorded_iff check_ebafe9aca48f_42 e, outcome_independent check_ebafe9aca48f_42 e f⟩
example : tests check_ebafe9aca48f_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第十条（节选）　鼓励发展妇女权益保障的公益事业。
工作措施与目标分列核对
-/
def check_16696bd43dac_10 : Rule :=
  ⟨"", ["鼓励"], "发展妇女权益保障的公益事业"⟩
theorem rule_16696bd43dac_10 (e : Evidence) (f : String → Fact) :
    ((review check_16696bd43dac_10 e).1 = .recorded ↔
      check_16696bd43dac_10.verbs ≠ [] ∧ e.scope check_16696bd43dac_10.context = .yes ∧
      e.sameSubject check_16696bd43dac_10.subject = .yes ∧
      ∀ v ∈ check_16696bd43dac_10.verbs, e.measure v check_16696bd43dac_10.subject = .yes) ∧
    review check_16696bd43dac_10 {e with outcome := f} = ((review check_16696bd43dac_10 e).1, f check_16696bd43dac_10.subject) :=
  ⟨recorded_iff check_16696bd43dac_10 e, outcome_independent check_16696bd43dac_10 e f⟩
example : tests check_16696bd43dac_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第三十六条（节选）　鼓励金融机构为经济困难的城乡妇女提供帮助和扶持。
工作措施与目标分列核对
-/
def check_16696bd43dac_36 : Rule :=
  ⟨"", ["鼓励"], "金融机构为经济困难的城乡妇女提供帮助和扶持"⟩
theorem rule_16696bd43dac_36 (e : Evidence) (f : String → Fact) :
    ((review check_16696bd43dac_36 e).1 = .recorded ↔
      check_16696bd43dac_36.verbs ≠ [] ∧ e.scope check_16696bd43dac_36.context = .yes ∧
      e.sameSubject check_16696bd43dac_36.subject = .yes ∧
      ∀ v ∈ check_16696bd43dac_36.verbs, e.measure v check_16696bd43dac_36.subject = .yes) ∧
    review check_16696bd43dac_36 {e with outcome := f} = ((review check_16696bd43dac_36 e).1, f check_16696bd43dac_36.subject) :=
  ⟨recorded_iff check_16696bd43dac_36 e, outcome_independent check_16696bd43dac_36 e f⟩
example : tests check_16696bd43dac_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二十三条（节选）　鼓励和支持农产品生产者生产绿色优质农产品，申请使用绿色食品、有机农产品、名特优新农产品和地理标志农产品等标志。
两项措施逐项核对
-/
def check_06422e514f3a_23 : Rule :=
  ⟨"", ["鼓励", "支持"], "农产品生产者生产绿色优质农产品，申请使用绿色食品、有机农产品、名特优新农产品和地理标志农产品等标志"⟩
theorem rule_06422e514f3a_23 (e : Evidence) (f : String → Fact) :
    ((review check_06422e514f3a_23 e).1 = .recorded ↔
      check_06422e514f3a_23.verbs ≠ [] ∧ e.scope check_06422e514f3a_23.context = .yes ∧
      e.sameSubject check_06422e514f3a_23.subject = .yes ∧
      ∀ v ∈ check_06422e514f3a_23.verbs, e.measure v check_06422e514f3a_23.subject = .yes) ∧
    review check_06422e514f3a_23 {e with outcome := f} = ((review check_06422e514f3a_23 e).1, f check_06422e514f3a_23.subject) :=
  ⟨recorded_iff check_06422e514f3a_23 e, outcome_independent check_06422e514f3a_23 e f⟩
example : tests check_06422e514f3a_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第二十四条（节选）　鼓励和扶持社会力量兴办残疾人福利企业，集中安排残疾人就业，并依法减免税费。
两项措施逐项核对
-/
def check_fba39083c630_24 : Rule :=
  ⟨"", ["鼓励", "扶持"], "社会力量兴办残疾人福利企业，集中安排残疾人就业，并依法减免税费"⟩
theorem rule_fba39083c630_24 (e : Evidence) (f : String → Fact) :
    ((review check_fba39083c630_24 e).1 = .recorded ↔
      check_fba39083c630_24.verbs ≠ [] ∧ e.scope check_fba39083c630_24.context = .yes ∧
      e.sameSubject check_fba39083c630_24.subject = .yes ∧
      ∀ v ∈ check_fba39083c630_24.verbs, e.measure v check_fba39083c630_24.subject = .yes) ∧
    review check_fba39083c630_24 {e with outcome := f} = ((review check_fba39083c630_24 e).1, f check_fba39083c630_24.subject) :=
  ⟨recorded_iff check_fba39083c630_24 e, outcome_independent check_fba39083c630_24 e f⟩
example : tests check_fba39083c630_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第四十八条（节选）　自治区建立促进节约用水的水价体系。
工作措施与目标分列核对
-/
def check_0422c44dafe8_48 : Rule :=
  ⟨"自治区", ["建立"], "促进节约用水的水价体系"⟩
theorem rule_0422c44dafe8_48 (e : Evidence) (f : String → Fact) :
    ((review check_0422c44dafe8_48 e).1 = .recorded ↔
      check_0422c44dafe8_48.verbs ≠ [] ∧ e.scope check_0422c44dafe8_48.context = .yes ∧
      e.sameSubject check_0422c44dafe8_48.subject = .yes ∧
      ∀ v ∈ check_0422c44dafe8_48.verbs, e.measure v check_0422c44dafe8_48.subject = .yes) ∧
    review check_0422c44dafe8_48 {e with outcome := f} = ((review check_0422c44dafe8_48 e).1, f check_0422c44dafe8_48.subject) :=
  ⟨recorded_iff check_0422c44dafe8_48 e, outcome_independent check_0422c44dafe8_48 e f⟩
example : tests check_0422c44dafe8_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第十六条（节选）　鼓励更新、替代低效锅炉、窑炉，改造主辅机不匹配、自动化程度和系统效率低的现有锅炉，采用新型干法水泥窑、节能型隧道窑等节能型工业窑炉。
工作措施与目标分列核对
-/
def check_cc38368cd389_16 : Rule :=
  ⟨"", ["鼓励"], "更新、替代低效锅炉、窑炉，改造主辅机不匹配、自动化程度和系统效率低的现有锅炉，采用新型干法水泥窑、节能型隧道窑等节能型工业窑炉"⟩
theorem rule_cc38368cd389_16 (e : Evidence) (f : String → Fact) :
    ((review check_cc38368cd389_16 e).1 = .recorded ↔
      check_cc38368cd389_16.verbs ≠ [] ∧ e.scope check_cc38368cd389_16.context = .yes ∧
      e.sameSubject check_cc38368cd389_16.subject = .yes ∧
      ∀ v ∈ check_cc38368cd389_16.verbs, e.measure v check_cc38368cd389_16.subject = .yes) ∧
    review check_cc38368cd389_16 {e with outcome := f} = ((review check_cc38368cd389_16 e).1, f check_cc38368cd389_16.subject) :=
  ⟨recorded_iff check_cc38368cd389_16 e, outcome_independent check_cc38368cd389_16 e f⟩
example : tests check_cc38368cd389_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四十三条（节选）　自治区推进能源价格改革，实行有利于节能的能源差别价格政策，逐步实行单位产品能耗超限额加价收费制度。
工作措施与目标分列核对
-/
def check_cc38368cd389_43 : Rule :=
  ⟨"自治区", ["推进"], "能源价格改革，实行有利于节能的能源差别价格政策，逐步实行单位产品能耗超限额加价收费制度"⟩
theorem rule_cc38368cd389_43 (e : Evidence) (f : String → Fact) :
    ((review check_cc38368cd389_43 e).1 = .recorded ↔
      check_cc38368cd389_43.verbs ≠ [] ∧ e.scope check_cc38368cd389_43.context = .yes ∧
      e.sameSubject check_cc38368cd389_43.subject = .yes ∧
      ∀ v ∈ check_cc38368cd389_43.verbs, e.measure v check_cc38368cd389_43.subject = .yes) ∧
    review check_cc38368cd389_43 {e with outcome := f} = ((review check_cc38368cd389_43 e).1, f check_cc38368cd389_43.subject) :=
  ⟨recorded_iff check_cc38368cd389_43 e, outcome_independent check_cc38368cd389_43 e f⟩
example : tests check_cc38368cd389_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第十二条（节选）　鼓励开发区创新选人用人机制，探索实行人员聘用制、竞争上岗制，支持开发区与行政事业单位之间人才按照有关规定有序流动。
工作措施与目标分列核对
-/
def check_85dc92405fb4_12 : Rule :=
  ⟨"", ["鼓励"], "开发区创新选人用人机制，探索实行人员聘用制、竞争上岗制，支持开发区与行政事业单位之间人才按照有关规定有序流动"⟩
theorem rule_85dc92405fb4_12 (e : Evidence) (f : String → Fact) :
    ((review check_85dc92405fb4_12 e).1 = .recorded ↔
      check_85dc92405fb4_12.verbs ≠ [] ∧ e.scope check_85dc92405fb4_12.context = .yes ∧
      e.sameSubject check_85dc92405fb4_12.subject = .yes ∧
      ∀ v ∈ check_85dc92405fb4_12.verbs, e.measure v check_85dc92405fb4_12.subject = .yes) ∧
    review check_85dc92405fb4_12 {e with outcome := f} = ((review check_85dc92405fb4_12 e).1, f check_85dc92405fb4_12.subject) :=
  ⟨recorded_iff check_85dc92405fb4_12 e, outcome_independent check_85dc92405fb4_12 e f⟩
example : tests check_85dc92405fb4_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二十八条（节选）　支持开发区之间跨区域流转招商引资项目，双方协商确定协同投入、指标核算、成本分担和收益分成等事项。
工作措施与目标分列核对
-/
def check_85dc92405fb4_28 : Rule :=
  ⟨"", ["支持"], "开发区之间跨区域流转招商引资项目，双方协商确定协同投入、指标核算、成本分担和收益分成等事项"⟩
theorem rule_85dc92405fb4_28 (e : Evidence) (f : String → Fact) :
    ((review check_85dc92405fb4_28 e).1 = .recorded ↔
      check_85dc92405fb4_28.verbs ≠ [] ∧ e.scope check_85dc92405fb4_28.context = .yes ∧
      e.sameSubject check_85dc92405fb4_28.subject = .yes ∧
      ∀ v ∈ check_85dc92405fb4_28.verbs, e.measure v check_85dc92405fb4_28.subject = .yes) ∧
    review check_85dc92405fb4_28 {e with outcome := f} = ((review check_85dc92405fb4_28 e).1, f check_85dc92405fb4_28.subject) :=
  ⟨recorded_iff check_85dc92405fb4_28 e, outcome_independent check_85dc92405fb4_28 e f⟩
example : tests check_85dc92405fb4_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第三十三条（节选）　支持开发区建设配套服务设施，发展生活性服务业，为开发区从业人员提供便利生活环境。
工作措施与目标分列核对
-/
def check_85dc92405fb4_33 : Rule :=
  ⟨"", ["支持"], "开发区建设配套服务设施，发展生活性服务业，为开发区从业人员提供便利生活环境"⟩
theorem rule_85dc92405fb4_33 (e : Evidence) (f : String → Fact) :
    ((review check_85dc92405fb4_33 e).1 = .recorded ↔
      check_85dc92405fb4_33.verbs ≠ [] ∧ e.scope check_85dc92405fb4_33.context = .yes ∧
      e.sameSubject check_85dc92405fb4_33.subject = .yes ∧
      ∀ v ∈ check_85dc92405fb4_33.verbs, e.measure v check_85dc92405fb4_33.subject = .yes) ∧
    review check_85dc92405fb4_33 {e with outcome := f} = ((review check_85dc92405fb4_33 e).1, f check_85dc92405fb4_33.subject) :=
  ⟨recorded_iff check_85dc92405fb4_33 e, outcome_independent check_85dc92405fb4_33 e f⟩
example : tests check_85dc92405fb4_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第十五条（节选）　鼓励优先为残疾人、未成年人、老年人等群体提供志愿服务。
工作措施与目标分列核对
-/
def check_2ee503995010_15 : Rule :=
  ⟨"", ["鼓励"], "优先为残疾人、未成年人、老年人等群体提供志愿服务"⟩
theorem rule_2ee503995010_15 (e : Evidence) (f : String → Fact) :
    ((review check_2ee503995010_15 e).1 = .recorded ↔
      check_2ee503995010_15.verbs ≠ [] ∧ e.scope check_2ee503995010_15.context = .yes ∧
      e.sameSubject check_2ee503995010_15.subject = .yes ∧
      ∀ v ∈ check_2ee503995010_15.verbs, e.measure v check_2ee503995010_15.subject = .yes) ∧
    review check_2ee503995010_15 {e with outcome := f} = ((review check_2ee503995010_15 e).1, f check_2ee503995010_15.subject) :=
  ⟨recorded_iff check_2ee503995010_15 e, outcome_independent check_2ee503995010_15 e f⟩
example : tests check_2ee503995010_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二十条（节选）　鼓励和支持国家机关、企业事业单位、人民团体、社会组织等成立志愿服务队伍开展专业志愿服务活动。
两项措施逐项核对
-/
def check_2ee503995010_20 : Rule :=
  ⟨"", ["鼓励", "支持"], "国家机关、企业事业单位、人民团体、社会组织等成立志愿服务队伍开展专业志愿服务活动"⟩
theorem rule_2ee503995010_20 (e : Evidence) (f : String → Fact) :
    ((review check_2ee503995010_20 e).1 = .recorded ↔
      check_2ee503995010_20.verbs ≠ [] ∧ e.scope check_2ee503995010_20.context = .yes ∧
      e.sameSubject check_2ee503995010_20.subject = .yes ∧
      ∀ v ∈ check_2ee503995010_20.verbs, e.measure v check_2ee503995010_20.subject = .yes) ∧
    review check_2ee503995010_20 {e with outcome := f} = ((review check_2ee503995010_20 e).1, f check_2ee503995010_20.subject) :=
  ⟨recorded_iff check_2ee503995010_20 e, outcome_independent check_2ee503995010_20 e f⟩
example : tests check_2ee503995010_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第三十一条（节选）　鼓励商业银行、会计师事务所、律师事务所等专业机构为志愿服务组织免费提供资金证明、审计、法律咨询等服务。
工作措施与目标分列核对
-/
def check_2ee503995010_31 : Rule :=
  ⟨"", ["鼓励"], "商业银行、会计师事务所、律师事务所等专业机构为志愿服务组织免费提供资金证明、审计、法律咨询等服务"⟩
theorem rule_2ee503995010_31 (e : Evidence) (f : String → Fact) :
    ((review check_2ee503995010_31 e).1 = .recorded ↔
      check_2ee503995010_31.verbs ≠ [] ∧ e.scope check_2ee503995010_31.context = .yes ∧
      e.sameSubject check_2ee503995010_31.subject = .yes ∧
      ∀ v ∈ check_2ee503995010_31.verbs, e.measure v check_2ee503995010_31.subject = .yes) ∧
    review check_2ee503995010_31 {e with outcome := f} = ((review check_2ee503995010_31 e).1, f check_2ee503995010_31.subject) :=
  ⟨recorded_iff check_2ee503995010_31 e, outcome_independent check_2ee503995010_31 e f⟩
example : tests check_2ee503995010_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第十五条（节选）　鼓励慈善组织加强专业化建设，支持慈善组织、专业服务机构、志愿服务组织以及社会工作者、志愿者加强协作，推动慈善与社会工作融合发展，提高慈善服务水平。
工作措施与目标分列核对
-/
def check_7d1cdf90eea6_15 : Rule :=
  ⟨"", ["鼓励"], "慈善组织加强专业化建设，支持慈善组织、专业服务机构、志愿服务组织以及社会工作者、志愿者加强协作，推动慈善与社会工作融合发展，提高慈善服务水平"⟩
theorem rule_7d1cdf90eea6_15 (e : Evidence) (f : String → Fact) :
    ((review check_7d1cdf90eea6_15 e).1 = .recorded ↔
      check_7d1cdf90eea6_15.verbs ≠ [] ∧ e.scope check_7d1cdf90eea6_15.context = .yes ∧
      e.sameSubject check_7d1cdf90eea6_15.subject = .yes ∧
      ∀ v ∈ check_7d1cdf90eea6_15.verbs, e.measure v check_7d1cdf90eea6_15.subject = .yes) ∧
    review check_7d1cdf90eea6_15 {e with outcome := f} = ((review check_7d1cdf90eea6_15 e).1, f check_7d1cdf90eea6_15.subject) :=
  ⟨recorded_iff check_7d1cdf90eea6_15 e, outcome_independent check_7d1cdf90eea6_15 e f⟩
example : tests check_7d1cdf90eea6_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第三十一条（节选）　鼓励有条件的地方设立社区慈善组织，加强社区志愿者队伍建设，发展社区慈善事业。
工作措施与目标分列核对
-/
def check_7d1cdf90eea6_31 : Rule :=
  ⟨"", ["鼓励"], "有条件的地方设立社区慈善组织，加强社区志愿者队伍建设，发展社区慈善事业"⟩
theorem rule_7d1cdf90eea6_31 (e : Evidence) (f : String → Fact) :
    ((review check_7d1cdf90eea6_31 e).1 = .recorded ↔
      check_7d1cdf90eea6_31.verbs ≠ [] ∧ e.scope check_7d1cdf90eea6_31.context = .yes ∧
      e.sameSubject check_7d1cdf90eea6_31.subject = .yes ∧
      ∀ v ∈ check_7d1cdf90eea6_31.verbs, e.measure v check_7d1cdf90eea6_31.subject = .yes) ∧
    review check_7d1cdf90eea6_31 {e with outcome := f} = ((review check_7d1cdf90eea6_31 e).1, f check_7d1cdf90eea6_31.subject) :=
  ⟨recorded_iff check_7d1cdf90eea6_31 e, outcome_independent check_7d1cdf90eea6_31 e f⟩
example : tests check_7d1cdf90eea6_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第三十二条（节选）　鼓励社区慈善组织充分发挥社区资源优势，利用社区公共空间等开发、实施符合居民需求的慈善项目。
工作措施与目标分列核对
-/
def check_7d1cdf90eea6_32 : Rule :=
  ⟨"", ["鼓励"], "社区慈善组织充分发挥社区资源优势，利用社区公共空间等开发、实施符合居民需求的慈善项目"⟩
theorem rule_7d1cdf90eea6_32 (e : Evidence) (f : String → Fact) :
    ((review check_7d1cdf90eea6_32 e).1 = .recorded ↔
      check_7d1cdf90eea6_32.verbs ≠ [] ∧ e.scope check_7d1cdf90eea6_32.context = .yes ∧
      e.sameSubject check_7d1cdf90eea6_32.subject = .yes ∧
      ∀ v ∈ check_7d1cdf90eea6_32.verbs, e.measure v check_7d1cdf90eea6_32.subject = .yes) ∧
    review check_7d1cdf90eea6_32 {e with outcome := f} = ((review check_7d1cdf90eea6_32 e).1, f check_7d1cdf90eea6_32.subject) :=
  ⟨recorded_iff check_7d1cdf90eea6_32 e, outcome_independent check_7d1cdf90eea6_32 e f⟩
example : tests check_7d1cdf90eea6_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四十五条（节选）　自治区支持慈善信托发展。
工作措施与目标分列核对
-/
def check_7d1cdf90eea6_45 : Rule :=
  ⟨"自治区", ["支持"], "慈善信托发展"⟩
theorem rule_7d1cdf90eea6_45 (e : Evidence) (f : String → Fact) :
    ((review check_7d1cdf90eea6_45 e).1 = .recorded ↔
      check_7d1cdf90eea6_45.verbs ≠ [] ∧ e.scope check_7d1cdf90eea6_45.context = .yes ∧
      e.sameSubject check_7d1cdf90eea6_45.subject = .yes ∧
      ∀ v ∈ check_7d1cdf90eea6_45.verbs, e.measure v check_7d1cdf90eea6_45.subject = .yes) ∧
    review check_7d1cdf90eea6_45 {e with outcome := f} = ((review check_7d1cdf90eea6_45 e).1, f check_7d1cdf90eea6_45.subject) :=
  ⟨recorded_iff check_7d1cdf90eea6_45 e, outcome_independent check_7d1cdf90eea6_45 e f⟩
example : tests check_7d1cdf90eea6_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四十九条（节选）　鼓励和支持金融、审计、评估、鉴定、公证、法律服务等机构为捐赠人、慈善组织、慈善信托等提供专业服务，并减免相关服务费用。
两项措施逐项核对
-/
def check_7d1cdf90eea6_49 : Rule :=
  ⟨"", ["鼓励", "支持"], "金融、审计、评估、鉴定、公证、法律服务等机构为捐赠人、慈善组织、慈善信托等提供专业服务，并减免相关服务费用"⟩
theorem rule_7d1cdf90eea6_49 (e : Evidence) (f : String → Fact) :
    ((review check_7d1cdf90eea6_49 e).1 = .recorded ↔
      check_7d1cdf90eea6_49.verbs ≠ [] ∧ e.scope check_7d1cdf90eea6_49.context = .yes ∧
      e.sameSubject check_7d1cdf90eea6_49.subject = .yes ∧
      ∀ v ∈ check_7d1cdf90eea6_49.verbs, e.measure v check_7d1cdf90eea6_49.subject = .yes) ∧
    review check_7d1cdf90eea6_49 {e with outcome := f} = ((review check_7d1cdf90eea6_49 e).1, f check_7d1cdf90eea6_49.subject) :=
  ⟨recorded_iff check_7d1cdf90eea6_49 e, outcome_independent check_7d1cdf90eea6_49 e f⟩
example : tests check_7d1cdf90eea6_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第五十一条（节选）　鼓励慈善组织建立慈善捐赠回馈机制，对参与慈善捐赠和慈善公益活动贡献突出的单位和个人，在其单位职工、个人及其家庭成员发生特殊困难时优先给予慈善帮扶。
工作措施与目标分列核对
-/
def check_7d1cdf90eea6_51 : Rule :=
  ⟨"", ["鼓励"], "慈善组织建立慈善捐赠回馈机制，对参与慈善捐赠和慈善公益活动贡献突出的单位和个人，在其单位职工、个人及其家庭成员发生特殊困难时优先给予慈善帮扶"⟩
theorem rule_7d1cdf90eea6_51 (e : Evidence) (f : String → Fact) :
    ((review check_7d1cdf90eea6_51 e).1 = .recorded ↔
      check_7d1cdf90eea6_51.verbs ≠ [] ∧ e.scope check_7d1cdf90eea6_51.context = .yes ∧
      e.sameSubject check_7d1cdf90eea6_51.subject = .yes ∧
      ∀ v ∈ check_7d1cdf90eea6_51.verbs, e.measure v check_7d1cdf90eea6_51.subject = .yes) ∧
    review check_7d1cdf90eea6_51 {e with outcome := f} = ((review check_7d1cdf90eea6_51 e).1, f check_7d1cdf90eea6_51.subject) :=
  ⟨recorded_iff check_7d1cdf90eea6_51 e, outcome_independent check_7d1cdf90eea6_51 e f⟩
example : tests check_7d1cdf90eea6_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三十三条（节选）　鼓励采取多种形式向受灾地区捐助。
工作措施与目标分列核对
-/
def check_d4cfe08f06ad_33 : Rule :=
  ⟨"", ["鼓励"], "采取多种形式向受灾地区捐助"⟩
theorem rule_d4cfe08f06ad_33 (e : Evidence) (f : String → Fact) :
    ((review check_d4cfe08f06ad_33 e).1 = .recorded ↔
      check_d4cfe08f06ad_33.verbs ≠ [] ∧ e.scope check_d4cfe08f06ad_33.context = .yes ∧
      e.sameSubject check_d4cfe08f06ad_33.subject = .yes ∧
      ∀ v ∈ check_d4cfe08f06ad_33.verbs, e.measure v check_d4cfe08f06ad_33.subject = .yes) ∧
    review check_d4cfe08f06ad_33 {e with outcome := f} = ((review check_d4cfe08f06ad_33 e).1, f check_d4cfe08f06ad_33.subject) :=
  ⟨recorded_iff check_d4cfe08f06ad_33 e, outcome_independent check_d4cfe08f06ad_33 e f⟩
example : tests check_d4cfe08f06ad_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三十条（节选）　鼓励和引导企业利用数据资源，开发数据产品和服务，开展数据交易。
两项措施逐项核对
-/
def check_a517d136b85e_30 : Rule :=
  ⟨"", ["鼓励", "引导"], "企业利用数据资源，开发数据产品和服务，开展数据交易"⟩
theorem rule_a517d136b85e_30 (e : Evidence) (f : String → Fact) :
    ((review check_a517d136b85e_30 e).1 = .recorded ↔
      check_a517d136b85e_30.verbs ≠ [] ∧ e.scope check_a517d136b85e_30.context = .yes ∧
      e.sameSubject check_a517d136b85e_30.subject = .yes ∧
      ∀ v ∈ check_a517d136b85e_30.verbs, e.measure v check_a517d136b85e_30.subject = .yes) ∧
    review check_a517d136b85e_30 {e with outcome := f} = ((review check_a517d136b85e_30 e).1, f check_a517d136b85e_30.subject) :=
  ⟨recorded_iff check_a517d136b85e_30 e, outcome_independent check_a517d136b85e_30 e f⟩
example : tests check_a517d136b85e_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第五十三条（节选）　自治区建立数据流通安全治理制度，健全数据流通安全治理规则。
工作措施与目标分列核对
-/
def check_a517d136b85e_53 : Rule :=
  ⟨"自治区", ["建立"], "数据流通安全治理制度，健全数据流通安全治理规则"⟩
theorem rule_a517d136b85e_53 (e : Evidence) (f : String → Fact) :
    ((review check_a517d136b85e_53 e).1 = .recorded ↔
      check_a517d136b85e_53.verbs ≠ [] ∧ e.scope check_a517d136b85e_53.context = .yes ∧
      e.sameSubject check_a517d136b85e_53.subject = .yes ∧
      ∀ v ∈ check_a517d136b85e_53.verbs, e.measure v check_a517d136b85e_53.subject = .yes) ∧
    review check_a517d136b85e_53 {e with outcome := f} = ((review check_a517d136b85e_53 e).1, f check_a517d136b85e_53.subject) :=
  ⟨recorded_iff check_a517d136b85e_53 e, outcome_independent check_a517d136b85e_53 e f⟩
example : tests check_a517d136b85e_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第四条（节选）　自治区建立健全促进枸杞产业发展协调机制，统筹推进枸杞产业发展重大政策、重大项目实施，协调跨区域跨部门重大事项、重大问题，督促检查枸杞产业发展工作落实情况。
工作措施与目标分列核对
-/
def check_acb9fa39af93_4 : Rule :=
  ⟨"自治区", ["建立"], "健全促进枸杞产业发展协调机制，统筹推进枸杞产业发展重大政策、重大项目实施，协调跨区域跨部门重大事项、重大问题，督促检查枸杞产业发展工作落实情况"⟩
theorem rule_acb9fa39af93_4 (e : Evidence) (f : String → Fact) :
    ((review check_acb9fa39af93_4 e).1 = .recorded ↔
      check_acb9fa39af93_4.verbs ≠ [] ∧ e.scope check_acb9fa39af93_4.context = .yes ∧
      e.sameSubject check_acb9fa39af93_4.subject = .yes ∧
      ∀ v ∈ check_acb9fa39af93_4.verbs, e.measure v check_acb9fa39af93_4.subject = .yes) ∧
    review check_acb9fa39af93_4 {e with outcome := f} = ((review check_acb9fa39af93_4 e).1, f check_acb9fa39af93_4.subject) :=
  ⟨recorded_iff check_acb9fa39af93_4 e, outcome_independent check_acb9fa39af93_4 e f⟩
example : tests check_acb9fa39af93_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第十条（节选）　鼓励社会资本参与枸杞产业发展，引导金融机构加大对枸杞产业项目支持。
工作措施与目标分列核对
-/
def check_acb9fa39af93_10 : Rule :=
  ⟨"", ["鼓励"], "社会资本参与枸杞产业发展，引导金融机构加大对枸杞产业项目支持"⟩
theorem rule_acb9fa39af93_10 (e : Evidence) (f : String → Fact) :
    ((review check_acb9fa39af93_10 e).1 = .recorded ↔
      check_acb9fa39af93_10.verbs ≠ [] ∧ e.scope check_acb9fa39af93_10.context = .yes ∧
      e.sameSubject check_acb9fa39af93_10.subject = .yes ∧
      ∀ v ∈ check_acb9fa39af93_10.verbs, e.measure v check_acb9fa39af93_10.subject = .yes) ∧
    review check_acb9fa39af93_10 {e with outcome := f} = ((review check_acb9fa39af93_10 e).1, f check_acb9fa39af93_10.subject) :=
  ⟨recorded_iff check_acb9fa39af93_10 e, outcome_independent check_acb9fa39af93_10 e f⟩
example : tests check_acb9fa39af93_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第三十三条（节选）　支持档案馆加强与其他省、区（市）档案馆开展馆际交流，推进档案利用服务合作，建立服务联动机制，提高档案利用服务便利化水平。
工作措施与目标分列核对
-/
def check_ebb54f093d10_33 : Rule :=
  ⟨"", ["支持"], "档案馆加强与其他省、区（市）档案馆开展馆际交流，推进档案利用服务合作，建立服务联动机制，提高档案利用服务便利化水平"⟩
theorem rule_ebb54f093d10_33 (e : Evidence) (f : String → Fact) :
    ((review check_ebb54f093d10_33 e).1 = .recorded ↔
      check_ebb54f093d10_33.verbs ≠ [] ∧ e.scope check_ebb54f093d10_33.context = .yes ∧
      e.sameSubject check_ebb54f093d10_33.subject = .yes ∧
      ∀ v ∈ check_ebb54f093d10_33.verbs, e.measure v check_ebb54f093d10_33.subject = .yes) ∧
    review check_ebb54f093d10_33 {e with outcome := f} = ((review check_ebb54f093d10_33 e).1, f check_ebb54f093d10_33.subject) :=
  ⟨recorded_iff check_ebb54f093d10_33 e, outcome_independent check_ebb54f093d10_33 e f⟩
example : tests check_ebb54f093d10_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第四十条（节选）　自治区建立健全地方民族法规政策审核评估机制，以铸牢中华民族共同体意识作为衡量标准，确保国家法制统一，促进民族团结进步。
工作措施与目标分列核对
-/
def check_486237c3273b_40 : Rule :=
  ⟨"自治区", ["建立"], "健全地方民族法规政策审核评估机制，以铸牢中华民族共同体意识作为衡量标准，确保国家法制统一，促进民族团结进步"⟩
theorem rule_486237c3273b_40 (e : Evidence) (f : String → Fact) :
    ((review check_486237c3273b_40 e).1 = .recorded ↔
      check_486237c3273b_40.verbs ≠ [] ∧ e.scope check_486237c3273b_40.context = .yes ∧
      e.sameSubject check_486237c3273b_40.subject = .yes ∧
      ∀ v ∈ check_486237c3273b_40.verbs, e.measure v check_486237c3273b_40.subject = .yes) ∧
    review check_486237c3273b_40 {e with outcome := f} = ((review check_486237c3273b_40 e).1, f check_486237c3273b_40.subject) :=
  ⟨recorded_iff check_486237c3273b_40 e, outcome_independent check_486237c3273b_40 e f⟩
example : tests check_486237c3273b_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第八条（节选）　自治区加强民营经济组织经营者队伍建设，培育和弘扬企业家精神，引导民营经济组织参与黄河流域生态保护和高质量发展先行区、铸牢中华民族共同体意识示范区建设，支持民营经济组织在建设现代化产业体系、推进中华民族共同体建设等方面积极发挥作用。
工作措施与目标分列核对
-/
def check_dd13725a4479_8 : Rule :=
  ⟨"自治区", ["加强"], "民营经济组织经营者队伍建设，培育和弘扬企业家精神，引导民营经济组织参与黄河流域生态保护和高质量发展先行区、铸牢中华民族共同体意识示范区建设，支持民营经济组织在建设现代化产业体系、推进中华民族共同体建设等方面积极发挥作用"⟩
theorem rule_dd13725a4479_8 (e : Evidence) (f : String → Fact) :
    ((review check_dd13725a4479_8 e).1 = .recorded ↔
      check_dd13725a4479_8.verbs ≠ [] ∧ e.scope check_dd13725a4479_8.context = .yes ∧
      e.sameSubject check_dd13725a4479_8.subject = .yes ∧
      ∀ v ∈ check_dd13725a4479_8.verbs, e.measure v check_dd13725a4479_8.subject = .yes) ∧
    review check_dd13725a4479_8 {e with outcome := f} = ((review check_dd13725a4479_8 e).1, f check_dd13725a4479_8.subject) :=
  ⟨recorded_iff check_dd13725a4479_8 e, outcome_independent check_dd13725a4479_8 e f⟩
example : tests check_dd13725a4479_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第十五条（节选）　自治区保障各类经济组织平等参与公共资源交易。
工作措施与目标分列核对
-/
def check_dd13725a4479_15 : Rule :=
  ⟨"自治区", ["保障"], "各类经济组织平等参与公共资源交易"⟩
theorem rule_dd13725a4479_15 (e : Evidence) (f : String → Fact) :
    ((review check_dd13725a4479_15 e).1 = .recorded ↔
      check_dd13725a4479_15.verbs ≠ [] ∧ e.scope check_dd13725a4479_15.context = .yes ∧
      e.sameSubject check_dd13725a4479_15.subject = .yes ∧
      ∀ v ∈ check_dd13725a4479_15.verbs, e.measure v check_dd13725a4479_15.subject = .yes) ∧
    review check_dd13725a4479_15 {e with outcome := f} = ((review check_dd13725a4479_15 e).1, f check_dd13725a4479_15.subject) :=
  ⟨recorded_iff check_dd13725a4479_15 e, outcome_independent check_dd13725a4479_15 e f⟩
example : tests check_dd13725a4479_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第十八条（节选）　支持征信机构为民营经济组织融资提供多元化征信产品和服务，满足民营经济组织灵活用款和信用需求。
工作措施与目标分列核对
-/
def check_dd13725a4479_18 : Rule :=
  ⟨"", ["支持"], "征信机构为民营经济组织融资提供多元化征信产品和服务，满足民营经济组织灵活用款和信用需求"⟩
theorem rule_dd13725a4479_18 (e : Evidence) (f : String → Fact) :
    ((review check_dd13725a4479_18 e).1 = .recorded ↔
      check_dd13725a4479_18.verbs ≠ [] ∧ e.scope check_dd13725a4479_18.context = .yes ∧
      e.sameSubject check_dd13725a4479_18.subject = .yes ∧
      ∀ v ∈ check_dd13725a4479_18.verbs, e.measure v check_dd13725a4479_18.subject = .yes) ∧
    review check_dd13725a4479_18 {e with outcome := f} = ((review check_dd13725a4479_18 e).1, f check_dd13725a4479_18.subject) :=
  ⟨recorded_iff check_dd13725a4479_18 e, outcome_independent check_dd13725a4479_18 e f⟩
example : tests check_dd13725a4479_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门应当加强水资源和电力等能源供应，提升保障能力，平等保障各类经济组织的用水用能需求。
工作措施与目标分列核对
-/
def check_dd13725a4479_23 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当", ["加强"], "水资源和电力等能源供应，提升保障能力，平等保障各类经济组织的用水用能需求"⟩
theorem rule_dd13725a4479_23 (e : Evidence) (f : String → Fact) :
    ((review check_dd13725a4479_23 e).1 = .recorded ↔
      check_dd13725a4479_23.verbs ≠ [] ∧ e.scope check_dd13725a4479_23.context = .yes ∧
      e.sameSubject check_dd13725a4479_23.subject = .yes ∧
      ∀ v ∈ check_dd13725a4479_23.verbs, e.measure v check_dd13725a4479_23.subject = .yes) ∧
    review check_dd13725a4479_23 {e with outcome := f} = ((review check_dd13725a4479_23 e).1, f check_dd13725a4479_23.subject) :=
  ⟨recorded_iff check_dd13725a4479_23 e, outcome_independent check_dd13725a4479_23 e f⟩
example : tests check_dd13725a4479_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第二十七条（节选）　自治区支持民营经济组织围绕国家产业结构调整指导目录中鼓励类领域和自治区重点产业发展方向，投资建设产业项目。
工作措施与目标分列核对
-/
def check_dd13725a4479_27 : Rule :=
  ⟨"自治区", ["支持"], "民营经济组织围绕国家产业结构调整指导目录中鼓励类领域和自治区重点产业发展方向，投资建设产业项目"⟩
theorem rule_dd13725a4479_27 (e : Evidence) (f : String → Fact) :
    ((review check_dd13725a4479_27 e).1 = .recorded ↔
      check_dd13725a4479_27.verbs ≠ [] ∧ e.scope check_dd13725a4479_27.context = .yes ∧
      e.sameSubject check_dd13725a4479_27.subject = .yes ∧
      ∀ v ∈ check_dd13725a4479_27.verbs, e.measure v check_dd13725a4479_27.subject = .yes) ∧
    review check_dd13725a4479_27 {e with outcome := f} = ((review check_dd13725a4479_27 e).1, f check_dd13725a4479_27.subject) :=
  ⟨recorded_iff check_dd13725a4479_27 e, outcome_independent check_dd13725a4479_27 e f⟩
example : tests check_dd13725a4479_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第三十一条（节选）　自治区推动以企业为主导的产学研用融合创新，支持民营经济组织与各类创新主体合作建立研发机构、组建创新联合体，开展协同创新。
工作措施与目标分列核对
-/
def check_dd13725a4479_31 : Rule :=
  ⟨"自治区", ["推动"], "以企业为主导的产学研用融合创新，支持民营经济组织与各类创新主体合作建立研发机构、组建创新联合体，开展协同创新"⟩
theorem rule_dd13725a4479_31 (e : Evidence) (f : String → Fact) :
    ((review check_dd13725a4479_31 e).1 = .recorded ↔
      check_dd13725a4479_31.verbs ≠ [] ∧ e.scope check_dd13725a4479_31.context = .yes ∧
      e.sameSubject check_dd13725a4479_31.subject = .yes ∧
      ∀ v ∈ check_dd13725a4479_31.verbs, e.measure v check_dd13725a4479_31.subject = .yes) ∧
    review check_dd13725a4479_31 {e with outcome := f} = ((review check_dd13725a4479_31 e).1, f check_dd13725a4479_31.subject) :=
  ⟨recorded_iff check_dd13725a4479_31 e, outcome_independent check_dd13725a4479_31 e f⟩
example : tests check_dd13725a4479_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第八条（节选）　鼓励、支持水污染防治、再生水利用、水生态修复等方面的科学技术研究和先进适用技术、工艺、设备和材料的推广应用。
两项措施逐项核对
-/
def check_5481e0afd7a1_8 : Rule :=
  ⟨"", ["鼓励", "支持"], "水污染防治、再生水利用、水生态修复等方面的科学技术研究和先进适用技术、工艺、设备和材料的推广应用"⟩
theorem rule_5481e0afd7a1_8 (e : Evidence) (f : String → Fact) :
    ((review check_5481e0afd7a1_8 e).1 = .recorded ↔
      check_5481e0afd7a1_8.verbs ≠ [] ∧ e.scope check_5481e0afd7a1_8.context = .yes ∧
      e.sameSubject check_5481e0afd7a1_8.subject = .yes ∧
      ∀ v ∈ check_5481e0afd7a1_8.verbs, e.measure v check_5481e0afd7a1_8.subject = .yes) ∧
    review check_5481e0afd7a1_8 {e with outcome := f} = ((review check_5481e0afd7a1_8 e).1, f check_5481e0afd7a1_8.subject) :=
  ⟨recorded_iff check_5481e0afd7a1_8 e, outcome_independent check_5481e0afd7a1_8 e f⟩
example : tests check_5481e0afd7a1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第九条（节选）　自治区建立河长湖长制会议、信息共享、工作督查等制度，统筹协调解决河湖管理保护重大问题，定期通报河湖管理保护情况。
工作措施与目标分列核对
-/
def check_2bc87f90eaa3_9 : Rule :=
  ⟨"自治区", ["建立"], "河长湖长制会议、信息共享、工作督查等制度，统筹协调解决河湖管理保护重大问题，定期通报河湖管理保护情况"⟩
theorem rule_2bc87f90eaa3_9 (e : Evidence) (f : String → Fact) :
    ((review check_2bc87f90eaa3_9 e).1 = .recorded ↔
      check_2bc87f90eaa3_9.verbs ≠ [] ∧ e.scope check_2bc87f90eaa3_9.context = .yes ∧
      e.sameSubject check_2bc87f90eaa3_9.subject = .yes ∧
      ∀ v ∈ check_2bc87f90eaa3_9.verbs, e.measure v check_2bc87f90eaa3_9.subject = .yes) ∧
    review check_2bc87f90eaa3_9 {e with outcome := f} = ((review check_2bc87f90eaa3_9 e).1, f check_2bc87f90eaa3_9.subject) :=
  ⟨recorded_iff check_2bc87f90eaa3_9 e, outcome_independent check_2bc87f90eaa3_9 e f⟩
example : tests check_2bc87f90eaa3_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第十一条（节选）　自治区实行水资源开发利用控制、用水效率控制、水功能区限制纳污控制制度，加强水资源的管理保护。
工作措施与目标分列核对
-/
def check_2bc87f90eaa3_11 : Rule :=
  ⟨"自治区", ["实行"], "水资源开发利用控制、用水效率控制、水功能区限制纳污控制制度，加强水资源的管理保护"⟩
theorem rule_2bc87f90eaa3_11 (e : Evidence) (f : String → Fact) :
    ((review check_2bc87f90eaa3_11 e).1 = .recorded ↔
      check_2bc87f90eaa3_11.verbs ≠ [] ∧ e.scope check_2bc87f90eaa3_11.context = .yes ∧
      e.sameSubject check_2bc87f90eaa3_11.subject = .yes ∧
      ∀ v ∈ check_2bc87f90eaa3_11.verbs, e.measure v check_2bc87f90eaa3_11.subject = .yes) ∧
    review check_2bc87f90eaa3_11 {e with outcome := f} = ((review check_2bc87f90eaa3_11 e).1, f check_2bc87f90eaa3_11.subject) :=
  ⟨recorded_iff check_2bc87f90eaa3_11 e, outcome_independent check_2bc87f90eaa3_11 e f⟩
example : tests check_2bc87f90eaa3_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第十八条（节选）　自治区实行河流跨行政区域断面交接制度。
工作措施与目标分列核对
-/
def check_2bc87f90eaa3_18 : Rule :=
  ⟨"自治区", ["实行"], "河流跨行政区域断面交接制度"⟩
theorem rule_2bc87f90eaa3_18 (e : Evidence) (f : String → Fact) :
    ((review check_2bc87f90eaa3_18 e).1 = .recorded ↔
      check_2bc87f90eaa3_18.verbs ≠ [] ∧ e.scope check_2bc87f90eaa3_18.context = .yes ∧
      e.sameSubject check_2bc87f90eaa3_18.subject = .yes ∧
      ∀ v ∈ check_2bc87f90eaa3_18.verbs, e.measure v check_2bc87f90eaa3_18.subject = .yes) ∧
    review check_2bc87f90eaa3_18 {e with outcome := f} = ((review check_2bc87f90eaa3_18 e).1, f check_2bc87f90eaa3_18.subject) :=
  ⟨recorded_iff check_2bc87f90eaa3_18 e, outcome_independent check_2bc87f90eaa3_18 e f⟩
example : tests check_2bc87f90eaa3_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第七条（节选）　自治区实行清真食品准营制度。
工作措施与目标分列核对
-/
def check_90ce0cc03161_7 : Rule :=
  ⟨"自治区", ["实行"], "清真食品准营制度"⟩
theorem rule_90ce0cc03161_7 (e : Evidence) (f : String → Fact) :
    ((review check_90ce0cc03161_7 e).1 = .recorded ↔
      check_90ce0cc03161_7.verbs ≠ [] ∧ e.scope check_90ce0cc03161_7.context = .yes ∧
      e.sameSubject check_90ce0cc03161_7.subject = .yes ∧
      ∀ v ∈ check_90ce0cc03161_7.verbs, e.measure v check_90ce0cc03161_7.subject = .yes) ∧
    review check_90ce0cc03161_7 {e with outcome := f} = ((review check_90ce0cc03161_7 e).1, f check_90ce0cc03161_7.subject) :=
  ⟨recorded_iff check_90ce0cc03161_7 e, outcome_independent check_90ce0cc03161_7 e f⟩
example : tests check_90ce0cc03161_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第七条（节选）　鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保、智能的燃气新技术、新工艺、新材料和新产品，加强信息技术在燃气工作中的应用，发展智慧燃气。
两项措施逐项核对
-/
def check_31dd8a21a374_7 : Rule :=
  ⟨"", ["鼓励", "支持"], "燃气科学技术研究，推广使用安全、节能、高效、环保、智能的燃气新技术、新工艺、新材料和新产品，加强信息技术在燃气工作中的应用，发展智慧燃气"⟩
theorem rule_31dd8a21a374_7 (e : Evidence) (f : String → Fact) :
    ((review check_31dd8a21a374_7 e).1 = .recorded ↔
      check_31dd8a21a374_7.verbs ≠ [] ∧ e.scope check_31dd8a21a374_7.context = .yes ∧
      e.sameSubject check_31dd8a21a374_7.subject = .yes ∧
      ∀ v ∈ check_31dd8a21a374_7.verbs, e.measure v check_31dd8a21a374_7.subject = .yes) ∧
    review check_31dd8a21a374_7 {e with outcome := f} = ((review check_31dd8a21a374_7 e).1, f check_31dd8a21a374_7.subject) :=
  ⟨recorded_iff check_31dd8a21a374_7 e, outcome_independent check_31dd8a21a374_7 e f⟩
example : tests check_31dd8a21a374_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第十九条（节选）　自治区实行气瓶全过程管理和追溯制度。
工作措施与目标分列核对
-/
def check_31dd8a21a374_19 : Rule :=
  ⟨"自治区", ["实行"], "气瓶全过程管理和追溯制度"⟩
theorem rule_31dd8a21a374_19 (e : Evidence) (f : String → Fact) :
    ((review check_31dd8a21a374_19 e).1 = .recorded ↔
      check_31dd8a21a374_19.verbs ≠ [] ∧ e.scope check_31dd8a21a374_19.context = .yes ∧
      e.sameSubject check_31dd8a21a374_19.subject = .yes ∧
      ∀ v ∈ check_31dd8a21a374_19.verbs, e.measure v check_31dd8a21a374_19.subject = .yes) ∧
    review check_31dd8a21a374_19 {e with outcome := f} = ((review check_31dd8a21a374_19 e).1, f check_31dd8a21a374_19.subject) :=
  ⟨recorded_iff check_31dd8a21a374_19 e, outcome_independent check_31dd8a21a374_19 e f⟩
example : tests check_31dd8a21a374_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四十五条（节选）　鼓励和支持燃气经营企业、燃气用户投保相关责任保险。
两项措施逐项核对
-/
def check_31dd8a21a374_45 : Rule :=
  ⟨"", ["鼓励", "支持"], "燃气经营企业、燃气用户投保相关责任保险"⟩
theorem rule_31dd8a21a374_45 (e : Evidence) (f : String → Fact) :
    ((review check_31dd8a21a374_45 e).1 = .recorded ↔
      check_31dd8a21a374_45.verbs ≠ [] ∧ e.scope check_31dd8a21a374_45.context = .yes ∧
      e.sameSubject check_31dd8a21a374_45.subject = .yes ∧
      ∀ v ∈ check_31dd8a21a374_45.verbs, e.measure v check_31dd8a21a374_45.subject = .yes) ∧
    review check_31dd8a21a374_45 {e with outcome := f} = ((review check_31dd8a21a374_45 e).1, f check_31dd8a21a374_45.subject) :=
  ⟨recorded_iff check_31dd8a21a374_45 e, outcome_independent check_31dd8a21a374_45 e f⟩
example : tests check_31dd8a21a374_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第十二条（节选）　各级人民政府应当加强公共卫生设施建设，将公共卫生设施建设纳入本级国土空间规划、环境卫生专项规划等。
工作措施与目标分列核对
-/
def check_7927c0488fde_12 : Rule :=
  ⟨"各级人民政府应当", ["加强"], "公共卫生设施建设，将公共卫生设施建设纳入本级国土空间规划、环境卫生专项规划等"⟩
theorem rule_7927c0488fde_12 (e : Evidence) (f : String → Fact) :
    ((review check_7927c0488fde_12 e).1 = .recorded ↔
      check_7927c0488fde_12.verbs ≠ [] ∧ e.scope check_7927c0488fde_12.context = .yes ∧
      e.sameSubject check_7927c0488fde_12.subject = .yes ∧
      ∀ v ∈ check_7927c0488fde_12.verbs, e.measure v check_7927c0488fde_12.subject = .yes) ∧
    review check_7927c0488fde_12 {e with outcome := f} = ((review check_7927c0488fde_12 e).1, f check_7927c0488fde_12.subject) :=
  ⟨recorded_iff check_7927c0488fde_12 e, outcome_independent check_7927c0488fde_12 e f⟩
example : tests check_7927c0488fde_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第二十八条（节选）　鼓励当事人借助公证和电子数据平台等第三方证据保全方式收集、固定知识产权证据及相关证明材料。
工作措施与目标分列核对
-/
def check_34823ee79c50_28 : Rule :=
  ⟨"", ["鼓励"], "当事人借助公证和电子数据平台等第三方证据保全方式收集、固定知识产权证据及相关证明材料"⟩
theorem rule_34823ee79c50_28 (e : Evidence) (f : String → Fact) :
    ((review check_34823ee79c50_28 e).1 = .recorded ↔
      check_34823ee79c50_28.verbs ≠ [] ∧ e.scope check_34823ee79c50_28.context = .yes ∧
      e.sameSubject check_34823ee79c50_28.subject = .yes ∧
      ∀ v ∈ check_34823ee79c50_28.verbs, e.measure v check_34823ee79c50_28.subject = .yes) ∧
    review check_34823ee79c50_28 {e with outcome := f} = ((review check_34823ee79c50_28 e).1, f check_34823ee79c50_28.subject) :=
  ⟨recorded_iff check_34823ee79c50_28 e, outcome_independent check_34823ee79c50_28 e f⟩
example : tests check_34823ee79c50_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门支持、引导植物新品种的培育和转化应用，鼓励权利人申请植物新品种权。
两项措施逐项核对
-/
def check_34823ee79c50_42 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["支持", "引导"], "植物新品种的培育和转化应用，鼓励权利人申请植物新品种权"⟩
theorem rule_34823ee79c50_42 (e : Evidence) (f : String → Fact) :
    ((review check_34823ee79c50_42 e).1 = .recorded ↔
      check_34823ee79c50_42.verbs ≠ [] ∧ e.scope check_34823ee79c50_42.context = .yes ∧
      e.sameSubject check_34823ee79c50_42.subject = .yes ∧
      ∀ v ∈ check_34823ee79c50_42.verbs, e.measure v check_34823ee79c50_42.subject = .yes) ∧
    review check_34823ee79c50_42 {e with outcome := f} = ((review check_34823ee79c50_42 e).1, f check_34823ee79c50_42.subject) :=
  ⟨recorded_iff check_34823ee79c50_42 e, outcome_independent check_34823ee79c50_42 e f⟩
example : tests check_34823ee79c50_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四十五条（节选）　自治区人民政府建立健全与数据相关的知识产权保护机制，依法保护数据收集、存储、使用、加工、传输、提供、公开等活动中形成的知识产权。
工作措施与目标分列核对
-/
def check_34823ee79c50_45 : Rule :=
  ⟨"自治区人民政府", ["建立"], "健全与数据相关的知识产权保护机制，依法保护数据收集、存储、使用、加工、传输、提供、公开等活动中形成的知识产权"⟩
theorem rule_34823ee79c50_45 (e : Evidence) (f : String → Fact) :
    ((review check_34823ee79c50_45 e).1 = .recorded ↔
      check_34823ee79c50_45.verbs ≠ [] ∧ e.scope check_34823ee79c50_45.context = .yes ∧
      e.sameSubject check_34823ee79c50_45.subject = .yes ∧
      ∀ v ∈ check_34823ee79c50_45.verbs, e.measure v check_34823ee79c50_45.subject = .yes) ∧
    review check_34823ee79c50_45 {e with outcome := f} = ((review check_34823ee79c50_45 e).1, f check_34823ee79c50_45.subject) :=
  ⟨recorded_iff check_34823ee79c50_45 e, outcome_independent check_34823ee79c50_45 e f⟩
example : tests check_34823ee79c50_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第七条（节选）　自治区鼓励矿产资源保护、勘查、开采的科学技术研究，推广先进技术，提高矿产资源勘查、开采的科学技术水平，并对做出突出成绩的单位和个人给予奖励。
工作措施与目标分列核对
-/
def check_c3bf56cf6a9a_7 : Rule :=
  ⟨"自治区", ["鼓励"], "矿产资源保护、勘查、开采的科学技术研究，推广先进技术，提高矿产资源勘查、开采的科学技术水平，并对做出突出成绩的单位和个人给予奖励"⟩
theorem rule_c3bf56cf6a9a_7 (e : Evidence) (f : String → Fact) :
    ((review check_c3bf56cf6a9a_7 e).1 = .recorded ↔
      check_c3bf56cf6a9a_7.verbs ≠ [] ∧ e.scope check_c3bf56cf6a9a_7.context = .yes ∧
      e.sameSubject check_c3bf56cf6a9a_7.subject = .yes ∧
      ∀ v ∈ check_c3bf56cf6a9a_7.verbs, e.measure v check_c3bf56cf6a9a_7.subject = .yes) ∧
    review check_c3bf56cf6a9a_7 {e with outcome := f} = ((review check_c3bf56cf6a9a_7 e).1, f check_c3bf56cf6a9a_7.subject) :=
  ⟨recorded_iff check_c3bf56cf6a9a_7 e, outcome_independent check_c3bf56cf6a9a_7 e f⟩
example : tests check_c3bf56cf6a9a_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第十条（节选）　自治区建立健全社会信用体系，加强政务诚信、商务诚信、社会诚信和司法公信建设，营造良好的社会信用环境。
工作措施与目标分列核对
-/
def check_54615066a49c_10 : Rule :=
  ⟨"自治区", ["建立"], "健全社会信用体系，加强政务诚信、商务诚信、社会诚信和司法公信建设，营造良好的社会信用环境"⟩
theorem rule_54615066a49c_10 (e : Evidence) (f : String → Fact) :
    ((review check_54615066a49c_10 e).1 = .recorded ↔
      check_54615066a49c_10.verbs ≠ [] ∧ e.scope check_54615066a49c_10.context = .yes ∧
      e.sameSubject check_54615066a49c_10.subject = .yes ∧
      ∀ v ∈ check_54615066a49c_10.verbs, e.measure v check_54615066a49c_10.subject = .yes) ∧
    review check_54615066a49c_10 {e with outcome := f} = ((review check_54615066a49c_10 e).1, f check_54615066a49c_10.subject) :=
  ⟨recorded_iff check_54615066a49c_10 e, outcome_independent check_54615066a49c_10 e f⟩
example : tests check_54615066a49c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第六十一条（节选）　鼓励信用服务机构利用大数据、区块链等技术开发具有自主知识产权的信用产品和服务，拓展信用应用服务领域。
工作措施与目标分列核对
-/
def check_54615066a49c_61 : Rule :=
  ⟨"", ["鼓励"], "信用服务机构利用大数据、区块链等技术开发具有自主知识产权的信用产品和服务，拓展信用应用服务领域"⟩
theorem rule_54615066a49c_61 (e : Evidence) (f : String → Fact) :
    ((review check_54615066a49c_61 e).1 = .recorded ↔
      check_54615066a49c_61.verbs ≠ [] ∧ e.scope check_54615066a49c_61.context = .yes ∧
      e.sameSubject check_54615066a49c_61.subject = .yes ∧
      ∀ v ∈ check_54615066a49c_61.verbs, e.measure v check_54615066a49c_61.subject = .yes) ∧
    review check_54615066a49c_61 {e with outcome := f} = ((review check_54615066a49c_61 e).1, f check_54615066a49c_61.subject) :=
  ⟨recorded_iff check_54615066a49c_61 e, outcome_independent check_54615066a49c_61 e f⟩
example : tests check_54615066a49c_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第六十二条（节选）　鼓励有关部门和单位、社会组织、市场主体使用信用服务机构提供的信用产品和服务。
工作措施与目标分列核对
-/
def check_54615066a49c_62 : Rule :=
  ⟨"", ["鼓励"], "有关部门和单位、社会组织、市场主体使用信用服务机构提供的信用产品和服务"⟩
theorem rule_54615066a49c_62 (e : Evidence) (f : String → Fact) :
    ((review check_54615066a49c_62 e).1 = .recorded ↔
      check_54615066a49c_62.verbs ≠ [] ∧ e.scope check_54615066a49c_62.context = .yes ∧
      e.sameSubject check_54615066a49c_62.subject = .yes ∧
      ∀ v ∈ check_54615066a49c_62.verbs, e.measure v check_54615066a49c_62.subject = .yes) ∧
    review check_54615066a49c_62 {e with outcome := f} = ((review check_54615066a49c_62 e).1, f check_54615066a49c_62.subject) :=
  ⟨recorded_iff check_54615066a49c_62 e, outcome_independent check_54615066a49c_62 e f⟩
example : tests check_54615066a49c_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第五条（节选）　各级人民政府鼓励和支持社会力量兴办社会科学普及事业，推进社会科学普及工作国内、国际间的交流与合作。
两项措施逐项核对
-/
def check_5f8f937f020a_5 : Rule :=
  ⟨"各级人民政府", ["鼓励", "支持"], "社会力量兴办社会科学普及事业，推进社会科学普及工作国内、国际间的交流与合作"⟩
theorem rule_5f8f937f020a_5 (e : Evidence) (f : String → Fact) :
    ((review check_5f8f937f020a_5 e).1 = .recorded ↔
      check_5f8f937f020a_5.verbs ≠ [] ∧ e.scope check_5f8f937f020a_5.context = .yes ∧
      e.sameSubject check_5f8f937f020a_5.subject = .yes ∧
      ∀ v ∈ check_5f8f937f020a_5.verbs, e.measure v check_5f8f937f020a_5.subject = .yes) ∧
    review check_5f8f937f020a_5 {e with outcome := f} = ((review check_5f8f937f020a_5 e).1, f check_5f8f937f020a_5.subject) :=
  ⟨recorded_iff check_5f8f937f020a_5 e, outcome_independent check_5f8f937f020a_5 e f⟩
example : tests check_5f8f937f020a_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第八条（节选）　私营企业工会委员会实行任期制，每届任期三年。
工作措施与目标分列核对
-/
def check_7c3127bc424e_8 : Rule :=
  ⟨"私营企业工会委员会", ["实行"], "任期制，每届任期三年"⟩
theorem rule_7c3127bc424e_8 (e : Evidence) (f : String → Fact) :
    ((review check_7c3127bc424e_8 e).1 = .recorded ↔
      check_7c3127bc424e_8.verbs ≠ [] ∧ e.scope check_7c3127bc424e_8.context = .yes ∧
      e.sameSubject check_7c3127bc424e_8.subject = .yes ∧
      ∀ v ∈ check_7c3127bc424e_8.verbs, e.measure v check_7c3127bc424e_8.subject = .yes) ∧
    review check_7c3127bc424e_8 {e with outcome := f} = ((review check_7c3127bc424e_8 e).1, f check_7c3127bc424e_8.subject) :=
  ⟨recorded_iff check_7c3127bc424e_8 e, outcome_independent check_7c3127bc424e_8 e f⟩
example : tests check_7c3127bc424e_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三十二条（节选）　鼓励各类组织和个人运用新媒体平台开展科普宣传，创作高质量的科普作品，支持社会力量依法开展科普作品征集、评选和传播活动。
工作措施与目标分列核对
-/
def check_01dabb1abfae_32 : Rule :=
  ⟨"", ["鼓励"], "各类组织和个人运用新媒体平台开展科普宣传，创作高质量的科普作品，支持社会力量依法开展科普作品征集、评选和传播活动"⟩
theorem rule_01dabb1abfae_32 (e : Evidence) (f : String → Fact) :
    ((review check_01dabb1abfae_32 e).1 = .recorded ↔
      check_01dabb1abfae_32.verbs ≠ [] ∧ e.scope check_01dabb1abfae_32.context = .yes ∧
      e.sameSubject check_01dabb1abfae_32.subject = .yes ∧
      ∀ v ∈ check_01dabb1abfae_32.verbs, e.measure v check_01dabb1abfae_32.subject = .yes) ∧
    review check_01dabb1abfae_32 {e with outcome := f} = ((review check_01dabb1abfae_32 e).1, f check_01dabb1abfae_32.subject) :=
  ⟨recorded_iff check_01dabb1abfae_32 e, outcome_independent check_01dabb1abfae_32 e f⟩
example : tests check_01dabb1abfae_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三十四条（节选）　鼓励各类组织和个人利用东西部科技合作等渠道，开展跨区域的科普资源开发、信息共享、人才交流等活动，推动科普资源共建共享。
工作措施与目标分列核对
-/
def check_01dabb1abfae_34 : Rule :=
  ⟨"", ["鼓励"], "各类组织和个人利用东西部科技合作等渠道，开展跨区域的科普资源开发、信息共享、人才交流等活动，推动科普资源共建共享"⟩
theorem rule_01dabb1abfae_34 (e : Evidence) (f : String → Fact) :
    ((review check_01dabb1abfae_34 e).1 = .recorded ↔
      check_01dabb1abfae_34.verbs ≠ [] ∧ e.scope check_01dabb1abfae_34.context = .yes ∧
      e.sameSubject check_01dabb1abfae_34.subject = .yes ∧
      ∀ v ∈ check_01dabb1abfae_34.verbs, e.measure v check_01dabb1abfae_34.subject = .yes) ∧
    review check_01dabb1abfae_34 {e with outcome := f} = ((review check_01dabb1abfae_34 e).1, f check_01dabb1abfae_34.subject) :=
  ⟨recorded_iff check_01dabb1abfae_34 e, outcome_independent check_01dabb1abfae_34 e f⟩
example : tests check_01dabb1abfae_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第八条（节选）　自治区实施东西部科技合作长效机制，加强东西部科技合作，加快区域创新和协调发展，推动东西部人才交流、平台共建、联合攻关、成果转化和产业化，促进各类创新要素合理流动和高效集聚。
工作措施与目标分列核对
-/
def check_898d4aa30c8c_8 : Rule :=
  ⟨"自治区", ["实施"], "东西部科技合作长效机制，加强东西部科技合作，加快区域创新和协调发展，推动东西部人才交流、平台共建、联合攻关、成果转化和产业化，促进各类创新要素合理流动和高效集聚"⟩
theorem rule_898d4aa30c8c_8 (e : Evidence) (f : String → Fact) :
    ((review check_898d4aa30c8c_8 e).1 = .recorded ↔
      check_898d4aa30c8c_8.verbs ≠ [] ∧ e.scope check_898d4aa30c8c_8.context = .yes ∧
      e.sameSubject check_898d4aa30c8c_8.subject = .yes ∧
      ∀ v ∈ check_898d4aa30c8c_8.verbs, e.measure v check_898d4aa30c8c_8.subject = .yes) ∧
    review check_898d4aa30c8c_8 {e with outcome := f} = ((review check_898d4aa30c8c_8 e).1, f check_898d4aa30c8c_8.subject) :=
  ⟨recorded_iff check_898d4aa30c8c_8 e, outcome_independent check_898d4aa30c8c_8 e f⟩
example : tests check_898d4aa30c8c_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
