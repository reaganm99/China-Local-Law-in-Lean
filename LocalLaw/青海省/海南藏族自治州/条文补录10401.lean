import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第八条（节选）　州人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_ce90999cf0a1_8 : Rule :=
  ⟨"州人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_ce90999cf0a1_8 (e : Evidence) (f : String → Fact) :
    ((review check_ce90999cf0a1_8 e).1 = .recorded ↔
      check_ce90999cf0a1_8.verbs ≠ [] ∧ e.scope check_ce90999cf0a1_8.context = .yes ∧
      e.sameSubject check_ce90999cf0a1_8.subject = .yes ∧
      ∀ v ∈ check_ce90999cf0a1_8.verbs, e.measure v check_ce90999cf0a1_8.subject = .yes) ∧
    review check_ce90999cf0a1_8 {e with outcome := f} = ((review check_ce90999cf0a1_8 e).1, f check_ce90999cf0a1_8.subject) :=
  ⟨recorded_iff check_ce90999cf0a1_8 e, outcome_independent check_ce90999cf0a1_8 e f⟩
example : tests check_ce90999cf0a1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第十九条（节选）　自治州、县人民政府及其有关部门支持数据中心、高端制造业、高载能产业等项目建设分布式光伏或者探索采用建设清洁能源直供电等方式提升绿电消费比例，推动绿色算力等降低产业用电成本。
工作措施与目标分列核对
-/
def check_aa407425dced_19 : Rule :=
  ⟨"自治州、县人民政府及其有关部门", ["支持"], "数据中心、高端制造业、高载能产业等项目建设分布式光伏或者探索采用建设清洁能源直供电等方式提升绿电消费比例，推动绿色算力等降低产业用电成本"⟩
theorem rule_aa407425dced_19 (e : Evidence) (f : String → Fact) :
    ((review check_aa407425dced_19 e).1 = .recorded ↔
      check_aa407425dced_19.verbs ≠ [] ∧ e.scope check_aa407425dced_19.context = .yes ∧
      e.sameSubject check_aa407425dced_19.subject = .yes ∧
      ∀ v ∈ check_aa407425dced_19.verbs, e.measure v check_aa407425dced_19.subject = .yes) ∧
    review check_aa407425dced_19 {e with outcome := f} = ((review check_aa407425dced_19 e).1, f check_aa407425dced_19.subject) :=
  ⟨recorded_iff check_aa407425dced_19 e, outcome_independent check_aa407425dced_19 e f⟩
example : tests check_aa407425dced_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第二十九条（节选）　自治州、县人民政府鼓励社会资本以市场化方式单独或者共同发起设立清洁能源产业发展基金，支持清洁能源产业创新发展。
工作措施与目标分列核对
-/
def check_aa407425dced_29 : Rule :=
  ⟨"自治州、县人民政府", ["鼓励"], "社会资本以市场化方式单独或者共同发起设立清洁能源产业发展基金，支持清洁能源产业创新发展"⟩
theorem rule_aa407425dced_29 (e : Evidence) (f : String → Fact) :
    ((review check_aa407425dced_29 e).1 = .recorded ↔
      check_aa407425dced_29.verbs ≠ [] ∧ e.scope check_aa407425dced_29.context = .yes ∧
      e.sameSubject check_aa407425dced_29.subject = .yes ∧
      ∀ v ∈ check_aa407425dced_29.verbs, e.measure v check_aa407425dced_29.subject = .yes) ∧
    review check_aa407425dced_29 {e with outcome := f} = ((review check_aa407425dced_29 e).1, f check_aa407425dced_29.subject) :=
  ⟨recorded_iff check_aa407425dced_29 e, outcome_independent check_aa407425dced_29 e f⟩
example : tests check_aa407425dced_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
