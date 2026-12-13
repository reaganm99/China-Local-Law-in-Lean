import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第五条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_fe4c05c628f2_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_fe4c05c628f2_5 (e : Evidence) (f : String → Fact) :
    ((review check_fe4c05c628f2_5 e).1 = .recorded ↔
      check_fe4c05c628f2_5.verbs ≠ [] ∧ e.scope check_fe4c05c628f2_5.context = .yes ∧
      e.sameSubject check_fe4c05c628f2_5.subject = .yes ∧
      ∀ v ∈ check_fe4c05c628f2_5.verbs, e.measure v check_fe4c05c628f2_5.subject = .yes) ∧
    review check_fe4c05c628f2_5 {e with outcome := f} = ((review check_fe4c05c628f2_5 e).1, f check_fe4c05c628f2_5.subject) :=
  ⟨recorded_iff check_fe4c05c628f2_5 e, outcome_independent check_fe4c05c628f2_5 e f⟩
example : tests check_fe4c05c628f2_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第十五条（节选）　市、县人民政府鼓励支持线上线下多元化经营，提供品牌培育、宣传推广、交流合作等服务﹐发展绿色优质区域公用品牌、企业品牌和产品品牌，促进岷县当归产业数智化发展。
工作措施与目标分列核对
-/
def check_4ea9200a929a_15 : Rule :=
  ⟨"市、县人民政府", ["鼓励"], "支持线上线下多元化经营，提供品牌培育、宣传推广、交流合作等服务﹐发展绿色优质区域公用品牌、企业品牌和产品品牌，促进岷县当归产业数智化发展"⟩
theorem rule_4ea9200a929a_15 (e : Evidence) (f : String → Fact) :
    ((review check_4ea9200a929a_15 e).1 = .recorded ↔
      check_4ea9200a929a_15.verbs ≠ [] ∧ e.scope check_4ea9200a929a_15.context = .yes ∧
      e.sameSubject check_4ea9200a929a_15.subject = .yes ∧
      ∀ v ∈ check_4ea9200a929a_15.verbs, e.measure v check_4ea9200a929a_15.subject = .yes) ∧
    review check_4ea9200a929a_15 {e with outcome := f} = ((review check_4ea9200a929a_15 e).1, f check_4ea9200a929a_15.subject) :=
  ⟨recorded_iff check_4ea9200a929a_15 e, outcome_independent check_4ea9200a929a_15 e f⟩
example : tests check_4ea9200a929a_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第十九条（节选）　市、县人民政府鼓励科研机构与企业、合作社等生产经营者建立产学研合作机制，加强岷县当归基础研究，提供人才培养、技术支持、专业培训、信息交流、成果转化、咨询服务等。
工作措施与目标分列核对
-/
def check_4ea9200a929a_19 : Rule :=
  ⟨"市、县人民政府", ["鼓励"], "科研机构与企业、合作社等生产经营者建立产学研合作机制，加强岷县当归基础研究，提供人才培养、技术支持、专业培训、信息交流、成果转化、咨询服务等"⟩
theorem rule_4ea9200a929a_19 (e : Evidence) (f : String → Fact) :
    ((review check_4ea9200a929a_19 e).1 = .recorded ↔
      check_4ea9200a929a_19.verbs ≠ [] ∧ e.scope check_4ea9200a929a_19.context = .yes ∧
      e.sameSubject check_4ea9200a929a_19.subject = .yes ∧
      ∀ v ∈ check_4ea9200a929a_19.verbs, e.measure v check_4ea9200a929a_19.subject = .yes) ∧
    review check_4ea9200a929a_19 {e with outcome := f} = ((review check_4ea9200a929a_19 e).1, f check_4ea9200a929a_19.subject) :=
  ⟨recorded_iff check_4ea9200a929a_19 e, outcome_independent check_4ea9200a929a_19 e f⟩
example : tests check_4ea9200a929a_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第四十二条（节选）　街道办事处、乡镇人民政府和县区有关行政主管部门加强对专业经营单位的监督检查，督促专业经营单位履行维护管理义务。
工作措施与目标分列核对
-/
def check_a5538cdc7801_42 : Rule :=
  ⟨"街道办事处、乡镇人民政府和县区有关行政主管部门", ["加强"], "对专业经营单位的监督检查，督促专业经营单位履行维护管理义务"⟩
theorem rule_a5538cdc7801_42 (e : Evidence) (f : String → Fact) :
    ((review check_a5538cdc7801_42 e).1 = .recorded ↔
      check_a5538cdc7801_42.verbs ≠ [] ∧ e.scope check_a5538cdc7801_42.context = .yes ∧
      e.sameSubject check_a5538cdc7801_42.subject = .yes ∧
      ∀ v ∈ check_a5538cdc7801_42.verbs, e.measure v check_a5538cdc7801_42.subject = .yes) ∧
    review check_a5538cdc7801_42 {e with outcome := f} = ((review check_a5538cdc7801_42 e).1, f check_a5538cdc7801_42.subject) :=
  ⟨recorded_iff check_a5538cdc7801_42 e, outcome_independent check_a5538cdc7801_42 e f⟩
example : tests check_a5538cdc7801_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
