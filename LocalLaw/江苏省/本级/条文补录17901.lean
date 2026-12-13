import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第十条（节选）　探索在自贸试验区设立专业机构或者委托社会组织承接专业性、技术性以及社会参与性较强的公共管理和服务职能。
制度和政策行动的记录与成效分核
-/
def check_3add263d9e0c_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "在自贸试验区设立专业机构或者委托社会组织承接专业性、技术性以及社会参与性较强的公共管理和服务职能"⟩
theorem rule_3add263d9e0c_10 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_10 e).1 = .recorded ↔
      check_3add263d9e0c_10.verbs ≠ [] ∧ e.scope check_3add263d9e0c_10.context = .yes ∧
      e.sameSubject check_3add263d9e0c_10.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_10.verbs, e.measure v check_3add263d9e0c_10.subject = .yes) ∧
    review check_3add263d9e0c_10 {e with outcome := f} = ((review check_3add263d9e0c_10 e).1, f check_3add263d9e0c_10.subject) :=
  ⟨recorded_iff check_3add263d9e0c_10 e, outcome_independent check_3add263d9e0c_10 e f⟩
example : tests check_3add263d9e0c_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第十七条（节选）　探索建立自贸试验区联动创新机制，选择省内条件成熟的重点开放平台和地区，建设自贸试验区联动创新发展区，推进政策联动、功能互补、优势叠加。
制度和政策行动的记录与成效分核
-/
def check_3add263d9e0c_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["探索"], "建立自贸试验区联动创新机制，选择省内条件成熟的重点开放平台和地区，建设自贸试验区联动创新发展区，推进政策联动、功能互补、优势叠加"⟩
theorem rule_3add263d9e0c_17 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_17 e).1 = .recorded ↔
      check_3add263d9e0c_17.verbs ≠ [] ∧ e.scope check_3add263d9e0c_17.context = .yes ∧
      e.sameSubject check_3add263d9e0c_17.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_17.verbs, e.measure v check_3add263d9e0c_17.subject = .yes) ∧
    review check_3add263d9e0c_17 {e with outcome := f} = ((review check_3add263d9e0c_17 e).1, f check_3add263d9e0c_17.subject) :=
  ⟨recorded_iff check_3add263d9e0c_17 e, outcome_independent check_3add263d9e0c_17 e f⟩
example : tests check_3add263d9e0c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二十七条（节选）　在自贸试验区实行国际贸易单一窗口服务模式，拓展符合自贸试验区创新发展的业务服务功能，提升口岸信息化水平。
制度和政策行动的记录与成效分核
-/
def check_3add263d9e0c_27 : Rule :=
  ⟨"在自贸试验区", ["实行"], "国际贸易单一窗口服务模式，拓展符合自贸试验区创新发展的业务服务功能，提升口岸信息化水平"⟩
theorem rule_3add263d9e0c_27 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_27 e).1 = .recorded ↔
      check_3add263d9e0c_27.verbs ≠ [] ∧ e.scope check_3add263d9e0c_27.context = .yes ∧
      e.sameSubject check_3add263d9e0c_27.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_27.verbs, e.measure v check_3add263d9e0c_27.subject = .yes) ∧
    review check_3add263d9e0c_27 {e with outcome := f} = ((review check_3add263d9e0c_27 e).1, f check_3add263d9e0c_27.subject) :=
  ⟨recorded_iff check_3add263d9e0c_27 e, outcome_independent check_3add263d9e0c_27 e f⟩
example : tests check_3add263d9e0c_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第四十一条（节选）　支持自贸试验区构建完善全球产业创新网络，建设协同创新中心、海外创新机构等，探索建设国别合作创新园区。
制度和政策行动的记录与成效分核
-/
def check_3add263d9e0c_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "自贸试验区构建完善全球产业创新网络，建设协同创新中心、海外创新机构等，探索建设国别合作创新园区"⟩
theorem rule_3add263d9e0c_41 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_41 e).1 = .recorded ↔
      check_3add263d9e0c_41.verbs ≠ [] ∧ e.scope check_3add263d9e0c_41.context = .yes ∧
      e.sameSubject check_3add263d9e0c_41.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_41.verbs, e.measure v check_3add263d9e0c_41.subject = .yes) ∧
    review check_3add263d9e0c_41 {e with outcome := f} = ((review check_3add263d9e0c_41 e).1, f check_3add263d9e0c_41.subject) :=
  ⟨recorded_iff check_3add263d9e0c_41 e, outcome_independent check_3add263d9e0c_41 e f⟩
example : tests check_3add263d9e0c_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第六十条（节选）　加强自贸试验区与“一带一路”沿线重点港口的监管合作，支持在中欧班列的关键物流节点建设保税监管场所。
制度和政策行动的记录与成效分核
-/
def check_3add263d9e0c_60 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "自贸试验区与“一带一路”沿线重点港口的监管合作，支持在中欧班列的关键物流节点建设保税监管场所"⟩
theorem rule_3add263d9e0c_60 (e : Evidence) (f : String → Fact) :
    ((review check_3add263d9e0c_60 e).1 = .recorded ↔
      check_3add263d9e0c_60.verbs ≠ [] ∧ e.scope check_3add263d9e0c_60.context = .yes ∧
      e.sameSubject check_3add263d9e0c_60.subject = .yes ∧
      ∀ v ∈ check_3add263d9e0c_60.verbs, e.measure v check_3add263d9e0c_60.subject = .yes) ∧
    review check_3add263d9e0c_60 {e with outcome := f} = ((review check_3add263d9e0c_60 e).1, f check_3add263d9e0c_60.subject) :=
  ⟨recorded_iff check_3add263d9e0c_60 e, outcome_independent check_3add263d9e0c_60 e f⟩
example : tests check_3add263d9e0c_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三十八条（节选）　鼓励境内外相关机构在试验区设立技术转移、技术培训、成果转化、企业孵化等科学技术服务机构。
制度和政策行动的记录与成效分核
-/
def check_7fc69fc23cde_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "境内外相关机构在试验区设立技术转移、技术培训、成果转化、企业孵化等科学技术服务机构"⟩
theorem rule_7fc69fc23cde_38 (e : Evidence) (f : String → Fact) :
    ((review check_7fc69fc23cde_38 e).1 = .recorded ↔
      check_7fc69fc23cde_38.verbs ≠ [] ∧ e.scope check_7fc69fc23cde_38.context = .yes ∧
      e.sameSubject check_7fc69fc23cde_38.subject = .yes ∧
      ∀ v ∈ check_7fc69fc23cde_38.verbs, e.measure v check_7fc69fc23cde_38.subject = .yes) ∧
    review check_7fc69fc23cde_38 {e with outcome := f} = ((review check_7fc69fc23cde_38 e).1, f check_7fc69fc23cde_38.subject) :=
  ⟨recorded_iff check_7fc69fc23cde_38 e, outcome_independent check_7fc69fc23cde_38 e f⟩
example : tests check_7fc69fc23cde_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四十二条（节选）　试验区探索实行与台湾地区人员往来更加开放、便利的出入境管理措施。
制度和政策行动的记录与成效分核
-/
def check_7fc69fc23cde_42 : Rule :=
  ⟨"试验区", ["探索"], "实行与台湾地区人员往来更加开放、便利的出入境管理措施"⟩
theorem rule_7fc69fc23cde_42 (e : Evidence) (f : String → Fact) :
    ((review check_7fc69fc23cde_42 e).1 = .recorded ↔
      check_7fc69fc23cde_42.verbs ≠ [] ∧ e.scope check_7fc69fc23cde_42.context = .yes ∧
      e.sameSubject check_7fc69fc23cde_42.subject = .yes ∧
      ∀ v ∈ check_7fc69fc23cde_42.verbs, e.measure v check_7fc69fc23cde_42.subject = .yes) ∧
    review check_7fc69fc23cde_42 {e with outcome := f} = ((review check_7fc69fc23cde_42 e).1, f check_7fc69fc23cde_42.subject) :=
  ⟨recorded_iff check_7fc69fc23cde_42 e, outcome_independent check_7fc69fc23cde_42 e f⟩
example : tests check_7fc69fc23cde_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第五十条（节选）　试验区支持培育和发展专业化、国际化的律师事务所以及调解、公证、鉴定等法律服务机构。
制度和政策行动的记录与成效分核
-/
def check_7fc69fc23cde_50 : Rule :=
  ⟨"试验区", ["支持"], "培育和发展专业化、国际化的律师事务所以及调解、公证、鉴定等法律服务机构"⟩
theorem rule_7fc69fc23cde_50 (e : Evidence) (f : String → Fact) :
    ((review check_7fc69fc23cde_50 e).1 = .recorded ↔
      check_7fc69fc23cde_50.verbs ≠ [] ∧ e.scope check_7fc69fc23cde_50.context = .yes ∧
      e.sameSubject check_7fc69fc23cde_50.subject = .yes ∧
      ∀ v ∈ check_7fc69fc23cde_50.verbs, e.measure v check_7fc69fc23cde_50.subject = .yes) ∧
    review check_7fc69fc23cde_50 {e with outcome := f} = ((review check_7fc69fc23cde_50 e).1, f check_7fc69fc23cde_50.subject) :=
  ⟨recorded_iff check_7fc69fc23cde_50 e, outcome_independent check_7fc69fc23cde_50 e f⟩
example : tests check_7fc69fc23cde_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五十九条（节选）　海域使用权实行分级登记。
制度和政策行动的记录与成效分核
-/
def check_4b6702646b86_59 : Rule :=
  ⟨"海域使用权", ["实行"], "分级登记"⟩
theorem rule_4b6702646b86_59 (e : Evidence) (f : String → Fact) :
    ((review check_4b6702646b86_59 e).1 = .recorded ↔
      check_4b6702646b86_59.verbs ≠ [] ∧ e.scope check_4b6702646b86_59.context = .yes ∧
      e.sameSubject check_4b6702646b86_59.subject = .yes ∧
      ∀ v ∈ check_4b6702646b86_59.verbs, e.measure v check_4b6702646b86_59.subject = .yes) ∧
    review check_4b6702646b86_59 {e with outcome := f} = ((review check_4b6702646b86_59 e).1, f check_4b6702646b86_59.subject) :=
  ⟨recorded_iff check_4b6702646b86_59 e, outcome_independent check_4b6702646b86_59 e f⟩
example : tests check_4b6702646b86_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第四十八条（节选）　支持科研机构、高等学校、医疗机构和企业等运用现代科学技术和传统中医药研究方法，开展中医药基础理论、诊疗技术、疗效评价和中医药标准化建设等系统研究，鼓励多学科交叉融合、协同创新。
制度和政策行动的记录与成效分核
-/
def check_ce5961234a58_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "科研机构、高等学校、医疗机构和企业等运用现代科学技术和传统中医药研究方法，开展中医药基础理论、诊疗技术、疗效评价和中医药标准化建设等系统研究，鼓励多学科交叉融合、协同创新"⟩
theorem rule_ce5961234a58_48 (e : Evidence) (f : String → Fact) :
    ((review check_ce5961234a58_48 e).1 = .recorded ↔
      check_ce5961234a58_48.verbs ≠ [] ∧ e.scope check_ce5961234a58_48.context = .yes ∧
      e.sameSubject check_ce5961234a58_48.subject = .yes ∧
      ∀ v ∈ check_ce5961234a58_48.verbs, e.measure v check_ce5961234a58_48.subject = .yes) ∧
    review check_ce5961234a58_48 {e with outcome := f} = ((review check_ce5961234a58_48 e).1, f check_ce5961234a58_48.subject) :=
  ⟨recorded_iff check_ce5961234a58_48 e, outcome_independent check_ce5961234a58_48 e f⟩
example : tests check_ce5961234a58_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第十条（节选）　乡镇人民代表大会举行会议时，设立预算审查委员会、议案审查委员会，在主席团领导下承担预算决算审查、议案审查的具体工作，提出审查意见。
制度和政策行动的记录与成效分核
-/
def check_b2708d2804de_10 : Rule :=
  ⟨"乡镇人民代表大会举行会议时，", ["设立"], "预算审查委员会、议案审查委员会，在主席团领导下承担预算决算审查、议案审查的具体工作，提出审查意见"⟩
theorem rule_b2708d2804de_10 (e : Evidence) (f : String → Fact) :
    ((review check_b2708d2804de_10 e).1 = .recorded ↔
      check_b2708d2804de_10.verbs ≠ [] ∧ e.scope check_b2708d2804de_10.context = .yes ∧
      e.sameSubject check_b2708d2804de_10.subject = .yes ∧
      ∀ v ∈ check_b2708d2804de_10.verbs, e.measure v check_b2708d2804de_10.subject = .yes) ∧
    review check_b2708d2804de_10 {e with outcome := f} = ((review check_b2708d2804de_10 e).1, f check_b2708d2804de_10.subject) :=
  ⟨recorded_iff check_b2708d2804de_10 e, outcome_independent check_b2708d2804de_10 e f⟩
example : tests check_b2708d2804de_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第三条（节选）　省产研院改革发展坚持中国共产党的领导，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，坚持充分发挥市场在创新资源配置中的决定性作用、更好发挥政府作用，强化科技同经济对接、创新成果同产业对接、创新项目同现实生产力对接、研发人员创新劳动同其利益收入对接，形成有利于出创新成果、有利于创新成果产业化的新机制。
制度和政策行动的记录与成效分核
-/
def check_ac22b8742974_3 : Rule :=
  ⟨"省产研院改革发展", ["坚持"], "中国共产党的领导，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，坚持充分发挥市场在创新资源配置中的决定性作用、更好发挥政府作用，强化科技同经济对接、创新成果同产业对接、创新项目同现实生产力对接、研发人员创新劳动同其利益收入对接，形成有利于出创新成果、有利于创新成果产业化的新机制"⟩
theorem rule_ac22b8742974_3 (e : Evidence) (f : String → Fact) :
    ((review check_ac22b8742974_3 e).1 = .recorded ↔
      check_ac22b8742974_3.verbs ≠ [] ∧ e.scope check_ac22b8742974_3.context = .yes ∧
      e.sameSubject check_ac22b8742974_3.subject = .yes ∧
      ∀ v ∈ check_ac22b8742974_3.verbs, e.measure v check_ac22b8742974_3.subject = .yes) ∧
    review check_ac22b8742974_3 {e with outcome := f} = ((review check_ac22b8742974_3 e).1, f check_ac22b8742974_3.subject) :=
  ⟨recorded_iff check_ac22b8742974_3 e, outcome_independent check_ac22b8742974_3 e f⟩
example : tests check_ac22b8742974_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二十六条（节选）　对省产研院及其参与举办的、省产研院公司控股的专业研究机构的职务科技成果，探索建立单列管理制度，不纳入国有资产保值增值考核范围。
制度和政策行动的记录与成效分核
-/
def check_ac22b8742974_26 : Rule :=
  ⟨"对省产研院及其参与举办的、省产研院公司控股的专业研究机构的职务科技成果，", ["探索"], "建立单列管理制度，不纳入国有资产保值增值考核范围"⟩
theorem rule_ac22b8742974_26 (e : Evidence) (f : String → Fact) :
    ((review check_ac22b8742974_26 e).1 = .recorded ↔
      check_ac22b8742974_26.verbs ≠ [] ∧ e.scope check_ac22b8742974_26.context = .yes ∧
      e.sameSubject check_ac22b8742974_26.subject = .yes ∧
      ∀ v ∈ check_ac22b8742974_26.verbs, e.measure v check_ac22b8742974_26.subject = .yes) ∧
    review check_ac22b8742974_26 {e with outcome := f} = ((review check_ac22b8742974_26 e).1, f check_ac22b8742974_26.subject) :=
  ⟨recorded_iff check_ac22b8742974_26 e, outcome_independent check_ac22b8742974_26 e f⟩
example : tests check_ac22b8742974_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第七条（节选）　公民有生育的权利，有依法实行计划生育的义务。
制度和政策行动的记录与成效分核
-/
def check_eb2e8e50a99c_7 : Rule :=
  ⟨"公民有生育的权利，有依法", ["实行"], "计划生育的义务"⟩
theorem rule_eb2e8e50a99c_7 (e : Evidence) (f : String → Fact) :
    ((review check_eb2e8e50a99c_7 e).1 = .recorded ↔
      check_eb2e8e50a99c_7.verbs ≠ [] ∧ e.scope check_eb2e8e50a99c_7.context = .yes ∧
      e.sameSubject check_eb2e8e50a99c_7.subject = .yes ∧
      ∀ v ∈ check_eb2e8e50a99c_7.verbs, e.measure v check_eb2e8e50a99c_7.subject = .yes) ∧
    review check_eb2e8e50a99c_7 {e with outcome := f} = ((review check_eb2e8e50a99c_7 e).1, f check_eb2e8e50a99c_7.subject) :=
  ⟨recorded_iff check_eb2e8e50a99c_7 e, outcome_independent check_eb2e8e50a99c_7 e f⟩
example : tests check_eb2e8e50a99c_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第十九条（节选）　常务委员会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席会议的人员履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_4ed353778875_19 : Rule :=
  ⟨"常务委员会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席会议的人员履职提供便利和服务"⟩
theorem rule_4ed353778875_19 (e : Evidence) (f : String → Fact) :
    ((review check_4ed353778875_19 e).1 = .recorded ↔
      check_4ed353778875_19.verbs ≠ [] ∧ e.scope check_4ed353778875_19.context = .yes ∧
      e.sameSubject check_4ed353778875_19.subject = .yes ∧
      ∀ v ∈ check_4ed353778875_19.verbs, e.measure v check_4ed353778875_19.subject = .yes) ∧
    review check_4ed353778875_19 {e with outcome := f} = ((review check_4ed353778875_19 e).1, f check_4ed353778875_19.subject) :=
  ⟨recorded_iff check_4ed353778875_19 e, outcome_independent check_4ed353778875_19 e f⟩
example : tests check_4ed353778875_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第四十七条（节选）　统筹各类空间性规划，推进各类相关规划数据衔接或者整合，消除规划冲突。
制度和政策行动的记录与成效分核
-/
def check_db1269d466ad_47 : Rule :=
  ⟨"统筹各类空间性规划，", ["推进"], "各类相关规划数据衔接或者整合，消除规划冲突"⟩
theorem rule_db1269d466ad_47 (e : Evidence) (f : String → Fact) :
    ((review check_db1269d466ad_47 e).1 = .recorded ↔
      check_db1269d466ad_47.verbs ≠ [] ∧ e.scope check_db1269d466ad_47.context = .yes ∧
      e.sameSubject check_db1269d466ad_47.subject = .yes ∧
      ∀ v ∈ check_db1269d466ad_47.verbs, e.measure v check_db1269d466ad_47.subject = .yes) ∧
    review check_db1269d466ad_47 {e with outcome := f} = ((review check_db1269d466ad_47 e).1, f check_db1269d466ad_47.subject) :=
  ⟨recorded_iff check_db1269d466ad_47 e, outcome_independent check_db1269d466ad_47 e f⟩
example : tests check_db1269d466ad_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第八条（节选）　本省尊重、维护和保障科技成果转化中各方主体的合法权益，深化职务科技成果赋权改革。
制度和政策行动的记录与成效分核
-/
def check_dffa907e08c8_8 : Rule :=
  ⟨"本省尊重、维护和保障科技成果转化中各方主体的合法权益，", ["深化"], "职务科技成果赋权改革"⟩
theorem rule_dffa907e08c8_8 (e : Evidence) (f : String → Fact) :
    ((review check_dffa907e08c8_8 e).1 = .recorded ↔
      check_dffa907e08c8_8.verbs ≠ [] ∧ e.scope check_dffa907e08c8_8.context = .yes ∧
      e.sameSubject check_dffa907e08c8_8.subject = .yes ∧
      ∀ v ∈ check_dffa907e08c8_8.verbs, e.measure v check_dffa907e08c8_8.subject = .yes) ∧
    review check_dffa907e08c8_8 {e with outcome := f} = ((review check_dffa907e08c8_8 e).1, f check_dffa907e08c8_8.subject) :=
  ⟨recorded_iff check_dffa907e08c8_8 e, outcome_independent check_dffa907e08c8_8 e f⟩
example : tests check_dffa907e08c8_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第三十七条（节选）　支持江苏省产业技术研究院立足科技体制改革试验田定位，赋予其科技体制改革的自主权，按照市场机制组建研究开发平台、技术创新联盟、创新联合体等，依法设立长存续期限的科技成果转化基金，创新前沿科技成果产业化机制，强化科技同经济对接、创新成果同产业对接、创新项目同现实生产力对接、研究开发人员创新劳动同其利益收入对接，形成有利于出创新成果、有利于创新成果产业化的新机制。
制度和政策行动的记录与成效分核
-/
def check_dffa907e08c8_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "江苏省产业技术研究院立足科技体制改革试验田定位，赋予其科技体制改革的自主权，按照市场机制组建研究开发平台、技术创新联盟、创新联合体等，依法设立长存续期限的科技成果转化基金，创新前沿科技成果产业化机制，强化科技同经济对接、创新成果同产业对接、创新项目同现实生产力对接、研究开发人员创新劳动同其利益收入对接，形成有利于出创新成果、有利于创新成果产业化的新机制"⟩
theorem rule_dffa907e08c8_37 (e : Evidence) (f : String → Fact) :
    ((review check_dffa907e08c8_37 e).1 = .recorded ↔
      check_dffa907e08c8_37.verbs ≠ [] ∧ e.scope check_dffa907e08c8_37.context = .yes ∧
      e.sameSubject check_dffa907e08c8_37.subject = .yes ∧
      ∀ v ∈ check_dffa907e08c8_37.verbs, e.measure v check_dffa907e08c8_37.subject = .yes) ∧
    review check_dffa907e08c8_37 {e with outcome := f} = ((review check_dffa907e08c8_37 e).1, f check_dffa907e08c8_37.subject) :=
  ⟨recorded_iff check_dffa907e08c8_37 e, outcome_independent check_dffa907e08c8_37 e f⟩
example : tests check_dffa907e08c8_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第二十五条（节选）　本省与上海市、浙江省共同推进示范区基础设施互联互通，加强示范区电力、水利、燃气、供排水、交通、通信网络等基础设施建设，建立跨区域一体化基础设施网络体系。
制度和政策行动的记录与成效分核
-/
def check_49cd1e9671ef_25 : Rule :=
  ⟨"本省与上海市、浙江省共同", ["推进"], "示范区基础设施互联互通，加强示范区电力、水利、燃气、供排水、交通、通信网络等基础设施建设，建立跨区域一体化基础设施网络体系"⟩
theorem rule_49cd1e9671ef_25 (e : Evidence) (f : String → Fact) :
    ((review check_49cd1e9671ef_25 e).1 = .recorded ↔
      check_49cd1e9671ef_25.verbs ≠ [] ∧ e.scope check_49cd1e9671ef_25.context = .yes ∧
      e.sameSubject check_49cd1e9671ef_25.subject = .yes ∧
      ∀ v ∈ check_49cd1e9671ef_25.verbs, e.measure v check_49cd1e9671ef_25.subject = .yes) ∧
    review check_49cd1e9671ef_25 {e with outcome := f} = ((review check_49cd1e9671ef_25 e).1, f check_49cd1e9671ef_25.subject) :=
  ⟨recorded_iff check_49cd1e9671ef_25 e, outcome_independent check_49cd1e9671ef_25 e f⟩
example : tests check_49cd1e9671ef_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二十一条（节选）　支持宜兴市重点发展应用于新能源、国防科技、节能环保、矿物开采等领域的先进陶瓷产业，建设先进陶瓷产业集聚区，培育具有核心竞争力的先进陶瓷产业集群，推动先进陶瓷产业集群与境内外其他产业集群融合联动发展。
制度和政策行动的记录与成效分核
-/
def check_31fb58e69907_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "宜兴市重点发展应用于新能源、国防科技、节能环保、矿物开采等领域的先进陶瓷产业，建设先进陶瓷产业集聚区，培育具有核心竞争力的先进陶瓷产业集群，推动先进陶瓷产业集群与境内外其他产业集群融合联动发展"⟩
theorem rule_31fb58e69907_21 (e : Evidence) (f : String → Fact) :
    ((review check_31fb58e69907_21 e).1 = .recorded ↔
      check_31fb58e69907_21.verbs ≠ [] ∧ e.scope check_31fb58e69907_21.context = .yes ∧
      e.sameSubject check_31fb58e69907_21.subject = .yes ∧
      ∀ v ∈ check_31fb58e69907_21.verbs, e.measure v check_31fb58e69907_21.subject = .yes) ∧
    review check_31fb58e69907_21 {e with outcome := f} = ((review check_31fb58e69907_21 e).1, f check_31fb58e69907_21.subject) :=
  ⟨recorded_iff check_31fb58e69907_21 e, outcome_independent check_31fb58e69907_21 e f⟩
example : tests check_31fb58e69907_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第三条（节选）　公共交通治安管理坚持以人为本、安全第一、预防为主、综合治理的原则。
制度和政策行动的记录与成效分核
-/
def check_fc8eb89f6135_3 : Rule :=
  ⟨"公共交通治安管理", ["坚持"], "以人为本、安全第一、预防为主、综合治理的原则"⟩
theorem rule_fc8eb89f6135_3 (e : Evidence) (f : String → Fact) :
    ((review check_fc8eb89f6135_3 e).1 = .recorded ↔
      check_fc8eb89f6135_3.verbs ≠ [] ∧ e.scope check_fc8eb89f6135_3.context = .yes ∧
      e.sameSubject check_fc8eb89f6135_3.subject = .yes ∧
      ∀ v ∈ check_fc8eb89f6135_3.verbs, e.measure v check_fc8eb89f6135_3.subject = .yes) ∧
    review check_fc8eb89f6135_3 {e with outcome := f} = ((review check_fc8eb89f6135_3 e).1, f check_fc8eb89f6135_3.subject) :=
  ⟨recorded_iff check_fc8eb89f6135_3 e, outcome_independent check_fc8eb89f6135_3 e f⟩
example : tests check_fc8eb89f6135_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第三条（节选）　公共场所治安管理实行属地管理，坚持预防为主、防治结合，突出重点、分类管理。
制度和政策行动的记录与成效分核
-/
def check_7932f6c1a851_3 : Rule :=
  ⟨"公共场所治安管理", ["实行"], "属地管理，坚持预防为主、防治结合，突出重点、分类管理"⟩
theorem rule_7932f6c1a851_3 (e : Evidence) (f : String → Fact) :
    ((review check_7932f6c1a851_3 e).1 = .recorded ↔
      check_7932f6c1a851_3.verbs ≠ [] ∧ e.scope check_7932f6c1a851_3.context = .yes ∧
      e.sameSubject check_7932f6c1a851_3.subject = .yes ∧
      ∀ v ∈ check_7932f6c1a851_3.verbs, e.measure v check_7932f6c1a851_3.subject = .yes) ∧
    review check_7932f6c1a851_3 {e with outcome := f} = ((review check_7932f6c1a851_3 e).1, f check_7932f6c1a851_3.subject) :=
  ⟨recorded_iff check_7932f6c1a851_3 e, outcome_independent check_7932f6c1a851_3 e f⟩
example : tests check_7932f6c1a851_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第五十三条（节选）　支持医疗卫生机构与养老机构签订合作协议，促进资源共享与服务衔接，通过预约就诊、上门巡诊等方式，为老年人享受多种形式的医养结合服务提供便利。
制度和政策行动的记录与成效分核
-/
def check_56e31841522b_53 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "医疗卫生机构与养老机构签订合作协议，促进资源共享与服务衔接，通过预约就诊、上门巡诊等方式，为老年人享受多种形式的医养结合服务提供便利"⟩
theorem rule_56e31841522b_53 (e : Evidence) (f : String → Fact) :
    ((review check_56e31841522b_53 e).1 = .recorded ↔
      check_56e31841522b_53.verbs ≠ [] ∧ e.scope check_56e31841522b_53.context = .yes ∧
      e.sameSubject check_56e31841522b_53.subject = .yes ∧
      ∀ v ∈ check_56e31841522b_53.verbs, e.measure v check_56e31841522b_53.subject = .yes) ∧
    review check_56e31841522b_53 {e with outcome := f} = ((review check_56e31841522b_53 e).1, f check_56e31841522b_53.subject) :=
  ⟨recorded_iff check_56e31841522b_53 e, outcome_independent check_56e31841522b_53 e f⟩
example : tests check_56e31841522b_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第八条（节选）　对农业生态环境保护和污染防治，实行预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
制度和政策行动的记录与成效分核
-/
def check_65d92ce3a959_8 : Rule :=
  ⟨"对农业生态环境保护和污染防治，", ["实行"], "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_65d92ce3a959_8 (e : Evidence) (f : String → Fact) :
    ((review check_65d92ce3a959_8 e).1 = .recorded ↔
      check_65d92ce3a959_8.verbs ≠ [] ∧ e.scope check_65d92ce3a959_8.context = .yes ∧
      e.sameSubject check_65d92ce3a959_8.subject = .yes ∧
      ∀ v ∈ check_65d92ce3a959_8.verbs, e.measure v check_65d92ce3a959_8.subject = .yes) ∧
    review check_65d92ce3a959_8 {e with outcome := f} = ((review check_65d92ce3a959_8 e).1, f check_65d92ce3a959_8.subject) :=
  ⟨recorded_iff check_65d92ce3a959_8 e, outcome_independent check_65d92ce3a959_8 e f⟩
example : tests check_65d92ce3a959_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第三十一条（节选）　本省建立罕见病用药保障机制。
制度和政策行动的记录与成效分核
-/
def check_270edf5e71bd_31 : Rule :=
  ⟨"本省", ["建立"], "罕见病用药保障机制"⟩
theorem rule_270edf5e71bd_31 (e : Evidence) (f : String → Fact) :
    ((review check_270edf5e71bd_31 e).1 = .recorded ↔
      check_270edf5e71bd_31.verbs ≠ [] ∧ e.scope check_270edf5e71bd_31.context = .yes ∧
      e.sameSubject check_270edf5e71bd_31.subject = .yes ∧
      ∀ v ∈ check_270edf5e71bd_31.verbs, e.measure v check_270edf5e71bd_31.subject = .yes) ∧
    review check_270edf5e71bd_31 {e with outcome := f} = ((review check_270edf5e71bd_31 e).1, f check_270edf5e71bd_31.subject) :=
  ⟨recorded_iff check_270edf5e71bd_31 e, outcome_independent check_270edf5e71bd_31 e f⟩
example : tests check_270edf5e71bd_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第二条（节选）　人事任免工作坚持中国共产党的领导，坚持民主集中制，坚持严格依法办事，实现党管干部原则与人大常委会依法行使任免权相统一。
制度和政策行动的记录与成效分核
-/
def check_b945cfbd49e3_2 : Rule :=
  ⟨"人事任免工作", ["坚持"], "中国共产党的领导，坚持民主集中制，坚持严格依法办事，实现党管干部原则与人大常委会依法行使任免权相统一"⟩
theorem rule_b945cfbd49e3_2 (e : Evidence) (f : String → Fact) :
    ((review check_b945cfbd49e3_2 e).1 = .recorded ↔
      check_b945cfbd49e3_2.verbs ≠ [] ∧ e.scope check_b945cfbd49e3_2.context = .yes ∧
      e.sameSubject check_b945cfbd49e3_2.subject = .yes ∧
      ∀ v ∈ check_b945cfbd49e3_2.verbs, e.measure v check_b945cfbd49e3_2.subject = .yes) ∧
    review check_b945cfbd49e3_2 {e with outcome := f} = ((review check_b945cfbd49e3_2 e).1, f check_b945cfbd49e3_2.subject) :=
  ⟨recorded_iff check_b945cfbd49e3_2 e, outcome_independent check_b945cfbd49e3_2 e f⟩
example : tests check_b945cfbd49e3_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第三条（节选）　宗教工作坚持中国共产党的领导，贯彻党的宗教工作方针政策，积极引导各宗教坚持中国化方向，践行社会主义核心价值观，弘扬中华优秀传统文化，与社会主义社会相适应。
制度和政策行动的记录与成效分核
-/
def check_35d9f85b351c_3 : Rule :=
  ⟨"宗教工作", ["坚持"], "中国共产党的领导，贯彻党的宗教工作方针政策，积极引导各宗教坚持中国化方向，践行社会主义核心价值观，弘扬中华优秀传统文化，与社会主义社会相适应"⟩
theorem rule_35d9f85b351c_3 (e : Evidence) (f : String → Fact) :
    ((review check_35d9f85b351c_3 e).1 = .recorded ↔
      check_35d9f85b351c_3.verbs ≠ [] ∧ e.scope check_35d9f85b351c_3.context = .yes ∧
      e.sameSubject check_35d9f85b351c_3.subject = .yes ∧
      ∀ v ∈ check_35d9f85b351c_3.verbs, e.measure v check_35d9f85b351c_3.subject = .yes) ∧
    review check_35d9f85b351c_3 {e with outcome := f} = ((review check_35d9f85b351c_3 e).1, f check_35d9f85b351c_3.subject) :=
  ⟨recorded_iff check_35d9f85b351c_3 e, outcome_independent check_35d9f85b351c_3 e f⟩
example : tests check_35d9f85b351c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第二十三条（节选）　代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，以及本级人民代表大会常务委员会或者乡级人民代表大会主席团重点工作安排，开展专题调研。
制度和政策行动的记录与成效分核
-/
def check_082aca1a2496_23 : Rule :=
  ⟨"代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题、重大事项，以及本级人民代表大会常务委员会或者乡级人民代表大会主席团重点工作安排，", ["开展"], "专题调研"⟩
theorem rule_082aca1a2496_23 (e : Evidence) (f : String → Fact) :
    ((review check_082aca1a2496_23 e).1 = .recorded ↔
      check_082aca1a2496_23.verbs ≠ [] ∧ e.scope check_082aca1a2496_23.context = .yes ∧
      e.sameSubject check_082aca1a2496_23.subject = .yes ∧
      ∀ v ∈ check_082aca1a2496_23.verbs, e.measure v check_082aca1a2496_23.subject = .yes) ∧
    review check_082aca1a2496_23 {e with outcome := f} = ((review check_082aca1a2496_23 e).1, f check_082aca1a2496_23.subject) :=
  ⟨recorded_iff check_082aca1a2496_23 e, outcome_independent check_082aca1a2496_23 e f⟩
example : tests check_082aca1a2496_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第四条（节选）　村民委员会工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
制度和政策行动的记录与成效分核
-/
def check_390bd60ff713_4 : Rule :=
  ⟨"村民委员会工作", ["坚持"], "中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合"⟩
theorem rule_390bd60ff713_4 (e : Evidence) (f : String → Fact) :
    ((review check_390bd60ff713_4 e).1 = .recorded ↔
      check_390bd60ff713_4.verbs ≠ [] ∧ e.scope check_390bd60ff713_4.context = .yes ∧
      e.sameSubject check_390bd60ff713_4.subject = .yes ∧
      ∀ v ∈ check_390bd60ff713_4.verbs, e.measure v check_390bd60ff713_4.subject = .yes) ∧
    review check_390bd60ff713_4 {e with outcome := f} = ((review check_390bd60ff713_4 e).1, f check_390bd60ff713_4.subject) :=
  ⟨recorded_iff check_390bd60ff713_4 e, outcome_independent check_390bd60ff713_4 e f⟩
example : tests check_390bd60ff713_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第三条（节选）　本省把就业放在经济社会发展的优先位置，实施就业优先战略和积极就业政策，坚持劳动者自主就业、市场调节就业、政府促进就业和鼓励创业的方针，多渠道稳定和扩大就业，提高就业质量。
制度和政策行动的记录与成效分核
-/
def check_496d2491ef89_3 : Rule :=
  ⟨"本省把就业放在经济社会发展的优先位置，实施就业优先战略和积极就业政策，", ["坚持"], "劳动者自主就业、市场调节就业、政府促进就业和鼓励创业的方针，多渠道稳定和扩大就业，提高就业质量"⟩
theorem rule_496d2491ef89_3 (e : Evidence) (f : String → Fact) :
    ((review check_496d2491ef89_3 e).1 = .recorded ↔
      check_496d2491ef89_3.verbs ≠ [] ∧ e.scope check_496d2491ef89_3.context = .yes ∧
      e.sameSubject check_496d2491ef89_3.subject = .yes ∧
      ∀ v ∈ check_496d2491ef89_3.verbs, e.measure v check_496d2491ef89_3.subject = .yes) ∧
    review check_496d2491ef89_3 {e with outcome := f} = ((review check_496d2491ef89_3 e).1, f check_496d2491ef89_3.subject) :=
  ⟨recorded_iff check_496d2491ef89_3 e, outcome_independent check_496d2491ef89_3 e f⟩
example : tests check_496d2491ef89_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第十二条（节选）　发展数字经济产业，推动数字技术和实体经济深度融合，推进传统线下业态数字化转型赋能，引导和规范平台经济等新产业新业态新商业模式健康发展，创造更多数字经济领域就业机会。
制度和政策行动的记录与成效分核
-/
def check_496d2491ef89_12 : Rule :=
  ⟨"发展数字经济产业，", ["推动"], "数字技术和实体经济深度融合，推进传统线下业态数字化转型赋能，引导和规范平台经济等新产业新业态新商业模式健康发展，创造更多数字经济领域就业机会"⟩
theorem rule_496d2491ef89_12 (e : Evidence) (f : String → Fact) :
    ((review check_496d2491ef89_12 e).1 = .recorded ↔
      check_496d2491ef89_12.verbs ≠ [] ∧ e.scope check_496d2491ef89_12.context = .yes ∧
      e.sameSubject check_496d2491ef89_12.subject = .yes ∧
      ∀ v ∈ check_496d2491ef89_12.verbs, e.measure v check_496d2491ef89_12.subject = .yes) ∧
    review check_496d2491ef89_12 {e with outcome := f} = ((review check_496d2491ef89_12 e).1, f check_496d2491ef89_12.subject) :=
  ⟨recorded_iff check_496d2491ef89_12 e, outcome_independent check_496d2491ef89_12 e f⟩
example : tests check_496d2491ef89_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第五条（节选）　依托长三角区域合作机制，完善各领域配套措施、统一应用场景，推进跨区域业务协同，实现应用互通、证照互认。
制度和政策行动的记录与成效分核
-/
def check_a0f37e75dc86_5 : Rule :=
  ⟨"依托长三角区域合作机制，", ["完善"], "各领域配套措施、统一应用场景，推进跨区域业务协同，实现应用互通、证照互认"⟩
theorem rule_a0f37e75dc86_5 (e : Evidence) (f : String → Fact) :
    ((review check_a0f37e75dc86_5 e).1 = .recorded ↔
      check_a0f37e75dc86_5.verbs ≠ [] ∧ e.scope check_a0f37e75dc86_5.context = .yes ∧
      e.sameSubject check_a0f37e75dc86_5.subject = .yes ∧
      ∀ v ∈ check_a0f37e75dc86_5.verbs, e.measure v check_a0f37e75dc86_5.subject = .yes) ∧
    review check_a0f37e75dc86_5 {e with outcome := f} = ((review check_a0f37e75dc86_5 e).1, f check_a0f37e75dc86_5.subject) :=
  ⟨recorded_iff check_a0f37e75dc86_5 e, outcome_independent check_a0f37e75dc86_5 e f⟩
example : tests check_a0f37e75dc86_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第十六条（节选）　本省依托社会保障卡创新一卡通应用，拓展社会保障卡在经济社会领域的应用功能，推进在个人消费、社区服务、单位管理等场景应用，促进跨领域、跨行业集成应用。
制度和政策行动的记录与成效分核
-/
def check_a0f37e75dc86_16 : Rule :=
  ⟨"本省依托社会保障卡创新一卡通应用，拓展社会保障卡在经济社会领域的应用功能，", ["推进"], "在个人消费、社区服务、单位管理等场景应用，促进跨领域、跨行业集成应用"⟩
theorem rule_a0f37e75dc86_16 (e : Evidence) (f : String → Fact) :
    ((review check_a0f37e75dc86_16 e).1 = .recorded ↔
      check_a0f37e75dc86_16.verbs ≠ [] ∧ e.scope check_a0f37e75dc86_16.context = .yes ∧
      e.sameSubject check_a0f37e75dc86_16.subject = .yes ∧
      ∀ v ∈ check_a0f37e75dc86_16.verbs, e.measure v check_a0f37e75dc86_16.subject = .yes) ∧
    review check_a0f37e75dc86_16 {e with outcome := f} = ((review check_a0f37e75dc86_16 e).1, f check_a0f37e75dc86_16.subject) :=
  ⟨recorded_iff check_a0f37e75dc86_16 e, outcome_independent check_a0f37e75dc86_16 e f⟩
example : tests check_a0f37e75dc86_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第十七条（节选）　本省与上海市、浙江省、安徽省共同推进数字长三角建设，落实数字政府建设各项任务，促进长三角一卡通和长三角“一网通办”融合发展，扩大电子社会保障卡等电子证照应用领域，推动与全国其他地区的互通互认，不断提高长三角区域公共服务普惠化、便捷化水平。
制度和政策行动的记录与成效分核
-/
def check_a0f37e75dc86_17 : Rule :=
  ⟨"本省与上海市、浙江省、安徽省共同", ["推进"], "数字长三角建设，落实数字政府建设各项任务，促进长三角一卡通和长三角“一网通办”融合发展，扩大电子社会保障卡等电子证照应用领域，推动与全国其他地区的互通互认，不断提高长三角区域公共服务普惠化、便捷化水平"⟩
theorem rule_a0f37e75dc86_17 (e : Evidence) (f : String → Fact) :
    ((review check_a0f37e75dc86_17 e).1 = .recorded ↔
      check_a0f37e75dc86_17.verbs ≠ [] ∧ e.scope check_a0f37e75dc86_17.context = .yes ∧
      e.sameSubject check_a0f37e75dc86_17.subject = .yes ∧
      ∀ v ∈ check_a0f37e75dc86_17.verbs, e.measure v check_a0f37e75dc86_17.subject = .yes) ∧
    review check_a0f37e75dc86_17 {e with outcome := f} = ((review check_a0f37e75dc86_17 e).1, f check_a0f37e75dc86_17.subject) :=
  ⟨recorded_iff check_a0f37e75dc86_17 e, outcome_independent check_a0f37e75dc86_17 e f⟩
example : tests check_a0f37e75dc86_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第四十一条（节选）　推动逐步建立保障公平的数据要素收益分配机制，完善数据要素收益的再分配调节机制，采取措施激励数据价值创造和价值实现。
制度和政策行动的记录与成效分核
-/
def check_6b8312be9606_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "逐步建立保障公平的数据要素收益分配机制，完善数据要素收益的再分配调节机制，采取措施激励数据价值创造和价值实现"⟩
theorem rule_6b8312be9606_41 (e : Evidence) (f : String → Fact) :
    ((review check_6b8312be9606_41 e).1 = .recorded ↔
      check_6b8312be9606_41.verbs ≠ [] ∧ e.scope check_6b8312be9606_41.context = .yes ∧
      e.sameSubject check_6b8312be9606_41.subject = .yes ∧
      ∀ v ∈ check_6b8312be9606_41.verbs, e.measure v check_6b8312be9606_41.subject = .yes) ∧
    review check_6b8312be9606_41 {e with outcome := f} = ((review check_6b8312be9606_41 e).1, f check_6b8312be9606_41.subject) :=
  ⟨recorded_iff check_6b8312be9606_41 e, outcome_independent check_6b8312be9606_41 e f⟩
example : tests check_6b8312be9606_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第六十一条（节选）　本省构建政府、企业、社会多方协同的数据安全治理模式，健全数据安全治理体系，强化数据安全技术支撑，将安全贯穿数据供给、流通、使用等全过程，以数据安全保障数据开发利用和产业发展。
制度和政策行动的记录与成效分核
-/
def check_6b8312be9606_61 : Rule :=
  ⟨"本省构建政府、企业、社会多方协同的数据安全治理模式，", ["健全"], "数据安全治理体系，强化数据安全技术支撑，将安全贯穿数据供给、流通、使用等全过程，以数据安全保障数据开发利用和产业发展"⟩
theorem rule_6b8312be9606_61 (e : Evidence) (f : String → Fact) :
    ((review check_6b8312be9606_61 e).1 = .recorded ↔
      check_6b8312be9606_61.verbs ≠ [] ∧ e.scope check_6b8312be9606_61.context = .yes ∧
      e.sameSubject check_6b8312be9606_61.subject = .yes ∧
      ∀ v ∈ check_6b8312be9606_61.verbs, e.measure v check_6b8312be9606_61.subject = .yes) ∧
    review check_6b8312be9606_61 {e with outcome := f} = ((review check_6b8312be9606_61 e).1, f check_6b8312be9606_61.subject) :=
  ⟨recorded_iff check_6b8312be9606_61 e, outcome_independent check_6b8312be9606_61 e f⟩
example : tests check_6b8312be9606_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第三十三条（节选）　文物利用坚持可持续利用的原则，弘扬优秀传统文化，改善城乡人居环境，推动社会经济发展。
制度和政策行动的记录与成效分核
-/
def check_42e7901bd425_33 : Rule :=
  ⟨"文物利用", ["坚持"], "可持续利用的原则，弘扬优秀传统文化，改善城乡人居环境，推动社会经济发展"⟩
theorem rule_42e7901bd425_33 (e : Evidence) (f : String → Fact) :
    ((review check_42e7901bd425_33 e).1 = .recorded ↔
      check_42e7901bd425_33.verbs ≠ [] ∧ e.scope check_42e7901bd425_33.context = .yes ∧
      e.sameSubject check_42e7901bd425_33.subject = .yes ∧
      ∀ v ∈ check_42e7901bd425_33.verbs, e.measure v check_42e7901bd425_33.subject = .yes) ∧
    review check_42e7901bd425_33 {e with outcome := f} = ((review check_42e7901bd425_33 e).1, f check_42e7901bd425_33.subject) :=
  ⟨recorded_iff check_42e7901bd425_33 e, outcome_independent check_42e7901bd425_33 e f⟩
example : tests check_42e7901bd425_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第三条（节选）　水上搜寻救助坚持以人为本，优先救助人命，尽力控制、减轻危害。
制度和政策行动的记录与成效分核
-/
def check_87c1b1e47fd8_3 : Rule :=
  ⟨"水上搜寻救助", ["坚持"], "以人为本，优先救助人命，尽力控制、减轻危害"⟩
theorem rule_87c1b1e47fd8_3 (e : Evidence) (f : String → Fact) :
    ((review check_87c1b1e47fd8_3 e).1 = .recorded ↔
      check_87c1b1e47fd8_3.verbs ≠ [] ∧ e.scope check_87c1b1e47fd8_3.context = .yes ∧
      e.sameSubject check_87c1b1e47fd8_3.subject = .yes ∧
      ∀ v ∈ check_87c1b1e47fd8_3.verbs, e.measure v check_87c1b1e47fd8_3.subject = .yes) ∧
    review check_87c1b1e47fd8_3 {e with outcome := f} = ((review check_87c1b1e47fd8_3 e).1, f check_87c1b1e47fd8_3.subject) :=
  ⟨recorded_iff check_87c1b1e47fd8_3 e, outcome_independent check_87c1b1e47fd8_3 e f⟩
example : tests check_87c1b1e47fd8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第四条（节选）　加强经营管理，实行有偿供水，开展多种生产经营；
制度和政策行动的记录与成效分核
-/
def check_09d692cefa33_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "经营管理，实行有偿供水，开展多种生产经营"⟩
theorem rule_09d692cefa33_4 (e : Evidence) (f : String → Fact) :
    ((review check_09d692cefa33_4 e).1 = .recorded ↔
      check_09d692cefa33_4.verbs ≠ [] ∧ e.scope check_09d692cefa33_4.context = .yes ∧
      e.sameSubject check_09d692cefa33_4.subject = .yes ∧
      ∀ v ∈ check_09d692cefa33_4.verbs, e.measure v check_09d692cefa33_4.subject = .yes) ∧
    review check_09d692cefa33_4 {e with outcome := f} = ((review check_09d692cefa33_4 e).1, f check_09d692cefa33_4.subject) :=
  ⟨recorded_iff check_09d692cefa33_4 e, outcome_independent check_09d692cefa33_4 e f⟩
example : tests check_09d692cefa33_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第三十四条（节选）　市、县人民政府可根据本条例，结合当地具体情况，制定水利工程管理实施办法。
制度和政策行动的记录与成效分核
-/
def check_09d692cefa33_34 : Rule :=
  ⟨"市、县人民政府可根据本条例，结合当地具体情况，", ["制定"], "水利工程管理实施办法"⟩
theorem rule_09d692cefa33_34 (e : Evidence) (f : String → Fact) :
    ((review check_09d692cefa33_34 e).1 = .recorded ↔
      check_09d692cefa33_34.verbs ≠ [] ∧ e.scope check_09d692cefa33_34.context = .yes ∧
      e.sameSubject check_09d692cefa33_34.subject = .yes ∧
      ∀ v ∈ check_09d692cefa33_34.verbs, e.measure v check_09d692cefa33_34.subject = .yes) ∧
    review check_09d692cefa33_34 {e with outcome := f} = ((review check_09d692cefa33_34 e).1, f check_09d692cefa33_34.subject) :=
  ⟨recorded_iff check_09d692cefa33_34 e, outcome_independent check_09d692cefa33_34 e f⟩
example : tests check_09d692cefa33_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第七条（节选）　全面实行河长制，落实河道管理保护地方主体责任，建立健全部门联动综合治理长效机制，统筹推进水资源保护、水污染防治、水环境治理、水生态修复，维护河道健康生命和河道公共安全，提升河道综合功能。
制度和政策行动的记录与成效分核
-/
def check_8acff79b0580_7 : Rule :=
  ⟨"全面", ["实行"], "河长制，落实河道管理保护地方主体责任，建立健全部门联动综合治理长效机制，统筹推进水资源保护、水污染防治、水环境治理、水生态修复，维护河道健康生命和河道公共安全，提升河道综合功能"⟩
theorem rule_8acff79b0580_7 (e : Evidence) (f : String → Fact) :
    ((review check_8acff79b0580_7 e).1 = .recorded ↔
      check_8acff79b0580_7.verbs ≠ [] ∧ e.scope check_8acff79b0580_7.context = .yes ∧
      e.sameSubject check_8acff79b0580_7.subject = .yes ∧
      ∀ v ∈ check_8acff79b0580_7.verbs, e.measure v check_8acff79b0580_7.subject = .yes) ∧
    review check_8acff79b0580_7 {e with outcome := f} = ((review check_8acff79b0580_7 e).1, f check_8acff79b0580_7.subject) :=
  ⟨recorded_iff check_8acff79b0580_7 e, outcome_independent check_8acff79b0580_7 e f⟩
example : tests check_8acff79b0580_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第三十二条（节选）　保护海岛以及周边海域生态系统，建立无居民海岛开发利用约束机制，优化利用有居民海岛，促进海岛自然资源合理利用。
制度和政策行动的记录与成效分核
-/
def check_0a7fe08d0cdf_32 : Rule :=
  ⟨"保护海岛以及周边海域生态系统，", ["建立"], "无居民海岛开发利用约束机制，优化利用有居民海岛，促进海岛自然资源合理利用"⟩
theorem rule_0a7fe08d0cdf_32 (e : Evidence) (f : String → Fact) :
    ((review check_0a7fe08d0cdf_32 e).1 = .recorded ↔
      check_0a7fe08d0cdf_32.verbs ≠ [] ∧ e.scope check_0a7fe08d0cdf_32.context = .yes ∧
      e.sameSubject check_0a7fe08d0cdf_32.subject = .yes ∧
      ∀ v ∈ check_0a7fe08d0cdf_32.verbs, e.measure v check_0a7fe08d0cdf_32.subject = .yes) ∧
    review check_0a7fe08d0cdf_32 {e with outcome := f} = ((review check_0a7fe08d0cdf_32 e).1, f check_0a7fe08d0cdf_32.subject) :=
  ⟨recorded_iff check_0a7fe08d0cdf_32 e, outcome_independent check_0a7fe08d0cdf_32 e f⟩
example : tests check_0a7fe08d0cdf_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第三十三条（节选）　保护与修复近岸海域、滩涂湿地和自然岸线，健全自然岸线保有率管控制度，系统开展海岸线整治，恢复生态湿地，拓展公众亲水岸线岸滩。
制度和政策行动的记录与成效分核
-/
def check_0a7fe08d0cdf_33 : Rule :=
  ⟨"保护与修复近岸海域、滩涂湿地和自然岸线，", ["健全"], "自然岸线保有率管控制度，系统开展海岸线整治，恢复生态湿地，拓展公众亲水岸线岸滩"⟩
theorem rule_0a7fe08d0cdf_33 (e : Evidence) (f : String → Fact) :
    ((review check_0a7fe08d0cdf_33 e).1 = .recorded ↔
      check_0a7fe08d0cdf_33.verbs ≠ [] ∧ e.scope check_0a7fe08d0cdf_33.context = .yes ∧
      e.sameSubject check_0a7fe08d0cdf_33.subject = .yes ∧
      ∀ v ∈ check_0a7fe08d0cdf_33.verbs, e.measure v check_0a7fe08d0cdf_33.subject = .yes) ∧
    review check_0a7fe08d0cdf_33 {e with outcome := f} = ((review check_0a7fe08d0cdf_33 e).1, f check_0a7fe08d0cdf_33.subject) :=
  ⟨recorded_iff check_0a7fe08d0cdf_33 e, outcome_independent check_0a7fe08d0cdf_33 e f⟩
example : tests check_0a7fe08d0cdf_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第四十六条（节选）　拓宽涉海企业创新直接融资渠道，支持符合条件的涉海企业发行债券和在国内外资本市场上市融资。
制度和政策行动的记录与成效分核
-/
def check_0a7fe08d0cdf_46 : Rule :=
  ⟨"拓宽涉海企业创新直接融资渠道，", ["支持"], "符合条件的涉海企业发行债券和在国内外资本市场上市融资"⟩
theorem rule_0a7fe08d0cdf_46 (e : Evidence) (f : String → Fact) :
    ((review check_0a7fe08d0cdf_46 e).1 = .recorded ↔
      check_0a7fe08d0cdf_46.verbs ≠ [] ∧ e.scope check_0a7fe08d0cdf_46.context = .yes ∧
      e.sameSubject check_0a7fe08d0cdf_46.subject = .yes ∧
      ∀ v ∈ check_0a7fe08d0cdf_46.verbs, e.measure v check_0a7fe08d0cdf_46.subject = .yes) ∧
    review check_0a7fe08d0cdf_46 {e with outcome := f} = ((review check_0a7fe08d0cdf_46 e).1, f check_0a7fe08d0cdf_46.subject) :=
  ⟨recorded_iff check_0a7fe08d0cdf_46 e, outcome_independent check_0a7fe08d0cdf_46 e f⟩
example : tests check_0a7fe08d0cdf_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三条（节选）　爱国卫生工作实行政府组织、部门协作、属地管理、全民参与、科学治理、社会监督的方针。
制度和政策行动的记录与成效分核
-/
def check_2229c3ad0e74_3 : Rule :=
  ⟨"爱国卫生工作", ["实行"], "政府组织、部门协作、属地管理、全民参与、科学治理、社会监督的方针"⟩
theorem rule_2229c3ad0e74_3 (e : Evidence) (f : String → Fact) :
    ((review check_2229c3ad0e74_3 e).1 = .recorded ↔
      check_2229c3ad0e74_3.verbs ≠ [] ∧ e.scope check_2229c3ad0e74_3.context = .yes ∧
      e.sameSubject check_2229c3ad0e74_3.subject = .yes ∧
      ∀ v ∈ check_2229c3ad0e74_3.verbs, e.measure v check_2229c3ad0e74_3.subject = .yes) ∧
    review check_2229c3ad0e74_3 {e with outcome := f} = ((review check_2229c3ad0e74_3 e).1, f check_2229c3ad0e74_3.subject) :=
  ⟨recorded_iff check_2229c3ad0e74_3 e, outcome_independent check_2229c3ad0e74_3 e f⟩
example : tests check_2229c3ad0e74_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第四十八条（节选）　爱国卫生监督考核实行属地管理和分级管理。
制度和政策行动的记录与成效分核
-/
def check_2229c3ad0e74_48 : Rule :=
  ⟨"爱国卫生监督考核", ["实行"], "属地管理和分级管理"⟩
theorem rule_2229c3ad0e74_48 (e : Evidence) (f : String → Fact) :
    ((review check_2229c3ad0e74_48 e).1 = .recorded ↔
      check_2229c3ad0e74_48.verbs ≠ [] ∧ e.scope check_2229c3ad0e74_48.context = .yes ∧
      e.sameSubject check_2229c3ad0e74_48.subject = .yes ∧
      ∀ v ∈ check_2229c3ad0e74_48.verbs, e.measure v check_2229c3ad0e74_48.subject = .yes) ∧
    review check_2229c3ad0e74_48 {e with outcome := f} = ((review check_2229c3ad0e74_48 e).1, f check_2229c3ad0e74_48.subject) :=
  ⟨recorded_iff check_2229c3ad0e74_48 e, outcome_independent check_2229c3ad0e74_48 e f⟩
example : tests check_2229c3ad0e74_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第三十九条（节选）　鼓励电力市场主体参与综合能源管理，引导能源服务企业为用户提供能效诊断、咨询等服务，满足多元化用能需求。
制度和政策行动的记录与成效分核
-/
def check_f19cabe5c762_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "电力市场主体参与综合能源管理，引导能源服务企业为用户提供能效诊断、咨询等服务，满足多元化用能需求"⟩
theorem rule_f19cabe5c762_39 (e : Evidence) (f : String → Fact) :
    ((review check_f19cabe5c762_39 e).1 = .recorded ↔
      check_f19cabe5c762_39.verbs ≠ [] ∧ e.scope check_f19cabe5c762_39.context = .yes ∧
      e.sameSubject check_f19cabe5c762_39.subject = .yes ∧
      ∀ v ∈ check_f19cabe5c762_39.verbs, e.measure v check_f19cabe5c762_39.subject = .yes) ∧
    review check_f19cabe5c762_39 {e with outcome := f} = ((review check_f19cabe5c762_39 e).1, f check_f19cabe5c762_39.subject) :=
  ⟨recorded_iff check_f19cabe5c762_39 e, outcome_independent check_f19cabe5c762_39 e f⟩
example : tests check_f19cabe5c762_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第三条（节选）　社会治安综合治理坚持打击和防范并举，治标和治本兼顾，重在治本的方针；
制度和政策行动的记录与成效分核
-/
def check_04dab6aed38c_3 : Rule :=
  ⟨"社会治安综合治理", ["坚持"], "打击和防范并举，治标和治本兼顾，重在治本的方针"⟩
theorem rule_04dab6aed38c_3 (e : Evidence) (f : String → Fact) :
    ((review check_04dab6aed38c_3 e).1 = .recorded ↔
      check_04dab6aed38c_3.verbs ≠ [] ∧ e.scope check_04dab6aed38c_3.context = .yes ∧
      e.sameSubject check_04dab6aed38c_3.subject = .yes ∧
      ∀ v ∈ check_04dab6aed38c_3.verbs, e.measure v check_04dab6aed38c_3.subject = .yes) ∧
    review check_04dab6aed38c_3 {e with outcome := f} = ((review check_04dab6aed38c_3 e).1, f check_04dab6aed38c_3.subject) :=
  ⟨recorded_iff check_04dab6aed38c_3 e, outcome_independent check_04dab6aed38c_3 e f⟩
example : tests check_04dab6aed38c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第三条（节选）　社区矫正工作坚持中国共产党的领导，实行党委政府统一领导、司法行政部门组织实施、有关部门密切配合、社会力量广泛参与、检察机关法律监督的领导体制和工作机制。
制度和政策行动的记录与成效分核
-/
def check_a6691669b07e_3 : Rule :=
  ⟨"社区矫正工作", ["坚持"], "中国共产党的领导，实行党委政府统一领导、司法行政部门组织实施、有关部门密切配合、社会力量广泛参与、检察机关法律监督的领导体制和工作机制"⟩
theorem rule_a6691669b07e_3 (e : Evidence) (f : String → Fact) :
    ((review check_a6691669b07e_3 e).1 = .recorded ↔
      check_a6691669b07e_3.verbs ≠ [] ∧ e.scope check_a6691669b07e_3.context = .yes ∧
      e.sameSubject check_a6691669b07e_3.subject = .yes ∧
      ∀ v ∈ check_a6691669b07e_3.verbs, e.measure v check_a6691669b07e_3.subject = .yes) ∧
    review check_a6691669b07e_3 {e with outcome := f} = ((review check_a6691669b07e_3 e).1, f check_a6691669b07e_3.subject) :=
  ⟨recorded_iff check_a6691669b07e_3 e, outcome_independent check_a6691669b07e_3 e f⟩
example : tests check_a6691669b07e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第四条（节选）　禁毒工作实行预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针。
制度和政策行动的记录与成效分核
-/
def check_e3534dd3b7ce_4 : Rule :=
  ⟨"禁毒工作", ["实行"], "预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针"⟩
theorem rule_e3534dd3b7ce_4 (e : Evidence) (f : String → Fact) :
    ((review check_e3534dd3b7ce_4 e).1 = .recorded ↔
      check_e3534dd3b7ce_4.verbs ≠ [] ∧ e.scope check_e3534dd3b7ce_4.context = .yes ∧
      e.sameSubject check_e3534dd3b7ce_4.subject = .yes ∧
      ∀ v ∈ check_e3534dd3b7ce_4.verbs, e.measure v check_e3534dd3b7ce_4.subject = .yes) ∧
    review check_e3534dd3b7ce_4 {e with outcome := f} = ((review check_e3534dd3b7ce_4 e).1, f check_e3534dd3b7ce_4.subject) :=
  ⟨recorded_iff check_e3534dd3b7ce_4 e, outcome_independent check_e3534dd3b7ce_4 e f⟩
example : tests check_e3534dd3b7ce_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第五条（节选）　禁毒工作实行政府统一领导，有关部门各负其责，社会广泛参与的工作机制。
制度和政策行动的记录与成效分核
-/
def check_e3534dd3b7ce_5 : Rule :=
  ⟨"禁毒工作", ["实行"], "政府统一领导，有关部门各负其责，社会广泛参与的工作机制"⟩
theorem rule_e3534dd3b7ce_5 (e : Evidence) (f : String → Fact) :
    ((review check_e3534dd3b7ce_5 e).1 = .recorded ↔
      check_e3534dd3b7ce_5.verbs ≠ [] ∧ e.scope check_e3534dd3b7ce_5.context = .yes ∧
      e.sameSubject check_e3534dd3b7ce_5.subject = .yes ∧
      ∀ v ∈ check_e3534dd3b7ce_5.verbs, e.measure v check_e3534dd3b7ce_5.subject = .yes) ∧
    review check_e3534dd3b7ce_5 {e with outcome := f} = ((review check_e3534dd3b7ce_5 e).1, f check_e3534dd3b7ce_5.subject) :=
  ⟨recorded_iff check_e3534dd3b7ce_5 e, outcome_independent check_e3534dd3b7ce_5 e f⟩
example : tests check_e3534dd3b7ce_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第六条（节选）　统筹发展和安全，提高科技安全治理能力，建立健全科技安全工作协调机制，强化重点产业供应链安全保障，防范化解科技领域重大风险，提升科技支撑公共安全应急水平。
制度和政策行动的记录与成效分核
-/
def check_1ee820d50066_6 : Rule :=
  ⟨"统筹发展和安全，提高科技安全治理能力，", ["建立健全"], "科技安全工作协调机制，强化重点产业供应链安全保障，防范化解科技领域重大风险，提升科技支撑公共安全应急水平"⟩
theorem rule_1ee820d50066_6 (e : Evidence) (f : String → Fact) :
    ((review check_1ee820d50066_6 e).1 = .recorded ↔
      check_1ee820d50066_6.verbs ≠ [] ∧ e.scope check_1ee820d50066_6.context = .yes ∧
      e.sameSubject check_1ee820d50066_6.subject = .yes ∧
      ∀ v ∈ check_1ee820d50066_6.verbs, e.measure v check_1ee820d50066_6.subject = .yes) ∧
    review check_1ee820d50066_6 {e with outcome := f} = ((review check_1ee820d50066_6 e).1, f check_1ee820d50066_6.subject) :=
  ⟨recorded_iff check_1ee820d50066_6 e, outcome_independent check_1ee820d50066_6 e f⟩
example : tests check_1ee820d50066_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第三条（节选）　精神卫生工作坚持预防为主的方针，遵循预防、治疗和康复相结合的原则，实行政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的综合管理机制。
制度和政策行动的记录与成效分核
-/
def check_ac36e71ba5c1_3 : Rule :=
  ⟨"精神卫生工作", ["坚持"], "预防为主的方针，遵循预防、治疗和康复相结合的原则，实行政府组织领导、部门各负其责、家庭和单位尽力尽责、全社会共同参与的综合管理机制"⟩
theorem rule_ac36e71ba5c1_3 (e : Evidence) (f : String → Fact) :
    ((review check_ac36e71ba5c1_3 e).1 = .recorded ↔
      check_ac36e71ba5c1_3.verbs ≠ [] ∧ e.scope check_ac36e71ba5c1_3.context = .yes ∧
      e.sameSubject check_ac36e71ba5c1_3.subject = .yes ∧
      ∀ v ∈ check_ac36e71ba5c1_3.verbs, e.measure v check_ac36e71ba5c1_3.subject = .yes) ∧
    review check_ac36e71ba5c1_3 {e with outcome := f} = ((review check_ac36e71ba5c1_3 e).1, f check_ac36e71ba5c1_3.subject) :=
  ⟨recorded_iff check_ac36e71ba5c1_3 e, outcome_independent check_ac36e71ba5c1_3 e f⟩
example : tests check_ac36e71ba5c1_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第六条（节选）　设区的市、县（市、区）红十字会在省红十字会的协调和指导下，开展对外交流与合作。
制度和政策行动的记录与成效分核
-/
def check_b65dfe32da79_6 : Rule :=
  ⟨"设区的市、县（市、区）红十字会在省红十字会的协调和指导下，", ["开展"], "对外交流与合作"⟩
theorem rule_b65dfe32da79_6 (e : Evidence) (f : String → Fact) :
    ((review check_b65dfe32da79_6 e).1 = .recorded ↔
      check_b65dfe32da79_6.verbs ≠ [] ∧ e.scope check_b65dfe32da79_6.context = .yes ∧
      e.sameSubject check_b65dfe32da79_6.subject = .yes ∧
      ∀ v ∈ check_b65dfe32da79_6.verbs, e.measure v check_b65dfe32da79_6.subject = .yes) ∧
    review check_b65dfe32da79_6 {e with outcome := f} = ((review check_b65dfe32da79_6 e).1, f check_b65dfe32da79_6.subject) :=
  ⟨recorded_iff check_b65dfe32da79_6 e, outcome_independent check_b65dfe32da79_6 e f⟩
example : tests check_b65dfe32da79_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第二十条（节选）　县级以上卫生行政部门对艾滋病防治工作实行分级管理。
制度和政策行动的记录与成效分核
-/
def check_bad29c58b597_20 : Rule :=
  ⟨"县级以上卫生行政部门对艾滋病防治工作", ["实行"], "分级管理"⟩
theorem rule_bad29c58b597_20 (e : Evidence) (f : String → Fact) :
    ((review check_bad29c58b597_20 e).1 = .recorded ↔
      check_bad29c58b597_20.verbs ≠ [] ∧ e.scope check_bad29c58b597_20.context = .yes ∧
      e.sameSubject check_bad29c58b597_20.subject = .yes ∧
      ∀ v ∈ check_bad29c58b597_20.verbs, e.measure v check_bad29c58b597_20.subject = .yes) ∧
    review check_bad29c58b597_20 {e with outcome := f} = ((review check_bad29c58b597_20 e).1, f check_bad29c58b597_20.subject) :=
  ⟨recorded_iff check_bad29c58b597_20 e, outcome_independent check_bad29c58b597_20 e f⟩
example : tests check_bad29c58b597_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第四条（节选）　行业协会的宗旨是为会员提供服务，维护行业、会员的合法权益，加强行业自律，规范市场秩序，增进会员的交流，协调行业与政府、社会之间的关系，促进行业的公平竞争和有序发展。
制度和政策行动的记录与成效分核
-/
def check_13a0435d95ff_4 : Rule :=
  ⟨"行业协会的宗旨是为会员提供服务，维护行业、会员的合法权益，", ["加强"], "行业自律，规范市场秩序，增进会员的交流，协调行业与政府、社会之间的关系，促进行业的公平竞争和有序发展"⟩
theorem rule_13a0435d95ff_4 (e : Evidence) (f : String → Fact) :
    ((review check_13a0435d95ff_4 e).1 = .recorded ↔
      check_13a0435d95ff_4.verbs ≠ [] ∧ e.scope check_13a0435d95ff_4.context = .yes ∧
      e.sameSubject check_13a0435d95ff_4.subject = .yes ∧
      ∀ v ∈ check_13a0435d95ff_4.verbs, e.measure v check_13a0435d95ff_4.subject = .yes) ∧
    review check_13a0435d95ff_4 {e with outcome := f} = ((review check_13a0435d95ff_4 e).1, f check_13a0435d95ff_4.subject) :=
  ⟨recorded_iff check_13a0435d95ff_4 e, outcome_independent check_13a0435d95ff_4 e f⟩
example : tests check_13a0435d95ff_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
