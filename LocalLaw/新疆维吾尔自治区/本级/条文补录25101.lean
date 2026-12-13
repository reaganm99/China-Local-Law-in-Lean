import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第三条（节选）　自治区关键信息基础设施安全保护和监督管理工作坚持党的领导，遵循综合协调、分工负责、依法保护、共同保护的原则。
明示工作方针与并列要求
-/
def check_379f0cf36cae_3 : Rule :=
  ⟨"自治区关键信息基础设施安全保护和监督管理工作坚持党的领导，遵循综合协调、分工负责、依法保护、共同保护的原则。", ["综合协调", "分工负责", "依法保护", "共同保护"], .plain⟩
theorem rule_379f0cf36cae_3 (e : Evidence) :
    review check_379f0cf36cae_3 e = .recorded ↔ e.scope check_379f0cf36cae_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_379f0cf36cae_3.items ≠ [] ∧ (∀ x ∈ check_379f0cf36cae_3.items, e.item x = .yes) ∧
      relationFact check_379f0cf36cae_3 e = .yes :=
  recorded_iff check_379f0cf36cae_3 e
example : tests check_379f0cf36cae_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三十条（节选）　自治区人民政府应当按照统筹规划与属地负责相结合、政府主导与市场运作相结合、财政补助与保险联动相结合、集中处理与自行处理相结合的原则，建立覆盖饲养、屠宰、经营、运输等各环节的病死畜禽无害化处理体系，构建科学完备、运转高效的病死畜禽无害化处理机制。
明示工作方针与协调关系
-/
def check_63e1be03f22c_30 : Rule :=
  ⟨"自治区人民政府应当按照统筹规划与属地负责相结合、政府主导与市场运作相结合、财政补助与保险联动相结合、集中处理与自行处理相结合的原则，建立覆盖饲养、屠宰、经营、运输等各环节的病死畜禽无害化处理体系，构建科学完备、运转高效的病死畜禽无害化处理机制。", ["统筹规划与属地负责相结合", "政府主导与市场运作相结合", "财政补助与保险联动相结合", "集中处理与自行处理相结合"], .link⟩
theorem rule_63e1be03f22c_30 (e : Evidence) :
    review check_63e1be03f22c_30 e = .recorded ↔ e.scope check_63e1be03f22c_30.passage = .yes ∧ e.sameCase = .yes ∧
      check_63e1be03f22c_30.items ≠ [] ∧ (∀ x ∈ check_63e1be03f22c_30.items, e.item x = .yes) ∧
      relationFact check_63e1be03f22c_30 e = .yes :=
  recorded_iff check_63e1be03f22c_30 e
example : tests check_63e1be03f22c_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三条（节选）　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_a2e0db76f97d_3 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_a2e0db76f97d_3 (e : Evidence) :
    review check_a2e0db76f97d_3 e = .recorded ↔ e.scope check_a2e0db76f97d_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_a2e0db76f97d_3.items ≠ [] ∧ (∀ x ∈ check_a2e0db76f97d_3.items, e.item x = .yes) ∧
      relationFact check_a2e0db76f97d_3 e = .yes :=
  recorded_iff check_a2e0db76f97d_3 e
example : tests check_a2e0db76f97d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第四条（节选）　玛纳斯非物质文化遗产保护坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，以社会主义核心价值观为引领，遵循保护为主、抢救第一、合理利用、传承发展的方针，坚持系统整体性保护，坚持创造性转化、创新性发展。
明示工作方针与并列要求
-/
def check_f1681b35eb3d_4 : Rule :=
  ⟨"玛纳斯非物质文化遗产保护坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，以社会主义核心价值观为引领，遵循保护为主、抢救第一、合理利用、传承发展的方针，坚持系统整体性保护，坚持创造性转化、创新性发展。", ["保护为主", "抢救第一", "合理利用", "传承发展"], .plain⟩
theorem rule_f1681b35eb3d_4 (e : Evidence) :
    review check_f1681b35eb3d_4 e = .recorded ↔ e.scope check_f1681b35eb3d_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_f1681b35eb3d_4.items ≠ [] ∧ (∀ x ∈ check_f1681b35eb3d_4.items, e.item x = .yes) ∧
      relationFact check_f1681b35eb3d_4 e = .yes :=
  recorded_iff check_f1681b35eb3d_4 e
example : tests check_f1681b35eb3d_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三条（节选）　铁路安全工作坚持中国共产党的领导，贯彻总体国家安全观，坚持人民至上、安全第一、路地协同、预防为主、综合治理的方针，健全党委领导、政府统筹、行业监管、企业负责、多方共治的工作机制。
明示工作方针与并列要求
-/
def check_4dbc59060259_3 : Rule :=
  ⟨"铁路安全工作坚持中国共产党的领导，贯彻总体国家安全观，坚持人民至上、安全第一、路地协同、预防为主、综合治理的方针，健全党委领导、政府统筹、行业监管、企业负责、多方共治的工作机制。", ["人民至上", "安全第一", "路地协同", "预防为主", "综合治理"], .plain⟩
theorem rule_4dbc59060259_3 (e : Evidence) :
    review check_4dbc59060259_3 e = .recorded ↔ e.scope check_4dbc59060259_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_4dbc59060259_3.items ≠ [] ∧ (∀ x ∈ check_4dbc59060259_3.items, e.item x = .yes) ∧
      relationFact check_4dbc59060259_3 e = .yes :=
  recorded_iff check_4dbc59060259_3 e
example : tests check_4dbc59060259_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
