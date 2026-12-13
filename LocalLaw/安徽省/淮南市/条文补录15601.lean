import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第十五条（节选）　鼓励发展创新引领、自主可控、竞争力强的人工智能、生命科学、低碳能源等未来产业，培育形成新支柱产业，持续壮大新质生产力。
地方行动与政策成效分开记录
-/
def check_59c390957df4_15 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展创新引领、自主可控、竞争力强的人工智能、生命科学、低碳能源等未来产业，培育形成新支柱产业，持续壮大新质生产力"⟩
theorem rule_59c390957df4_15 (e : Evidence) (f : String → Fact) :
    ((review check_59c390957df4_15 e).1 = .recorded ↔
      check_59c390957df4_15.verbs ≠ [] ∧ e.scope check_59c390957df4_15.context = .yes ∧
      e.sameSubject check_59c390957df4_15.subject = .yes ∧
      ∀ v ∈ check_59c390957df4_15.verbs, e.measure v check_59c390957df4_15.subject = .yes) ∧
    review check_59c390957df4_15 {e with outcome := f} = ((review check_59c390957df4_15 e).1, f check_59c390957df4_15.subject) :=
  ⟨recorded_iff check_59c390957df4_15 e, outcome_independent check_59c390957df4_15 e f⟩
example : tests check_59c390957df4_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第三条（节选）　建立健全街道乡镇各级党组织领导下居（村）民委员会、业主委员会、业主、物业服务企业等共同参与的治理架构。
地方行动与政策成效分开记录
-/
def check_07db8bafcc31_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "街道乡镇各级党组织领导下居（村）民委员会、业主委员会、业主、物业服务企业等共同参与的治理架构"⟩
theorem rule_07db8bafcc31_3 (e : Evidence) (f : String → Fact) :
    ((review check_07db8bafcc31_3 e).1 = .recorded ↔
      check_07db8bafcc31_3.verbs ≠ [] ∧ e.scope check_07db8bafcc31_3.context = .yes ∧
      e.sameSubject check_07db8bafcc31_3.subject = .yes ∧
      ∀ v ∈ check_07db8bafcc31_3.verbs, e.measure v check_07db8bafcc31_3.subject = .yes) ∧
    review check_07db8bafcc31_3 {e with outcome := f} = ((review check_07db8bafcc31_3 e).1, f check_07db8bafcc31_3.subject) :=
  ⟨recorded_iff check_07db8bafcc31_3 e, outcome_independent check_07db8bafcc31_3 e f⟩
example : tests check_07db8bafcc31_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第十一条（节选）　鼓励淮南牛肉汤生产经营主体进行产品研发，加大预包装产品研发力度，开发衍生产品，发展淮南牛肉汤设计包装、装备制造等产业，拓展产业发展空间，延长产业链。
地方行动与政策成效分开记录
-/
def check_ee3e9f77467a_11 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "淮南牛肉汤生产经营主体进行产品研发，加大预包装产品研发力度，开发衍生产品，发展淮南牛肉汤设计包装、装备制造等产业，拓展产业发展空间，延长产业链"⟩
theorem rule_ee3e9f77467a_11 (e : Evidence) (f : String → Fact) :
    ((review check_ee3e9f77467a_11 e).1 = .recorded ↔
      check_ee3e9f77467a_11.verbs ≠ [] ∧ e.scope check_ee3e9f77467a_11.context = .yes ∧
      e.sameSubject check_ee3e9f77467a_11.subject = .yes ∧
      ∀ v ∈ check_ee3e9f77467a_11.verbs, e.measure v check_ee3e9f77467a_11.subject = .yes) ∧
    review check_ee3e9f77467a_11 {e with outcome := f} = ((review check_ee3e9f77467a_11 e).1, f check_ee3e9f77467a_11.subject) :=
  ⟨recorded_iff check_ee3e9f77467a_11 e, outcome_independent check_ee3e9f77467a_11 e f⟩
example : tests check_ee3e9f77467a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第十九条（节选）　市和县、区人民政府及其有关部门支持建设与产业发展相适应的高标准检验检测机构，在淮南牛肉汤产业集聚区设置检验检测点，加强与科研机构技术合作，推进检验检测能力建设，提高检验检测服务水平。
地方行动与政策成效分开记录
-/
def check_ee3e9f77467a_19 : Rule :=
  ⟨"市和县、区人民政府及其有关部门", ["支持"], "建设与产业发展相适应的高标准检验检测机构，在淮南牛肉汤产业集聚区设置检验检测点，加强与科研机构技术合作，推进检验检测能力建设，提高检验检测服务水平"⟩
theorem rule_ee3e9f77467a_19 (e : Evidence) (f : String → Fact) :
    ((review check_ee3e9f77467a_19 e).1 = .recorded ↔
      check_ee3e9f77467a_19.verbs ≠ [] ∧ e.scope check_ee3e9f77467a_19.context = .yes ∧
      e.sameSubject check_ee3e9f77467a_19.subject = .yes ∧
      ∀ v ∈ check_ee3e9f77467a_19.verbs, e.measure v check_ee3e9f77467a_19.subject = .yes) ∧
    review check_ee3e9f77467a_19 {e with outcome := f} = ((review check_ee3e9f77467a_19 e).1, f check_ee3e9f77467a_19.subject) :=
  ⟨recorded_iff check_ee3e9f77467a_19 e, outcome_independent check_ee3e9f77467a_19 e f⟩
example : tests check_ee3e9f77467a_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第八条（节选）　支持企业与高等院校、科研机构开展产学研合作，共同开展关键技术攻关、共性技术研究、新产品研发、成果应用与推广、标准研究与制定等活动。
地方行动与政策成效分开记录
-/
def check_f6f7d46389e4_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "企业与高等院校、科研机构开展产学研合作，共同开展关键技术攻关、共性技术研究、新产品研发、成果应用与推广、标准研究与制定等活动"⟩
theorem rule_f6f7d46389e4_8 (e : Evidence) (f : String → Fact) :
    ((review check_f6f7d46389e4_8 e).1 = .recorded ↔
      check_f6f7d46389e4_8.verbs ≠ [] ∧ e.scope check_f6f7d46389e4_8.context = .yes ∧
      e.sameSubject check_f6f7d46389e4_8.subject = .yes ∧
      ∀ v ∈ check_f6f7d46389e4_8.verbs, e.measure v check_f6f7d46389e4_8.subject = .yes) ∧
    review check_f6f7d46389e4_8 {e with outcome := f} = ((review check_f6f7d46389e4_8 e).1, f check_f6f7d46389e4_8.subject) :=
  ⟨recorded_iff check_f6f7d46389e4_8 e, outcome_independent check_f6f7d46389e4_8 e f⟩
example : tests check_f6f7d46389e4_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
