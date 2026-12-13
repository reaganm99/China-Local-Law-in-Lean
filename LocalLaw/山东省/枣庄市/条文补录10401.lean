import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第三十三条（节选）　支持举办石榴产业发展大会、盆景展销会等展会，鼓励开展榴花节、采摘节、文化节等石榴系列节庆活动。
工作措施与目标分列核对
-/
def check_48e95e2d42da_33 : Rule :=
  ⟨"", ["支持"], "举办石榴产业发展大会、盆景展销会等展会，鼓励开展榴花节、采摘节、文化节等石榴系列节庆活动"⟩
theorem rule_48e95e2d42da_33 (e : Evidence) (f : String → Fact) :
    ((review check_48e95e2d42da_33 e).1 = .recorded ↔
      check_48e95e2d42da_33.verbs ≠ [] ∧ e.scope check_48e95e2d42da_33.context = .yes ∧
      e.sameSubject check_48e95e2d42da_33.subject = .yes ∧
      ∀ v ∈ check_48e95e2d42da_33.verbs, e.measure v check_48e95e2d42da_33.subject = .yes) ∧
    review check_48e95e2d42da_33 {e with outcome := f} = ((review check_48e95e2d42da_33 e).1, f check_48e95e2d42da_33.subject) :=
  ⟨recorded_iff check_48e95e2d42da_33 e, outcome_independent check_48e95e2d42da_33 e f⟩
example : tests check_48e95e2d42da_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第五十一条（节选）　鼓励金融机构优化服务模式，开发特色金融产品，运用再贷款、再贴现等结构性货币政策工具，单列专项额度，加大对石榴产业发展的支持力度。
工作措施与目标分列核对
-/
def check_48e95e2d42da_51 : Rule :=
  ⟨"", ["鼓励"], "金融机构优化服务模式，开发特色金融产品，运用再贷款、再贴现等结构性货币政策工具，单列专项额度，加大对石榴产业发展的支持力度"⟩
theorem rule_48e95e2d42da_51 (e : Evidence) (f : String → Fact) :
    ((review check_48e95e2d42da_51 e).1 = .recorded ↔
      check_48e95e2d42da_51.verbs ≠ [] ∧ e.scope check_48e95e2d42da_51.context = .yes ∧
      e.sameSubject check_48e95e2d42da_51.subject = .yes ∧
      ∀ v ∈ check_48e95e2d42da_51.verbs, e.measure v check_48e95e2d42da_51.subject = .yes) ∧
    review check_48e95e2d42da_51 {e with outcome := f} = ((review check_48e95e2d42da_51 e).1, f check_48e95e2d42da_51.subject) :=
  ⟨recorded_iff check_48e95e2d42da_51 e, outcome_independent check_48e95e2d42da_51 e f⟩
example : tests check_48e95e2d42da_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第十三条（节选）　支持废旧锂电池梯次综合利用和绿色环保拆解回收，鼓励建设废旧锂电池集中收集、存储中心，打造锂电池循环利用产业基地。
工作措施与目标分列核对
-/
def check_b0b9e1d36b95_13 : Rule :=
  ⟨"", ["支持"], "废旧锂电池梯次综合利用和绿色环保拆解回收，鼓励建设废旧锂电池集中收集、存储中心，打造锂电池循环利用产业基地"⟩
theorem rule_b0b9e1d36b95_13 (e : Evidence) (f : String → Fact) :
    ((review check_b0b9e1d36b95_13 e).1 = .recorded ↔
      check_b0b9e1d36b95_13.verbs ≠ [] ∧ e.scope check_b0b9e1d36b95_13.context = .yes ∧
      e.sameSubject check_b0b9e1d36b95_13.subject = .yes ∧
      ∀ v ∈ check_b0b9e1d36b95_13.verbs, e.measure v check_b0b9e1d36b95_13.subject = .yes) ∧
    review check_b0b9e1d36b95_13 {e with outcome := f} = ((review check_b0b9e1d36b95_13 e).1, f check_b0b9e1d36b95_13.subject) :=
  ⟨recorded_iff check_b0b9e1d36b95_13 e, outcome_independent check_b0b9e1d36b95_13 e f⟩
example : tests check_b0b9e1d36b95_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第三十七条（节选）　建立健全锂电行业组织，鼓励其提供创业培育和辅导、知识产权保护、投资融资、技术研发、人才培养等服务。
工作措施与目标分列核对
-/
def check_b0b9e1d36b95_37 : Rule :=
  ⟨"建立健全锂电行业组织，", ["鼓励"], "其提供创业培育和辅导、知识产权保护、投资融资、技术研发、人才培养等服务"⟩
theorem rule_b0b9e1d36b95_37 (e : Evidence) (f : String → Fact) :
    ((review check_b0b9e1d36b95_37 e).1 = .recorded ↔
      check_b0b9e1d36b95_37.verbs ≠ [] ∧ e.scope check_b0b9e1d36b95_37.context = .yes ∧
      e.sameSubject check_b0b9e1d36b95_37.subject = .yes ∧
      ∀ v ∈ check_b0b9e1d36b95_37.verbs, e.measure v check_b0b9e1d36b95_37.subject = .yes) ∧
    review check_b0b9e1d36b95_37 {e with outcome := f} = ((review check_b0b9e1d36b95_37 e).1, f check_b0b9e1d36b95_37.subject) :=
  ⟨recorded_iff check_b0b9e1d36b95_37 e, outcome_independent check_b0b9e1d36b95_37 e f⟩
example : tests check_b0b9e1d36b95_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第三十八条（节选）　鼓励在本市举办锂电产业领域的展览、赛事、论坛、学术交流等活动，支持企业参与国际博览、产业合作，推动锂电相关产品在国内外示范应用。
工作措施与目标分列核对
-/
def check_b0b9e1d36b95_38 : Rule :=
  ⟨"", ["鼓励"], "在本市举办锂电产业领域的展览、赛事、论坛、学术交流等活动，支持企业参与国际博览、产业合作，推动锂电相关产品在国内外示范应用"⟩
theorem rule_b0b9e1d36b95_38 (e : Evidence) (f : String → Fact) :
    ((review check_b0b9e1d36b95_38 e).1 = .recorded ↔
      check_b0b9e1d36b95_38.verbs ≠ [] ∧ e.scope check_b0b9e1d36b95_38.context = .yes ∧
      e.sameSubject check_b0b9e1d36b95_38.subject = .yes ∧
      ∀ v ∈ check_b0b9e1d36b95_38.verbs, e.measure v check_b0b9e1d36b95_38.subject = .yes) ∧
    review check_b0b9e1d36b95_38 {e with outcome := f} = ((review check_b0b9e1d36b95_38 e).1, f check_b0b9e1d36b95_38.subject) :=
  ⟨recorded_iff check_b0b9e1d36b95_38 e, outcome_independent check_b0b9e1d36b95_38 e f⟩
example : tests check_b0b9e1d36b95_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
