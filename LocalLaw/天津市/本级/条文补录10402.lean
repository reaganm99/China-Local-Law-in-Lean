import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第七条（节选）　本市加强道路运输领域科技创新，推动大数据、互联网、人工智能、区块链、超级计算等新技术与道路运输行业深度融合，推进数据资源赋能道路运输发展，打造智慧运输服务体系。
工作措施与目标分列核对
-/
def check_b31ded5f9ff3_7 : Rule :=
  ⟨"本市", ["加强"], "道路运输领域科技创新，推动大数据、互联网、人工智能、区块链、超级计算等新技术与道路运输行业深度融合，推进数据资源赋能道路运输发展，打造智慧运输服务体系"⟩
theorem rule_b31ded5f9ff3_7 (e : Evidence) (f : String → Fact) :
    ((review check_b31ded5f9ff3_7 e).1 = .recorded ↔
      check_b31ded5f9ff3_7.verbs ≠ [] ∧ e.scope check_b31ded5f9ff3_7.context = .yes ∧
      e.sameSubject check_b31ded5f9ff3_7.subject = .yes ∧
      ∀ v ∈ check_b31ded5f9ff3_7.verbs, e.measure v check_b31ded5f9ff3_7.subject = .yes) ∧
    review check_b31ded5f9ff3_7 {e with outcome := f} = ((review check_b31ded5f9ff3_7 e).1, f check_b31ded5f9ff3_7.subject) :=
  ⟨recorded_iff check_b31ded5f9ff3_7 e, outcome_independent check_b31ded5f9ff3_7 e f⟩
example : tests check_b31ded5f9ff3_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第八条（节选）　本市加强长城保护的宣传教育，创新传播方式，弘扬长城所蕴含的爱国精神、民族精神、时代精神，增强全民长城保护的意识，营造全社会保护长城的良好氛围。
工作措施与目标分列核对
-/
def check_64f87b800f49_8 : Rule :=
  ⟨"本市", ["加强"], "长城保护的宣传教育，创新传播方式，弘扬长城所蕴含的爱国精神、民族精神、时代精神，增强全民长城保护的意识，营造全社会保护长城的良好氛围"⟩
theorem rule_64f87b800f49_8 (e : Evidence) (f : String → Fact) :
    ((review check_64f87b800f49_8 e).1 = .recorded ↔
      check_64f87b800f49_8.verbs ≠ [] ∧ e.scope check_64f87b800f49_8.context = .yes ∧
      e.sameSubject check_64f87b800f49_8.subject = .yes ∧
      ∀ v ∈ check_64f87b800f49_8.verbs, e.measure v check_64f87b800f49_8.subject = .yes) ∧
    review check_64f87b800f49_8 {e with outcome := f} = ((review check_64f87b800f49_8 e).1, f check_64f87b800f49_8.subject) :=
  ⟨recorded_iff check_64f87b800f49_8 e, outcome_independent check_64f87b800f49_8 e f⟩
example : tests check_64f87b800f49_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第二十八条（节选）　本市鼓励开展长城沿线非物质文化遗产活化利用和展演展示，支持开发集功能性、艺术性与文化内涵于一体的具有地方特色和市场潜力的文创产品和服务。
工作措施与目标分列核对
-/
def check_64f87b800f49_28 : Rule :=
  ⟨"本市", ["鼓励"], "开展长城沿线非物质文化遗产活化利用和展演展示，支持开发集功能性、艺术性与文化内涵于一体的具有地方特色和市场潜力的文创产品和服务"⟩
theorem rule_64f87b800f49_28 (e : Evidence) (f : String → Fact) :
    ((review check_64f87b800f49_28 e).1 = .recorded ↔
      check_64f87b800f49_28.verbs ≠ [] ∧ e.scope check_64f87b800f49_28.context = .yes ∧
      e.sameSubject check_64f87b800f49_28.subject = .yes ∧
      ∀ v ∈ check_64f87b800f49_28.verbs, e.measure v check_64f87b800f49_28.subject = .yes) ∧
    review check_64f87b800f49_28 {e with outcome := f} = ((review check_64f87b800f49_28 e).1, f check_64f87b800f49_28.subject) :=
  ⟨recorded_iff check_64f87b800f49_28 e, outcome_independent check_64f87b800f49_28 e f⟩
example : tests check_64f87b800f49_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第六条（节选）　本市积极推进跨区域、国际间非物质文化遗产保护交流，联合开展非物质文化遗产保护的项目合作和理论研究。
工作措施与目标分列核对
-/
def check_15cc1f10c5cf_6 : Rule :=
  ⟨"本市积极", ["推进"], "跨区域、国际间非物质文化遗产保护交流，联合开展非物质文化遗产保护的项目合作和理论研究"⟩
theorem rule_15cc1f10c5cf_6 (e : Evidence) (f : String → Fact) :
    ((review check_15cc1f10c5cf_6 e).1 = .recorded ↔
      check_15cc1f10c5cf_6.verbs ≠ [] ∧ e.scope check_15cc1f10c5cf_6.context = .yes ∧
      e.sameSubject check_15cc1f10c5cf_6.subject = .yes ∧
      ∀ v ∈ check_15cc1f10c5cf_6.verbs, e.measure v check_15cc1f10c5cf_6.subject = .yes) ∧
    review check_15cc1f10c5cf_6 {e with outcome := f} = ((review check_15cc1f10c5cf_6 e).1, f check_15cc1f10c5cf_6.subject) :=
  ⟨recorded_iff check_15cc1f10c5cf_6 e, outcome_independent check_15cc1f10c5cf_6 e f⟩
example : tests check_15cc1f10c5cf_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第十二条（节选）　市和区人民政府制定本级非物质文化遗产代表性项目名录（以下简称名录），并对列入名录的项目予以保护。
工作措施与目标分列核对
-/
def check_15cc1f10c5cf_12 : Rule :=
  ⟨"市和区人民政府", ["制定"], "本级非物质文化遗产代表性项目名录（以下简称名录），并对列入名录的项目予以保护"⟩
theorem rule_15cc1f10c5cf_12 (e : Evidence) (f : String → Fact) :
    ((review check_15cc1f10c5cf_12 e).1 = .recorded ↔
      check_15cc1f10c5cf_12.verbs ≠ [] ∧ e.scope check_15cc1f10c5cf_12.context = .yes ∧
      e.sameSubject check_15cc1f10c5cf_12.subject = .yes ∧
      ∀ v ∈ check_15cc1f10c5cf_12.verbs, e.measure v check_15cc1f10c5cf_12.subject = .yes) ∧
    review check_15cc1f10c5cf_12 {e with outcome := f} = ((review check_15cc1f10c5cf_12 e).1, f check_15cc1f10c5cf_12.subject) :=
  ⟨recorded_iff check_15cc1f10c5cf_12 e, outcome_independent check_15cc1f10c5cf_12 e f⟩
example : tests check_15cc1f10c5cf_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第三十六条（节选）　本市推动京津冀非物质文化遗产传承人才培养机制建设，开展京津冀三地传承人巡回讲习、展演、交流研讨等活动。
工作措施与目标分列核对
-/
def check_15cc1f10c5cf_36 : Rule :=
  ⟨"本市", ["推动"], "京津冀非物质文化遗产传承人才培养机制建设，开展京津冀三地传承人巡回讲习、展演、交流研讨等活动"⟩
theorem rule_15cc1f10c5cf_36 (e : Evidence) (f : String → Fact) :
    ((review check_15cc1f10c5cf_36 e).1 = .recorded ↔
      check_15cc1f10c5cf_36.verbs ≠ [] ∧ e.scope check_15cc1f10c5cf_36.context = .yes ∧
      e.sameSubject check_15cc1f10c5cf_36.subject = .yes ∧
      ∀ v ∈ check_15cc1f10c5cf_36.verbs, e.measure v check_15cc1f10c5cf_36.subject = .yes) ∧
    review check_15cc1f10c5cf_36 {e with outcome := f} = ((review check_15cc1f10c5cf_36 e).1, f check_15cc1f10c5cf_36.subject) :=
  ⟨recorded_iff check_15cc1f10c5cf_36 e, outcome_independent check_15cc1f10c5cf_36 e f⟩
example : tests check_15cc1f10c5cf_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第二十一条（节选）　本市发挥青少年法治教育实践基地的作用，加强对未成年人的法治教育。
工作措施与目标分列核对
-/
def check_7748fcb17c58_21 : Rule :=
  ⟨"本市", ["发挥"], "青少年法治教育实践基地的作用，加强对未成年人的法治教育"⟩
theorem rule_7748fcb17c58_21 (e : Evidence) (f : String → Fact) :
    ((review check_7748fcb17c58_21 e).1 = .recorded ↔
      check_7748fcb17c58_21.verbs ≠ [] ∧ e.scope check_7748fcb17c58_21.context = .yes ∧
      e.sameSubject check_7748fcb17c58_21.subject = .yes ∧
      ∀ v ∈ check_7748fcb17c58_21.verbs, e.measure v check_7748fcb17c58_21.subject = .yes) ∧
    review check_7748fcb17c58_21 {e with outcome := f} = ((review check_7748fcb17c58_21 e).1, f check_7748fcb17c58_21.subject) :=
  ⟨recorded_iff check_7748fcb17c58_21 e, outcome_independent check_7748fcb17c58_21 e f⟩
example : tests check_7748fcb17c58_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第三十条（节选）　本市鼓励在滨海新区深化改革扩大开放过程中勇于探索、敢于担当，营造鼓励创新、宽容失败的发展环境。
工作措施与目标分列核对
-/
def check_3cc4e70e5bb8_30 : Rule :=
  ⟨"本市", ["鼓励"], "在滨海新区深化改革扩大开放过程中勇于探索、敢于担当，营造鼓励创新、宽容失败的发展环境"⟩
theorem rule_3cc4e70e5bb8_30 (e : Evidence) (f : String → Fact) :
    ((review check_3cc4e70e5bb8_30 e).1 = .recorded ↔
      check_3cc4e70e5bb8_30.verbs ≠ [] ∧ e.scope check_3cc4e70e5bb8_30.context = .yes ∧
      e.sameSubject check_3cc4e70e5bb8_30.subject = .yes ∧
      ∀ v ∈ check_3cc4e70e5bb8_30.verbs, e.measure v check_3cc4e70e5bb8_30.subject = .yes) ∧
    review check_3cc4e70e5bb8_30 {e with outcome := f} = ((review check_3cc4e70e5bb8_30 e).1, f check_3cc4e70e5bb8_30.subject) :=
  ⟨recorded_iff check_3cc4e70e5bb8_30 e, outcome_independent check_3cc4e70e5bb8_30 e f⟩
example : tests check_3cc4e70e5bb8_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
