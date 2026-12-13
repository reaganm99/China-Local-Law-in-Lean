import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第八条（节选）　鼓励申报地理标志产品，培育“大凉山”中药材品牌。
地方行动与政策成效分开记录
-/
def check_570e1d1c54eb_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "申报地理标志产品，培育“大凉山”中药材品牌"⟩
theorem rule_570e1d1c54eb_8 (e : Evidence) (f : String → Fact) :
    ((review check_570e1d1c54eb_8 e).1 = .recorded ↔
      check_570e1d1c54eb_8.verbs ≠ [] ∧ e.scope check_570e1d1c54eb_8.context = .yes ∧
      e.sameSubject check_570e1d1c54eb_8.subject = .yes ∧
      ∀ v ∈ check_570e1d1c54eb_8.verbs, e.measure v check_570e1d1c54eb_8.subject = .yes) ∧
    review check_570e1d1c54eb_8 {e with outcome := f} = ((review check_570e1d1c54eb_8 e).1, f check_570e1d1c54eb_8.subject) :=
  ⟨recorded_iff check_570e1d1c54eb_8 e, outcome_independent check_570e1d1c54eb_8 e f⟩
example : tests check_570e1d1c54eb_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第十条（节选）　鼓励中药材种植养殖企业在产地建设初加工基地，培育中医药龙头企业。
地方行动与政策成效分开记录
-/
def check_570e1d1c54eb_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "中药材种植养殖企业在产地建设初加工基地，培育中医药龙头企业"⟩
theorem rule_570e1d1c54eb_10 (e : Evidence) (f : String → Fact) :
    ((review check_570e1d1c54eb_10 e).1 = .recorded ↔
      check_570e1d1c54eb_10.verbs ≠ [] ∧ e.scope check_570e1d1c54eb_10.context = .yes ∧
      e.sameSubject check_570e1d1c54eb_10.subject = .yes ∧
      ∀ v ∈ check_570e1d1c54eb_10.verbs, e.measure v check_570e1d1c54eb_10.subject = .yes) ∧
    review check_570e1d1c54eb_10 {e with outcome := f} = ((review check_570e1d1c54eb_10 e).1, f check_570e1d1c54eb_10.subject) :=
  ⟨recorded_iff check_570e1d1c54eb_10 e, outcome_independent check_570e1d1c54eb_10 e f⟩
example : tests check_570e1d1c54eb_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第二十条（节选）　自治州、县（市）人民政府中医药主管部门支持中医医院牵头建立医疗联合体，整合优势医疗资源，提升医疗机构中医药服务、科研能力。
地方行动与政策成效分开记录
-/
def check_570e1d1c54eb_20 : Rule :=
  ⟨"自治州、县（市）人民政府中医药主管部门", ["支持"], "中医医院牵头建立医疗联合体，整合优势医疗资源，提升医疗机构中医药服务、科研能力"⟩
theorem rule_570e1d1c54eb_20 (e : Evidence) (f : String → Fact) :
    ((review check_570e1d1c54eb_20 e).1 = .recorded ↔
      check_570e1d1c54eb_20.verbs ≠ [] ∧ e.scope check_570e1d1c54eb_20.context = .yes ∧
      e.sameSubject check_570e1d1c54eb_20.subject = .yes ∧
      ∀ v ∈ check_570e1d1c54eb_20.verbs, e.measure v check_570e1d1c54eb_20.subject = .yes) ∧
    review check_570e1d1c54eb_20 {e with outcome := f} = ((review check_570e1d1c54eb_20 e).1, f check_570e1d1c54eb_20.subject) :=
  ⟨recorded_iff check_570e1d1c54eb_20 e, outcome_independent check_570e1d1c54eb_20 e f⟩
example : tests check_570e1d1c54eb_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第二十五条（节选）　自治州、县（市）人民政府科技主管部门鼓励组织或者个人申报中医药科研项目。
地方行动与政策成效分开记录
-/
def check_570e1d1c54eb_25 : Rule :=
  ⟨"自治州、县（市）人民政府科技主管部门", ["鼓励"], "组织或者个人申报中医药科研项目"⟩
theorem rule_570e1d1c54eb_25 (e : Evidence) (f : String → Fact) :
    ((review check_570e1d1c54eb_25 e).1 = .recorded ↔
      check_570e1d1c54eb_25.verbs ≠ [] ∧ e.scope check_570e1d1c54eb_25.context = .yes ∧
      e.sameSubject check_570e1d1c54eb_25.subject = .yes ∧
      ∀ v ∈ check_570e1d1c54eb_25.verbs, e.measure v check_570e1d1c54eb_25.subject = .yes) ∧
    review check_570e1d1c54eb_25 {e with outcome := f} = ((review check_570e1d1c54eb_25 e).1, f check_570e1d1c54eb_25.subject) :=
  ⟨recorded_iff check_570e1d1c54eb_25 e, outcome_independent check_570e1d1c54eb_25 e f⟩
example : tests check_570e1d1c54eb_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第二十条（节选）　鼓励和支持扶老、助残、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善公益活动参与者的合法权益。
同一事项的两项地方行动记录
-/
def check_73fb3fb68f61_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "扶老、助残、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善公益活动参与者的合法权益"⟩
theorem rule_73fb3fb68f61_20 (e : Evidence) (f : String → Fact) :
    ((review check_73fb3fb68f61_20 e).1 = .recorded ↔
      check_73fb3fb68f61_20.verbs ≠ [] ∧ e.scope check_73fb3fb68f61_20.context = .yes ∧
      e.sameSubject check_73fb3fb68f61_20.subject = .yes ∧
      ∀ v ∈ check_73fb3fb68f61_20.verbs, e.measure v check_73fb3fb68f61_20.subject = .yes) ∧
    review check_73fb3fb68f61_20 {e with outcome := f} = ((review check_73fb3fb68f61_20 e).1, f check_73fb3fb68f61_20.subject) :=
  ⟨recorded_iff check_73fb3fb68f61_20 e, outcome_independent check_73fb3fb68f61_20 e f⟩
example : tests check_73fb3fb68f61_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第二十三条（节选）　鼓励和支持行政审批、公共资源交易、公用事业以及金融、邮政、通信、医院、交通、宾馆、商业零售等窗口服务行业提高服务质量，创建文明服务品牌。
同一事项的两项地方行动记录
-/
def check_73fb3fb68f61_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "行政审批、公共资源交易、公用事业以及金融、邮政、通信、医院、交通、宾馆、商业零售等窗口服务行业提高服务质量，创建文明服务品牌"⟩
theorem rule_73fb3fb68f61_23 (e : Evidence) (f : String → Fact) :
    ((review check_73fb3fb68f61_23 e).1 = .recorded ↔
      check_73fb3fb68f61_23.verbs ≠ [] ∧ e.scope check_73fb3fb68f61_23.context = .yes ∧
      e.sameSubject check_73fb3fb68f61_23.subject = .yes ∧
      ∀ v ∈ check_73fb3fb68f61_23.verbs, e.measure v check_73fb3fb68f61_23.subject = .yes) ∧
    review check_73fb3fb68f61_23 {e with outcome := f} = ((review check_73fb3fb68f61_23 e).1, f check_73fb3fb68f61_23.subject) :=
  ⟨recorded_iff check_73fb3fb68f61_23 e, outcome_independent check_73fb3fb68f61_23 e f⟩
example : tests check_73fb3fb68f61_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第十二条（节选）　鼓励电动自行车所有人或者管理人投保第三者责任险、人身伤害险和财产损失险等保险。
地方行动与政策成效分开记录
-/
def check_023a6a3a325c_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "电动自行车所有人或者管理人投保第三者责任险、人身伤害险和财产损失险等保险"⟩
theorem rule_023a6a3a325c_12 (e : Evidence) (f : String → Fact) :
    ((review check_023a6a3a325c_12 e).1 = .recorded ↔
      check_023a6a3a325c_12.verbs ≠ [] ∧ e.scope check_023a6a3a325c_12.context = .yes ∧
      e.sameSubject check_023a6a3a325c_12.subject = .yes ∧
      ∀ v ∈ check_023a6a3a325c_12.verbs, e.measure v check_023a6a3a325c_12.subject = .yes) ∧
    review check_023a6a3a325c_12 {e with outcome := f} = ((review check_023a6a3a325c_12 e).1, f check_023a6a3a325c_12.subject) :=
  ⟨recorded_iff check_023a6a3a325c_12 e, outcome_independent check_023a6a3a325c_12 e f⟩
example : tests check_023a6a3a325c_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
