import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第三十二条（节选）　州人民政府设立由历史、民族文化、建筑、生态环境、自然资源、经济、法律等方面专家组成的传统村落保护专家咨询委员会，为州、县（市）人民政府决策提供咨询意见。
地方行动与政策成效分开记录
-/
def check_7bc50d582a7c_32 : Rule :=
  ⟨"州人民政府", ["设立"], "由历史、民族文化、建筑、生态环境、自然资源、经济、法律等方面专家组成的传统村落保护专家咨询委员会，为州、县（市）人民政府决策提供咨询意见"⟩
theorem rule_7bc50d582a7c_32 (e : Evidence) (f : String → Fact) :
    ((review check_7bc50d582a7c_32 e).1 = .recorded ↔
      check_7bc50d582a7c_32.verbs ≠ [] ∧ e.scope check_7bc50d582a7c_32.context = .yes ∧
      e.sameSubject check_7bc50d582a7c_32.subject = .yes ∧
      ∀ v ∈ check_7bc50d582a7c_32.verbs, e.measure v check_7bc50d582a7c_32.subject = .yes) ∧
    review check_7bc50d582a7c_32 {e with outcome := f} = ((review check_7bc50d582a7c_32 e).1, f check_7bc50d582a7c_32.subject) :=
  ⟨recorded_iff check_7bc50d582a7c_32 e, outcome_independent check_7bc50d582a7c_32 e f⟩
example : tests check_7bc50d582a7c_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第十一条（节选）　自治州、县（市）、乡镇人民政府设立社会治理综合服务中心，建立联动工作机制，统一受理、分流、督办、反馈本行政区域人民群众有关社会治安、矛盾纠纷等方面的求助和投诉。
地方行动与政策成效分开记录
-/
def check_f6c8d4063a37_11 : Rule :=
  ⟨"自治州、县（市）、乡镇人民政府", ["设立"], "社会治理综合服务中心，建立联动工作机制，统一受理、分流、督办、反馈本行政区域人民群众有关社会治安、矛盾纠纷等方面的求助和投诉"⟩
theorem rule_f6c8d4063a37_11 (e : Evidence) (f : String → Fact) :
    ((review check_f6c8d4063a37_11 e).1 = .recorded ↔
      check_f6c8d4063a37_11.verbs ≠ [] ∧ e.scope check_f6c8d4063a37_11.context = .yes ∧
      e.sameSubject check_f6c8d4063a37_11.subject = .yes ∧
      ∀ v ∈ check_f6c8d4063a37_11.verbs, e.measure v check_f6c8d4063a37_11.subject = .yes) ∧
    review check_f6c8d4063a37_11 {e with outcome := f} = ((review check_f6c8d4063a37_11 e).1, f check_f6c8d4063a37_11.subject) :=
  ⟨recorded_iff check_f6c8d4063a37_11 e, outcome_independent check_f6c8d4063a37_11 e f⟩
example : tests check_f6c8d4063a37_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第十四条（节选）　自治州坚持以铸牢中华民族共同体意识为主线，促进各民族广泛交往交流交融、共同团结奋斗、共同繁荣发展；
地方行动与政策成效分开记录
-/
def check_f6c8d4063a37_14 : Rule :=
  ⟨"自治州", ["坚持"], "以铸牢中华民族共同体意识为主线，促进各民族广泛交往交流交融、共同团结奋斗、共同繁荣发展"⟩
theorem rule_f6c8d4063a37_14 (e : Evidence) (f : String → Fact) :
    ((review check_f6c8d4063a37_14 e).1 = .recorded ↔
      check_f6c8d4063a37_14.verbs ≠ [] ∧ e.scope check_f6c8d4063a37_14.context = .yes ∧
      e.sameSubject check_f6c8d4063a37_14.subject = .yes ∧
      ∀ v ∈ check_f6c8d4063a37_14.verbs, e.measure v check_f6c8d4063a37_14.subject = .yes) ∧
    review check_f6c8d4063a37_14 {e with outcome := f} = ((review check_f6c8d4063a37_14 e).1, f check_f6c8d4063a37_14.subject) :=
  ⟨recorded_iff check_f6c8d4063a37_14 e, outcome_independent check_f6c8d4063a37_14 e f⟩
example : tests check_f6c8d4063a37_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四十条（节选）　鼓励、支持水资源节约利用的先进科学技术研究、推广和应用，培养技术人才，推进节水型社会建设。
同一事项的两项地方行动记录
-/
def check_77c69c4c8cf1_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "水资源节约利用的先进科学技术研究、推广和应用，培养技术人才，推进节水型社会建设"⟩
theorem rule_77c69c4c8cf1_40 (e : Evidence) (f : String → Fact) :
    ((review check_77c69c4c8cf1_40 e).1 = .recorded ↔
      check_77c69c4c8cf1_40.verbs ≠ [] ∧ e.scope check_77c69c4c8cf1_40.context = .yes ∧
      e.sameSubject check_77c69c4c8cf1_40.subject = .yes ∧
      ∀ v ∈ check_77c69c4c8cf1_40.verbs, e.measure v check_77c69c4c8cf1_40.subject = .yes) ∧
    review check_77c69c4c8cf1_40 {e with outcome := f} = ((review check_77c69c4c8cf1_40 e).1, f check_77c69c4c8cf1_40.subject) :=
  ⟨recorded_iff check_77c69c4c8cf1_40 e, outcome_independent check_77c69c4c8cf1_40 e f⟩
example : tests check_77c69c4c8cf1_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
