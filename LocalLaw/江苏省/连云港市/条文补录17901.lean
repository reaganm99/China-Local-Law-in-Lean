import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第三条（节选）　乡村清洁遵循政府主导、村民主体、社会参与、多元投入的原则。
制度和政策行动的记录与成效分核
-/
def check_93087593f13e_3 : Rule :=
  ⟨"乡村清洁", ["遵循"], "政府主导、村民主体、社会参与、多元投入的原则"⟩
theorem rule_93087593f13e_3 (e : Evidence) (f : String → Fact) :
    ((review check_93087593f13e_3 e).1 = .recorded ↔
      check_93087593f13e_3.verbs ≠ [] ∧ e.scope check_93087593f13e_3.context = .yes ∧
      e.sameSubject check_93087593f13e_3.subject = .yes ∧
      ∀ v ∈ check_93087593f13e_3.verbs, e.measure v check_93087593f13e_3.subject = .yes) ∧
    review check_93087593f13e_3 {e with outcome := f} = ((review check_93087593f13e_3 e).1, f check_93087593f13e_3.subject) :=
  ⟨recorded_iff check_93087593f13e_3 e, outcome_independent check_93087593f13e_3 e f⟩
example : tests check_93087593f13e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四条（节选）　充分利用“一带一路”强支点、国家东中西区域合作示范区、中国（江苏）自由贸易试验区连云港片区、连云港石化产业基地、国家海洋经济发展示范区等平台，加强区域合作和融合发展，在法治框架内制定、调整和完善优化营商环境的政策措施，探索具体可行的优化营商环境创新做法。
制度和政策行动的记录与成效分核
-/
def check_ee3cb8939a94_4 : Rule :=
  ⟨"充分利用“一带一路”强支点、国家东中西区域合作示范区、中国（江苏）自由贸易试验区连云港片区、连云港石化产业基地、国家海洋经济发展示范区等平台，", ["加强"], "区域合作和融合发展，在法治框架内制定、调整和完善优化营商环境的政策措施，探索具体可行的优化营商环境创新做法"⟩
theorem rule_ee3cb8939a94_4 (e : Evidence) (f : String → Fact) :
    ((review check_ee3cb8939a94_4 e).1 = .recorded ↔
      check_ee3cb8939a94_4.verbs ≠ [] ∧ e.scope check_ee3cb8939a94_4.context = .yes ∧
      e.sameSubject check_ee3cb8939a94_4.subject = .yes ∧
      ∀ v ∈ check_ee3cb8939a94_4.verbs, e.measure v check_ee3cb8939a94_4.subject = .yes) ∧
    review check_ee3cb8939a94_4 {e with outcome := f} = ((review check_ee3cb8939a94_4 e).1, f check_ee3cb8939a94_4.subject) :=
  ⟨recorded_iff check_ee3cb8939a94_4 e, outcome_independent check_ee3cb8939a94_4 e f⟩
example : tests check_ee3cb8939a94_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第十一条（节选）　持续打造连云港电商品牌，壮大跨境电商产业园区，培育发展各类跨境电商企业，建立长效监管机制，构筑跨境电商发展良好生态圈。
制度和政策行动的记录与成效分核
-/
def check_ee3cb8939a94_11 : Rule :=
  ⟨"持续打造连云港电商品牌，壮大跨境电商产业园区，培育发展各类跨境电商企业，", ["建立"], "长效监管机制，构筑跨境电商发展良好生态圈"⟩
theorem rule_ee3cb8939a94_11 (e : Evidence) (f : String → Fact) :
    ((review check_ee3cb8939a94_11 e).1 = .recorded ↔
      check_ee3cb8939a94_11.verbs ≠ [] ∧ e.scope check_ee3cb8939a94_11.context = .yes ∧
      e.sameSubject check_ee3cb8939a94_11.subject = .yes ∧
      ∀ v ∈ check_ee3cb8939a94_11.verbs, e.measure v check_ee3cb8939a94_11.subject = .yes) ∧
    review check_ee3cb8939a94_11 {e with outcome := f} = ((review check_ee3cb8939a94_11 e).1, f check_ee3cb8939a94_11.subject) :=
  ⟨recorded_iff check_ee3cb8939a94_11 e, outcome_independent check_ee3cb8939a94_11 e f⟩
example : tests check_ee3cb8939a94_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第四条（节选）　河长制工作坚持生态优先、河长领导、部门联动、公众参与、强化监督的原则，维护河湖健康生命，实现河湖功能永续利用。
制度和政策行动的记录与成效分核
-/
def check_57a5cf561ff8_4 : Rule :=
  ⟨"河长制工作", ["坚持"], "生态优先、河长领导、部门联动、公众参与、强化监督的原则，维护河湖健康生命，实现河湖功能永续利用"⟩
theorem rule_57a5cf561ff8_4 (e : Evidence) (f : String → Fact) :
    ((review check_57a5cf561ff8_4 e).1 = .recorded ↔
      check_57a5cf561ff8_4.verbs ≠ [] ∧ e.scope check_57a5cf561ff8_4.context = .yes ∧
      e.sameSubject check_57a5cf561ff8_4.subject = .yes ∧
      ∀ v ∈ check_57a5cf561ff8_4.verbs, e.measure v check_57a5cf561ff8_4.subject = .yes) ∧
    review check_57a5cf561ff8_4 {e with outcome := f} = ((review check_57a5cf561ff8_4 e).1, f check_57a5cf561ff8_4.subject) :=
  ⟨recorded_iff check_57a5cf561ff8_4 e, outcome_independent check_57a5cf561ff8_4 e f⟩
example : tests check_57a5cf561ff8_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第三十条（节选）　市人民代表大会常务委员会与相邻市人民代表大会常务委员会密切协作，推动水生态环境保护跨行政区域协同立法，预防、控制、减少水环境污染和生态破坏，促进水生态环境质量稳定和持续改善。
制度和政策行动的记录与成效分核
-/
def check_57a5cf561ff8_30 : Rule :=
  ⟨"市人民代表大会常务委员会与相邻市人民代表大会常务委员会密切协作，", ["推动"], "水生态环境保护跨行政区域协同立法，预防、控制、减少水环境污染和生态破坏，促进水生态环境质量稳定和持续改善"⟩
theorem rule_57a5cf561ff8_30 (e : Evidence) (f : String → Fact) :
    ((review check_57a5cf561ff8_30 e).1 = .recorded ↔
      check_57a5cf561ff8_30.verbs ≠ [] ∧ e.scope check_57a5cf561ff8_30.context = .yes ∧
      e.sameSubject check_57a5cf561ff8_30.subject = .yes ∧
      ∀ v ∈ check_57a5cf561ff8_30.verbs, e.measure v check_57a5cf561ff8_30.subject = .yes) ∧
    review check_57a5cf561ff8_30 {e with outcome := f} = ((review check_57a5cf561ff8_30 e).1, f check_57a5cf561ff8_30.subject) :=
  ⟨recorded_iff check_57a5cf561ff8_30 e, outcome_independent check_57a5cf561ff8_30 e f⟩
example : tests check_57a5cf561ff8_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第三条（节选）　献血工作坚持政府主导、多方协同、社会参与、公民自愿的原则。
制度和政策行动的记录与成效分核
-/
def check_2a7c3c549887_3 : Rule :=
  ⟨"献血工作", ["坚持"], "政府主导、多方协同、社会参与、公民自愿的原则"⟩
theorem rule_2a7c3c549887_3 (e : Evidence) (f : String → Fact) :
    ((review check_2a7c3c549887_3 e).1 = .recorded ↔
      check_2a7c3c549887_3.verbs ≠ [] ∧ e.scope check_2a7c3c549887_3.context = .yes ∧
      e.sameSubject check_2a7c3c549887_3.subject = .yes ∧
      ∀ v ∈ check_2a7c3c549887_3.verbs, e.measure v check_2a7c3c549887_3.subject = .yes) ∧
    review check_2a7c3c549887_3 {e with outcome := f} = ((review check_2a7c3c549887_3 e).1, f check_2a7c3c549887_3.subject) :=
  ⟨recorded_iff check_2a7c3c549887_3 e, outcome_independent check_2a7c3c549887_3 e f⟩
example : tests check_2a7c3c549887_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第三条（节选）　生活垃圾分类管理工作，遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，通过实行分类投放、收集、运输和处理，逐步提高生活垃圾减量化、资源化、无害化水平。
制度和政策行动的记录与成效分核
-/
def check_27144837d422_3 : Rule :=
  ⟨"生活垃圾分类管理工作，", ["遵循"], "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，通过实行分类投放、收集、运输和处理，逐步提高生活垃圾减量化、资源化、无害化水平"⟩
theorem rule_27144837d422_3 (e : Evidence) (f : String → Fact) :
    ((review check_27144837d422_3 e).1 = .recorded ↔
      check_27144837d422_3.verbs ≠ [] ∧ e.scope check_27144837d422_3.context = .yes ∧
      e.sameSubject check_27144837d422_3.subject = .yes ∧
      ∀ v ∈ check_27144837d422_3.verbs, e.measure v check_27144837d422_3.subject = .yes) ∧
    review check_27144837d422_3 {e with outcome := f} = ((review check_27144837d422_3 e).1, f check_27144837d422_3.subject) :=
  ⟨recorded_iff check_27144837d422_3 e, outcome_independent check_27144837d422_3 e f⟩
example : tests check_27144837d422_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第九条（节选）　科学规划石化产业基地功能布局，统筹生产生活、商务办公等功能建设，加快构建产业、商务、科技和人才等功能平台，在符合环境风险防控以及安全底线条件下，建设与世界一流石化产业基地相适应的商务、研发以及生活配套服务设施，促进港产城融合发展。
制度和政策行动的记录与成效分核
-/
def check_b1fcfe8310a3_9 : Rule :=
  ⟨"科学规划石化产业基地功能布局，统筹生产生活、商务办公等功能建设，", ["加快"], "构建产业、商务、科技和人才等功能平台，在符合环境风险防控以及安全底线条件下，建设与世界一流石化产业基地相适应的商务、研发以及生活配套服务设施，促进港产城融合发展"⟩
theorem rule_b1fcfe8310a3_9 (e : Evidence) (f : String → Fact) :
    ((review check_b1fcfe8310a3_9 e).1 = .recorded ↔
      check_b1fcfe8310a3_9.verbs ≠ [] ∧ e.scope check_b1fcfe8310a3_9.context = .yes ∧
      e.sameSubject check_b1fcfe8310a3_9.subject = .yes ∧
      ∀ v ∈ check_b1fcfe8310a3_9.verbs, e.measure v check_b1fcfe8310a3_9.subject = .yes) ∧
    review check_b1fcfe8310a3_9 {e with outcome := f} = ((review check_b1fcfe8310a3_9 e).1, f check_b1fcfe8310a3_9.subject) :=
  ⟨recorded_iff check_b1fcfe8310a3_9 e, outcome_independent check_b1fcfe8310a3_9 e f⟩
example : tests check_b1fcfe8310a3_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第三十九条（节选）　探索在徐圩新区依法设立专业机构或者委托社会组织承接专业性、技术性以及社会参与性较强的公共管理和服务职能。
制度和政策行动的记录与成效分核
-/
def check_b1fcfe8310a3_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "在徐圩新区依法设立专业机构或者委托社会组织承接专业性、技术性以及社会参与性较强的公共管理和服务职能"⟩
theorem rule_b1fcfe8310a3_39 (e : Evidence) (f : String → Fact) :
    ((review check_b1fcfe8310a3_39 e).1 = .recorded ↔
      check_b1fcfe8310a3_39.verbs ≠ [] ∧ e.scope check_b1fcfe8310a3_39.context = .yes ∧
      e.sameSubject check_b1fcfe8310a3_39.subject = .yes ∧
      ∀ v ∈ check_b1fcfe8310a3_39.verbs, e.measure v check_b1fcfe8310a3_39.subject = .yes) ∧
    review check_b1fcfe8310a3_39 {e with outcome := f} = ((review check_b1fcfe8310a3_39 e).1, f check_b1fcfe8310a3_39.subject) :=
  ⟨recorded_iff check_b1fcfe8310a3_39 e, outcome_independent check_b1fcfe8310a3_39 e f⟩
example : tests check_b1fcfe8310a3_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
