import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八十七条（节选）　常务委员会工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_eed50226ea34_87 : Rule :=
  ⟨"常务委员会工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_eed50226ea34_87 (e : Evidence) (f : String → Fact) :
    ((review check_eed50226ea34_87 e).1 = .recorded ↔
      check_eed50226ea34_87.verbs ≠ [] ∧ e.scope check_eed50226ea34_87.context = .yes ∧
      e.sameSubject check_eed50226ea34_87.subject = .yes ∧
      ∀ v ∈ check_eed50226ea34_87.verbs, e.measure v check_eed50226ea34_87.subject = .yes) ∧
    review check_eed50226ea34_87 {e with outcome := f} = ((review check_eed50226ea34_87 e).1, f check_eed50226ea34_87.subject) :=
  ⟨recorded_iff check_eed50226ea34_87 e, outcome_independent check_eed50226ea34_87 e f⟩
example : tests check_eed50226ea34_87 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第四条（节选）　政府鼓励采用先进的科学技术和管理方法提高工程质量。
工作措施与目标分列核对
-/
def check_0fff5969e256_4 : Rule :=
  ⟨"政府", ["鼓励"], "采用先进的科学技术和管理方法提高工程质量"⟩
theorem rule_0fff5969e256_4 (e : Evidence) (f : String → Fact) :
    ((review check_0fff5969e256_4 e).1 = .recorded ↔
      check_0fff5969e256_4.verbs ≠ [] ∧ e.scope check_0fff5969e256_4.context = .yes ∧
      e.sameSubject check_0fff5969e256_4.subject = .yes ∧
      ∀ v ∈ check_0fff5969e256_4.verbs, e.measure v check_0fff5969e256_4.subject = .yes) ∧
    review check_0fff5969e256_4 {e with outcome := f} = ((review check_0fff5969e256_4 e).1, f check_0fff5969e256_4.subject) :=
  ⟨recorded_iff check_0fff5969e256_4 e, outcome_independent check_0fff5969e256_4 e f⟩
example : tests check_0fff5969e256_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第十四条（节选）　政府鼓励和支持企业、行业组织及其他社会组织或者个人建立实际操作训练基地。
两项措施逐项核对
-/
def check_7dfff63d680e_14 : Rule :=
  ⟨"政府", ["鼓励", "支持"], "企业、行业组织及其他社会组织或者个人建立实际操作训练基地"⟩
theorem rule_7dfff63d680e_14 (e : Evidence) (f : String → Fact) :
    ((review check_7dfff63d680e_14 e).1 = .recorded ↔
      check_7dfff63d680e_14.verbs ≠ [] ∧ e.scope check_7dfff63d680e_14.context = .yes ∧
      e.sameSubject check_7dfff63d680e_14.subject = .yes ∧
      ∀ v ∈ check_7dfff63d680e_14.verbs, e.measure v check_7dfff63d680e_14.subject = .yes) ∧
    review check_7dfff63d680e_14 {e with outcome := f} = ((review check_7dfff63d680e_14 e).1, f check_7dfff63d680e_14.subject) :=
  ⟨recorded_iff check_7dfff63d680e_14 e, outcome_independent check_7dfff63d680e_14 e f⟩
example : tests check_7dfff63d680e_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第二十六条（节选）　政府采取各种措施，建立和完善职业训练保障体系，鼓励通过多种渠道依法筹集发展职业训练的经费。
工作措施与目标分列核对
-/
def check_7dfff63d680e_26 : Rule :=
  ⟨"政府", ["采取"], "各种措施，建立和完善职业训练保障体系，鼓励通过多种渠道依法筹集发展职业训练的经费"⟩
theorem rule_7dfff63d680e_26 (e : Evidence) (f : String → Fact) :
    ((review check_7dfff63d680e_26 e).1 = .recorded ↔
      check_7dfff63d680e_26.verbs ≠ [] ∧ e.scope check_7dfff63d680e_26.context = .yes ∧
      e.sameSubject check_7dfff63d680e_26.subject = .yes ∧
      ∀ v ∈ check_7dfff63d680e_26.verbs, e.measure v check_7dfff63d680e_26.subject = .yes) ∧
    review check_7dfff63d680e_26 {e with outcome := f} = ((review check_7dfff63d680e_26 e).1, f check_7dfff63d680e_26.subject) :=
  ⟨recorded_iff check_7dfff63d680e_26 e, outcome_independent check_7dfff63d680e_26 e f⟩
example : tests check_7dfff63d680e_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第三十九条（节选）　鼓励和扶持开发、生产、销售和使用易回收利用、易处置或者在环境中易消纳、可降解的新材料、新产品。
两项措施逐项核对
-/
def check_b8df6aa54308_39 : Rule :=
  ⟨"", ["鼓励", "扶持"], "开发、生产、销售和使用易回收利用、易处置或者在环境中易消纳、可降解的新材料、新产品"⟩
theorem rule_b8df6aa54308_39 (e : Evidence) (f : String → Fact) :
    ((review check_b8df6aa54308_39 e).1 = .recorded ↔
      check_b8df6aa54308_39.verbs ≠ [] ∧ e.scope check_b8df6aa54308_39.context = .yes ∧
      e.sameSubject check_b8df6aa54308_39.subject = .yes ∧
      ∀ v ∈ check_b8df6aa54308_39.verbs, e.measure v check_b8df6aa54308_39.subject = .yes) ∧
    review check_b8df6aa54308_39 {e with outcome := f} = ((review check_b8df6aa54308_39 e).1, f check_b8df6aa54308_39.subject) :=
  ⟨recorded_iff check_b8df6aa54308_39 e, outcome_independent check_b8df6aa54308_39 e f⟩
example : tests check_b8df6aa54308_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
