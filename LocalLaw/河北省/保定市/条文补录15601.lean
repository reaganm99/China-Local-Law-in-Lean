import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第十六条（节选）　加快产城融合发展，鼓励各类社会主体在高新区投资建设信息化等基础设施，加强与市政建设接轨，完善科研、教育、医疗、文化等公共服务设施，推进安全、绿色、智慧科技园区建设；
地方行动与政策成效分开记录
-/
def check_06886133f445_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "产城融合发展，鼓励各类社会主体在高新区投资建设信息化等基础设施，加强与市政建设接轨，完善科研、教育、医疗、文化等公共服务设施，推进安全、绿色、智慧科技园区建设"⟩
theorem rule_06886133f445_16 (e : Evidence) (f : String → Fact) :
    ((review check_06886133f445_16 e).1 = .recorded ↔
      check_06886133f445_16.verbs ≠ [] ∧ e.scope check_06886133f445_16.context = .yes ∧
      e.sameSubject check_06886133f445_16.subject = .yes ∧
      ∀ v ∈ check_06886133f445_16.verbs, e.measure v check_06886133f445_16.subject = .yes) ∧
    review check_06886133f445_16 {e with outcome := f} = ((review check_06886133f445_16 e).1, f check_06886133f445_16.subject) :=
  ⟨recorded_iff check_06886133f445_16 e, outcome_independent check_06886133f445_16 e f⟩
example : tests check_06886133f445_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第十八条（节选）　高新区重点发展中国电谷新能源与智能电网装备制造主导产业，做强新一代信息技术、新材料、生命健康等战略性新兴产业，形成多元化、多支撑产业体系。
地方行动与政策成效分开记录
-/
def check_06886133f445_18 : Rule :=
  ⟨"高新区重点", ["发展"], "中国电谷新能源与智能电网装备制造主导产业，做强新一代信息技术、新材料、生命健康等战略性新兴产业，形成多元化、多支撑产业体系"⟩
theorem rule_06886133f445_18 (e : Evidence) (f : String → Fact) :
    ((review check_06886133f445_18 e).1 = .recorded ↔
      check_06886133f445_18.verbs ≠ [] ∧ e.scope check_06886133f445_18.context = .yes ∧
      e.sameSubject check_06886133f445_18.subject = .yes ∧
      ∀ v ∈ check_06886133f445_18.verbs, e.measure v check_06886133f445_18.subject = .yes) ∧
    review check_06886133f445_18 {e with outcome := f} = ((review check_06886133f445_18 e).1, f check_06886133f445_18.subject) :=
  ⟨recorded_iff check_06886133f445_18 e, outcome_independent check_06886133f445_18 e f⟩
example : tests check_06886133f445_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第十九条（节选）　鼓励支持高新区跨区域配置要素资源，与发展水平高的省级市级开发区实施空间和资源整合，共建产业园区，打造集中连片、联合发展的创新共同体，辐射带动、共赢共享，推动区域科技创新和产业优化升级。
地方行动与政策成效分开记录
-/
def check_06886133f445_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "支持高新区跨区域配置要素资源，与发展水平高的省级市级开发区实施空间和资源整合，共建产业园区，打造集中连片、联合发展的创新共同体，辐射带动、共赢共享，推动区域科技创新和产业优化升级"⟩
theorem rule_06886133f445_19 (e : Evidence) (f : String → Fact) :
    ((review check_06886133f445_19 e).1 = .recorded ↔
      check_06886133f445_19.verbs ≠ [] ∧ e.scope check_06886133f445_19.context = .yes ∧
      e.sameSubject check_06886133f445_19.subject = .yes ∧
      ∀ v ∈ check_06886133f445_19.verbs, e.measure v check_06886133f445_19.subject = .yes) ∧
    review check_06886133f445_19 {e with outcome := f} = ((review check_06886133f445_19 e).1, f check_06886133f445_19.subject) :=
  ⟨recorded_iff check_06886133f445_19 e, outcome_independent check_06886133f445_19 e f⟩
example : tests check_06886133f445_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二十一条（节选）　支持高新区以骨干企业为主体，联合高等学校、科研院所建设市场化运行的新型研发机构；
地方行动与政策成效分开记录
-/
def check_06886133f445_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "高新区以骨干企业为主体，联合高等学校、科研院所建设市场化运行的新型研发机构"⟩
theorem rule_06886133f445_21 (e : Evidence) (f : String → Fact) :
    ((review check_06886133f445_21 e).1 = .recorded ↔
      check_06886133f445_21.verbs ≠ [] ∧ e.scope check_06886133f445_21.context = .yes ∧
      e.sameSubject check_06886133f445_21.subject = .yes ∧
      ∀ v ∈ check_06886133f445_21.verbs, e.measure v check_06886133f445_21.subject = .yes) ∧
    review check_06886133f445_21 {e with outcome := f} = ((review check_06886133f445_21 e).1, f check_06886133f445_21.subject) :=
  ⟨recorded_iff check_06886133f445_21 e, outcome_independent check_06886133f445_21 e f⟩
example : tests check_06886133f445_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第十条（节选）　本市实施先进制造业集群梯次培育计划，辐射引领全市先进制造业高质量发展。
地方行动与政策成效分开记录
-/
def check_d4e44bd3c51c_10 : Rule :=
  ⟨"本市", ["实施"], "先进制造业集群梯次培育计划，辐射引领全市先进制造业高质量发展"⟩
theorem rule_d4e44bd3c51c_10 (e : Evidence) (f : String → Fact) :
    ((review check_d4e44bd3c51c_10 e).1 = .recorded ↔
      check_d4e44bd3c51c_10.verbs ≠ [] ∧ e.scope check_d4e44bd3c51c_10.context = .yes ∧
      e.sameSubject check_d4e44bd3c51c_10.subject = .yes ∧
      ∀ v ∈ check_d4e44bd3c51c_10.verbs, e.measure v check_d4e44bd3c51c_10.subject = .yes) ∧
    review check_d4e44bd3c51c_10 {e with outcome := f} = ((review check_d4e44bd3c51c_10 e).1, f check_d4e44bd3c51c_10.subject) :=
  ⟨recorded_iff check_d4e44bd3c51c_10 e, outcome_independent check_d4e44bd3c51c_10 e f⟩
example : tests check_d4e44bd3c51c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第四十二条（节选）　建立业态准入正、负面清单，利用腾挪、置换的空间，积极发展文化、旅游、休闲服务产业，增加文化用地与公共绿地，完善公共服务设施和基础设施，改善古城人居环境。
地方行动与政策成效分开记录
-/
def check_58cdca8ade8f_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "业态准入正、负面清单，利用腾挪、置换的空间，积极发展文化、旅游、休闲服务产业，增加文化用地与公共绿地，完善公共服务设施和基础设施，改善古城人居环境"⟩
theorem rule_58cdca8ade8f_42 (e : Evidence) (f : String → Fact) :
    ((review check_58cdca8ade8f_42 e).1 = .recorded ↔
      check_58cdca8ade8f_42.verbs ≠ [] ∧ e.scope check_58cdca8ade8f_42.context = .yes ∧
      e.sameSubject check_58cdca8ade8f_42.subject = .yes ∧
      ∀ v ∈ check_58cdca8ade8f_42.verbs, e.measure v check_58cdca8ade8f_42.subject = .yes) ∧
    review check_58cdca8ade8f_42 {e with outcome := f} = ((review check_58cdca8ade8f_42 e).1, f check_58cdca8ade8f_42.subject) :=
  ⟨recorded_iff check_58cdca8ade8f_42 e, outcome_independent check_58cdca8ade8f_42 e f⟩
example : tests check_58cdca8ade8f_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第三十七条（节选）　推进儿童公园、体育公园、科普教育等各类专项公园建设，逐步形成覆盖面广、类型多样、特色鲜明、普惠性强的公园体系。
地方行动与政策成效分开记录
-/
def check_c0c1300d0bb2_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "儿童公园、体育公园、科普教育等各类专项公园建设，逐步形成覆盖面广、类型多样、特色鲜明、普惠性强的公园体系"⟩
theorem rule_c0c1300d0bb2_37 (e : Evidence) (f : String → Fact) :
    ((review check_c0c1300d0bb2_37 e).1 = .recorded ↔
      check_c0c1300d0bb2_37.verbs ≠ [] ∧ e.scope check_c0c1300d0bb2_37.context = .yes ∧
      e.sameSubject check_c0c1300d0bb2_37.subject = .yes ∧
      ∀ v ∈ check_c0c1300d0bb2_37.verbs, e.measure v check_c0c1300d0bb2_37.subject = .yes) ∧
    review check_c0c1300d0bb2_37 {e with outcome := f} = ((review check_c0c1300d0bb2_37 e).1, f check_c0c1300d0bb2_37.subject) :=
  ⟨recorded_iff check_c0c1300d0bb2_37 e, outcome_independent check_c0c1300d0bb2_37 e f⟩
example : tests check_c0c1300d0bb2_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
