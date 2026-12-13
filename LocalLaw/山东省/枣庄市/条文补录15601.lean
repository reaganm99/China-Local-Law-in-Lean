import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第十六条（节选）　培育做强基金产业，扩大股权基金融资规模，加大对企业股权投资扶持力度，梯次培育上市后备企业，推动优质企业上市。
地方行动与政策成效分开记录
-/
def check_41a42e14d482_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["培育"], "做强基金产业，扩大股权基金融资规模，加大对企业股权投资扶持力度，梯次培育上市后备企业，推动优质企业上市"⟩
theorem rule_41a42e14d482_16 (e : Evidence) (f : String → Fact) :
    ((review check_41a42e14d482_16 e).1 = .recorded ↔
      check_41a42e14d482_16.verbs ≠ [] ∧ e.scope check_41a42e14d482_16.context = .yes ∧
      e.sameSubject check_41a42e14d482_16.subject = .yes ∧
      ∀ v ∈ check_41a42e14d482_16.verbs, e.measure v check_41a42e14d482_16.subject = .yes) ∧
    review check_41a42e14d482_16 {e with outcome := f} = ((review check_41a42e14d482_16 e).1, f check_41a42e14d482_16.subject) :=
  ⟨recorded_iff check_41a42e14d482_16 e, outcome_independent check_41a42e14d482_16 e f⟩
example : tests check_41a42e14d482_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第十八条（节选）　推进铁路物流基地、港口物流枢纽、快递物流园区、大型仓储设施等物流基础设施建设，支持公铁水空联运发展，规范物流、仓储经营服务性收费，降低货物贸易物流成本，打造区域性物流中心。
地方行动与政策成效分开记录
-/
def check_41a42e14d482_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "铁路物流基地、港口物流枢纽、快递物流园区、大型仓储设施等物流基础设施建设，支持公铁水空联运发展，规范物流、仓储经营服务性收费，降低货物贸易物流成本，打造区域性物流中心"⟩
theorem rule_41a42e14d482_18 (e : Evidence) (f : String → Fact) :
    ((review check_41a42e14d482_18 e).1 = .recorded ↔
      check_41a42e14d482_18.verbs ≠ [] ∧ e.scope check_41a42e14d482_18.context = .yes ∧
      e.sameSubject check_41a42e14d482_18.subject = .yes ∧
      ∀ v ∈ check_41a42e14d482_18.verbs, e.measure v check_41a42e14d482_18.subject = .yes) ∧
    review check_41a42e14d482_18 {e with outcome := f} = ((review check_41a42e14d482_18 e).1, f check_41a42e14d482_18.subject) :=
  ⟨recorded_iff check_41a42e14d482_18 e, outcome_independent check_41a42e14d482_18 e f⟩
example : tests check_41a42e14d482_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第二十八条（节选）　推进政务服务网上办、掌上办、自助办、智能办，为市场主体快速办事、随时办事提供便利。
地方行动与政策成效分开记录
-/
def check_41a42e14d482_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "政务服务网上办、掌上办、自助办、智能办，为市场主体快速办事、随时办事提供便利"⟩
theorem rule_41a42e14d482_28 (e : Evidence) (f : String → Fact) :
    ((review check_41a42e14d482_28 e).1 = .recorded ↔
      check_41a42e14d482_28.verbs ≠ [] ∧ e.scope check_41a42e14d482_28.context = .yes ∧
      e.sameSubject check_41a42e14d482_28.subject = .yes ∧
      ∀ v ∈ check_41a42e14d482_28.verbs, e.measure v check_41a42e14d482_28.subject = .yes) ∧
    review check_41a42e14d482_28 {e with outcome := f} = ((review check_41a42e14d482_28 e).1, f check_41a42e14d482_28.subject) :=
  ⟨recorded_iff check_41a42e14d482_28 e, outcome_independent check_41a42e14d482_28 e f⟩
example : tests check_41a42e14d482_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第四十一条（节选）　建立健全以守信激励、失信惩戒为基础的信用监管机制。
地方行动与政策成效分开记录
-/
def check_41a42e14d482_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "以守信激励、失信惩戒为基础的信用监管机制"⟩
theorem rule_41a42e14d482_41 (e : Evidence) (f : String → Fact) :
    ((review check_41a42e14d482_41 e).1 = .recorded ↔
      check_41a42e14d482_41.verbs ≠ [] ∧ e.scope check_41a42e14d482_41.context = .yes ∧
      e.sameSubject check_41a42e14d482_41.subject = .yes ∧
      ∀ v ∈ check_41a42e14d482_41.verbs, e.measure v check_41a42e14d482_41.subject = .yes) ∧
    review check_41a42e14d482_41 {e with outcome := f} = ((review check_41a42e14d482_41 e).1, f check_41a42e14d482_41.subject) :=
  ⟨recorded_iff check_41a42e14d482_41 e, outcome_independent check_41a42e14d482_41 e f⟩
example : tests check_41a42e14d482_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第四十八条（节选）　建立调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的纠纷解决机制，为市场主体化解纠纷提供多元解决方式。
地方行动与政策成效分开记录
-/
def check_41a42e14d482_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的纠纷解决机制，为市场主体化解纠纷提供多元解决方式"⟩
theorem rule_41a42e14d482_48 (e : Evidence) (f : String → Fact) :
    ((review check_41a42e14d482_48 e).1 = .recorded ↔
      check_41a42e14d482_48.verbs ≠ [] ∧ e.scope check_41a42e14d482_48.context = .yes ∧
      e.sameSubject check_41a42e14d482_48.subject = .yes ∧
      ∀ v ∈ check_41a42e14d482_48.verbs, e.measure v check_41a42e14d482_48.subject = .yes) ∧
    review check_41a42e14d482_48 {e with outcome := f} = ((review check_41a42e14d482_48 e).1, f check_41a42e14d482_48.subject) :=
  ⟨recorded_iff check_41a42e14d482_48 e, outcome_independent check_41a42e14d482_48 e f⟩
example : tests check_41a42e14d482_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第五十一条（节选）　加强对公职人员推动优化营商环境工作的监督，畅通问题线索举报渠道，严肃查处违纪违法问题。
地方行动与政策成效分开记录
-/
def check_41a42e14d482_51 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对公职人员推动优化营商环境工作的监督，畅通问题线索举报渠道，严肃查处违纪违法问题"⟩
theorem rule_41a42e14d482_51 (e : Evidence) (f : String → Fact) :
    ((review check_41a42e14d482_51 e).1 = .recorded ↔
      check_41a42e14d482_51.verbs ≠ [] ∧ e.scope check_41a42e14d482_51.context = .yes ∧
      e.sameSubject check_41a42e14d482_51.subject = .yes ∧
      ∀ v ∈ check_41a42e14d482_51.verbs, e.measure v check_41a42e14d482_51.subject = .yes) ∧
    review check_41a42e14d482_51 {e with outcome := f} = ((review check_41a42e14d482_51 e).1, f check_41a42e14d482_51.subject) :=
  ⟨recorded_iff check_41a42e14d482_51 e, outcome_independent check_41a42e14d482_51 e f⟩
example : tests check_41a42e14d482_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第十七条（节选）　鼓励石榴生产经营主体加快石榴精深加工产品研发和新品生产线建设，提升石榴食品、饮品、工艺品等生产能力，综合利用石榴的皮、籽、叶、花等研发石榴保健品、药品、化妆品等高端产品，提高石榴产品的附加值。
地方行动与政策成效分开记录
-/
def check_48e95e2d42da_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "石榴生产经营主体加快石榴精深加工产品研发和新品生产线建设，提升石榴食品、饮品、工艺品等生产能力，综合利用石榴的皮、籽、叶、花等研发石榴保健品、药品、化妆品等高端产品，提高石榴产品的附加值"⟩
theorem rule_48e95e2d42da_17 (e : Evidence) (f : String → Fact) :
    ((review check_48e95e2d42da_17 e).1 = .recorded ↔
      check_48e95e2d42da_17.verbs ≠ [] ∧ e.scope check_48e95e2d42da_17.context = .yes ∧
      e.sameSubject check_48e95e2d42da_17.subject = .yes ∧
      ∀ v ∈ check_48e95e2d42da_17.verbs, e.measure v check_48e95e2d42da_17.subject = .yes) ∧
    review check_48e95e2d42da_17 {e with outcome := f} = ((review check_48e95e2d42da_17 e).1, f check_48e95e2d42da_17.subject) :=
  ⟨recorded_iff check_48e95e2d42da_17 e, outcome_independent check_48e95e2d42da_17 e f⟩
example : tests check_48e95e2d42da_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第二十条（节选）　推动开展锂电基础教育和应用型职业技能教育，在枣庄学院、枣庄职业（技师）学院等中高等院校设置锂电相关专业。
地方行动与政策成效分开记录
-/
def check_b0b9e1d36b95_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "开展锂电基础教育和应用型职业技能教育，在枣庄学院、枣庄职业（技师）学院等中高等院校设置锂电相关专业"⟩
theorem rule_b0b9e1d36b95_20 (e : Evidence) (f : String → Fact) :
    ((review check_b0b9e1d36b95_20 e).1 = .recorded ↔
      check_b0b9e1d36b95_20.verbs ≠ [] ∧ e.scope check_b0b9e1d36b95_20.context = .yes ∧
      e.sameSubject check_b0b9e1d36b95_20.subject = .yes ∧
      ∀ v ∈ check_b0b9e1d36b95_20.verbs, e.measure v check_b0b9e1d36b95_20.subject = .yes) ∧
    review check_b0b9e1d36b95_20 {e with outcome := f} = ((review check_b0b9e1d36b95_20 e).1, f check_b0b9e1d36b95_20.subject) :=
  ⟨recorded_iff check_b0b9e1d36b95_20 e, outcome_independent check_b0b9e1d36b95_20 e f⟩
example : tests check_b0b9e1d36b95_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第二十九条（节选）　加强对锂电产业领域及其关键技术环节的知识产权保护。
地方行动与政策成效分开记录
-/
def check_b0b9e1d36b95_29 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "对锂电产业领域及其关键技术环节的知识产权保护"⟩
theorem rule_b0b9e1d36b95_29 (e : Evidence) (f : String → Fact) :
    ((review check_b0b9e1d36b95_29 e).1 = .recorded ↔
      check_b0b9e1d36b95_29.verbs ≠ [] ∧ e.scope check_b0b9e1d36b95_29.context = .yes ∧
      e.sameSubject check_b0b9e1d36b95_29.subject = .yes ∧
      ∀ v ∈ check_b0b9e1d36b95_29.verbs, e.measure v check_b0b9e1d36b95_29.subject = .yes) ∧
    review check_b0b9e1d36b95_29 {e with outcome := f} = ((review check_b0b9e1d36b95_29 e).1, f check_b0b9e1d36b95_29.subject) :=
  ⟨recorded_iff check_b0b9e1d36b95_29 e, outcome_independent check_b0b9e1d36b95_29 e f⟩
example : tests check_b0b9e1d36b95_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
