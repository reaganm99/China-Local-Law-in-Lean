import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第三条（节选）　推动物业服务企业、业主委员会、物业管理委员会建立党组织，发挥党建引领作用。
地方行动与政策成效分开记录
-/
def check_d7f796a17a9e_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "物业服务企业、业主委员会、物业管理委员会建立党组织，发挥党建引领作用"⟩
theorem rule_d7f796a17a9e_3 (e : Evidence) (f : String → Fact) :
    ((review check_d7f796a17a9e_3 e).1 = .recorded ↔
      check_d7f796a17a9e_3.verbs ≠ [] ∧ e.scope check_d7f796a17a9e_3.context = .yes ∧
      e.sameSubject check_d7f796a17a9e_3.subject = .yes ∧
      ∀ v ∈ check_d7f796a17a9e_3.verbs, e.measure v check_d7f796a17a9e_3.subject = .yes) ∧
    review check_d7f796a17a9e_3 {e with outcome := f} = ((review check_d7f796a17a9e_3 e).1, f check_d7f796a17a9e_3.subject) :=
  ⟨recorded_iff check_d7f796a17a9e_3 e, outcome_independent check_d7f796a17a9e_3 e f⟩
example : tests check_d7f796a17a9e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第六条（节选）　推行电梯安全责任保险，鼓励电梯生产、使用、维护保养、检验、检测等单位投保电梯安全责任保险，运用保险机制创新电梯安全管理方式。
地方行动与政策成效分开记录
-/
def check_e68a25aa4d11_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "电梯安全责任保险，鼓励电梯生产、使用、维护保养、检验、检测等单位投保电梯安全责任保险，运用保险机制创新电梯安全管理方式"⟩
theorem rule_e68a25aa4d11_6 (e : Evidence) (f : String → Fact) :
    ((review check_e68a25aa4d11_6 e).1 = .recorded ↔
      check_e68a25aa4d11_6.verbs ≠ [] ∧ e.scope check_e68a25aa4d11_6.context = .yes ∧
      e.sameSubject check_e68a25aa4d11_6.subject = .yes ∧
      ∀ v ∈ check_e68a25aa4d11_6.verbs, e.measure v check_e68a25aa4d11_6.subject = .yes) ∧
    review check_e68a25aa4d11_6 {e with outcome := f} = ((review check_e68a25aa4d11_6 e).1, f check_e68a25aa4d11_6.subject) :=
  ⟨recorded_iff check_e68a25aa4d11_6 e, outcome_independent check_e68a25aa4d11_6 e f⟩
example : tests check_e68a25aa4d11_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第十八条（节选）　鼓励和扶持镇江香醋生产者与高等院校、科研机构开展生产、教学、研究合作，推广现代生物酿造等先进技术，开展基于传统特色的技术研发。
地方行动与政策成效分开记录
-/
def check_f257aa95d353_18 : Rule :=
  ⟨"鼓励和扶持镇江香醋生产者与高等院校、科研机构", ["开展"], "生产、教学、研究合作，推广现代生物酿造等先进技术，开展基于传统特色的技术研发"⟩
theorem rule_f257aa95d353_18 (e : Evidence) (f : String → Fact) :
    ((review check_f257aa95d353_18 e).1 = .recorded ↔
      check_f257aa95d353_18.verbs ≠ [] ∧ e.scope check_f257aa95d353_18.context = .yes ∧
      e.sameSubject check_f257aa95d353_18.subject = .yes ∧
      ∀ v ∈ check_f257aa95d353_18.verbs, e.measure v check_f257aa95d353_18.subject = .yes) ∧
    review check_f257aa95d353_18 {e with outcome := f} = ((review check_f257aa95d353_18 e).1, f check_f257aa95d353_18.subject) :=
  ⟨recorded_iff check_f257aa95d353_18 e, outcome_independent check_f257aa95d353_18 e f⟩
example : tests check_f257aa95d353_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
