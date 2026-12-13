import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第二十九条（节选）　各级供销合作社依法行使本级社有资产占有、使用、收益和处分的权利。
专门事项的工作原则与地方行动
-/
def check_c61d383ebe2d_29 : Rule :=
  ⟨"各级供销合作社依法", ["行使"], "本级社有资产占有、使用、收益和处分的权利"⟩
theorem rule_c61d383ebe2d_29 (e : Evidence) (f : String → Fact) :
    ((review check_c61d383ebe2d_29 e).1 = .recorded ↔
      check_c61d383ebe2d_29.verbs ≠ [] ∧ e.scope check_c61d383ebe2d_29.context = .yes ∧
      e.sameSubject check_c61d383ebe2d_29.subject = .yes ∧
      ∀ v ∈ check_c61d383ebe2d_29.verbs, e.measure v check_c61d383ebe2d_29.subject = .yes) ∧
    review check_c61d383ebe2d_29 {e with outcome := f} = ((review check_c61d383ebe2d_29 e).1, f check_c61d383ebe2d_29.subject) :=
  ⟨recorded_iff check_c61d383ebe2d_29 e, outcome_independent check_c61d383ebe2d_29 e f⟩
example : tests check_c61d383ebe2d_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第十九条（节选）　矿山企业的安全机构或专职安全人员具体负责本企业的安全工作。
专门事项的工作原则与地方行动
-/
def check_6ecc53321c72_19 : Rule :=
  ⟨"矿山企业的安全机构或专职安全人员具体", ["负责"], "本企业的安全工作"⟩
theorem rule_6ecc53321c72_19 (e : Evidence) (f : String → Fact) :
    ((review check_6ecc53321c72_19 e).1 = .recorded ↔
      check_6ecc53321c72_19.verbs ≠ [] ∧ e.scope check_6ecc53321c72_19.context = .yes ∧
      e.sameSubject check_6ecc53321c72_19.subject = .yes ∧
      ∀ v ∈ check_6ecc53321c72_19.verbs, e.measure v check_6ecc53321c72_19.subject = .yes) ∧
    review check_6ecc53321c72_19 {e with outcome := f} = ((review check_6ecc53321c72_19 e).1, f check_6ecc53321c72_19.subject) :=
  ⟨recorded_iff check_6ecc53321c72_19 e, outcome_independent check_6ecc53321c72_19 e f⟩
example : tests check_6ecc53321c72_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第七条（节选）　省、省辖市社会信用信息管理服务机构具体负责本级信用信息共享平台的建设、运行和维护工作，提供社会信用信息应用和服务。
专门事项的工作原则与地方行动
-/
def check_d26d6050f7b1_7 : Rule :=
  ⟨"省、省辖市社会信用信息管理服务机构具体", ["负责"], "本级信用信息共享平台的建设、运行和维护工作，提供社会信用信息应用和服务"⟩
theorem rule_d26d6050f7b1_7 (e : Evidence) (f : String → Fact) :
    ((review check_d26d6050f7b1_7 e).1 = .recorded ↔
      check_d26d6050f7b1_7.verbs ≠ [] ∧ e.scope check_d26d6050f7b1_7.context = .yes ∧
      e.sameSubject check_d26d6050f7b1_7.subject = .yes ∧
      ∀ v ∈ check_d26d6050f7b1_7.verbs, e.measure v check_d26d6050f7b1_7.subject = .yes) ∧
    review check_d26d6050f7b1_7 {e with outcome := f} = ((review check_d26d6050f7b1_7 e).1, f check_d26d6050f7b1_7.subject) :=
  ⟨recorded_iff check_d26d6050f7b1_7 e, outcome_independent check_d26d6050f7b1_7 e f⟩
example : tests check_d26d6050f7b1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第三十四条（节选）　行政机关、司法机关、仲裁机构和调解组织加强诉调、警调、访调等对接协同，参与社会治安综合治理中心的规范化运行工作，推动矛盾纠纷实质性化解。
专门事项的工作原则与地方行动
-/
def check_414b8e932f98_34 : Rule :=
  ⟨"行政机关、司法机关、仲裁机构和调解组织", ["加强"], "诉调、警调、访调等对接协同，参与社会治安综合治理中心的规范化运行工作，推动矛盾纠纷实质性化解"⟩
theorem rule_414b8e932f98_34 (e : Evidence) (f : String → Fact) :
    ((review check_414b8e932f98_34 e).1 = .recorded ↔
      check_414b8e932f98_34.verbs ≠ [] ∧ e.scope check_414b8e932f98_34.context = .yes ∧
      e.sameSubject check_414b8e932f98_34.subject = .yes ∧
      ∀ v ∈ check_414b8e932f98_34.verbs, e.measure v check_414b8e932f98_34.subject = .yes) ∧
    review check_414b8e932f98_34 {e with outcome := f} = ((review check_414b8e932f98_34 e).1, f check_414b8e932f98_34.subject) :=
  ⟨recorded_iff check_414b8e932f98_34 e, outcome_independent check_414b8e932f98_34 e f⟩
example : tests check_414b8e932f98_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
