import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第七十三条（节选）　有关的专门委员会、常务委员会办事机构和工作机构加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_625dff11d637_73 : Rule :=
  ⟨"有关的专门委员会、常务委员会办事机构和工作机构", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_625dff11d637_73 (e : Evidence) (f : String → Fact) :
    ((review check_625dff11d637_73 e).1 = .recorded ↔
      check_625dff11d637_73.verbs ≠ [] ∧ e.scope check_625dff11d637_73.context = .yes ∧
      e.sameSubject check_625dff11d637_73.subject = .yes ∧
      ∀ v ∈ check_625dff11d637_73.verbs, e.measure v check_625dff11d637_73.subject = .yes) ∧
    review check_625dff11d637_73 {e with outcome := f} = ((review check_625dff11d637_73 e).1, f check_625dff11d637_73.subject) :=
  ⟨recorded_iff check_625dff11d637_73 e, outcome_independent check_625dff11d637_73 e f⟩
example : tests check_625dff11d637_73 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第十八条（节选）　市、县（区）人民政府支持企业、职业学校、社会组织共同成立实体化运作的产教联盟。
工作措施与目标分列核对
-/
def check_e7f245f3fbe7_18 : Rule :=
  ⟨"市、县（区）人民政府", ["支持"], "企业、职业学校、社会组织共同成立实体化运作的产教联盟"⟩
theorem rule_e7f245f3fbe7_18 (e : Evidence) (f : String → Fact) :
    ((review check_e7f245f3fbe7_18 e).1 = .recorded ↔
      check_e7f245f3fbe7_18.verbs ≠ [] ∧ e.scope check_e7f245f3fbe7_18.context = .yes ∧
      e.sameSubject check_e7f245f3fbe7_18.subject = .yes ∧
      ∀ v ∈ check_e7f245f3fbe7_18.verbs, e.measure v check_e7f245f3fbe7_18.subject = .yes) ∧
    review check_e7f245f3fbe7_18 {e with outcome := f} = ((review check_e7f245f3fbe7_18 e).1, f check_e7f245f3fbe7_18.subject) :=
  ⟨recorded_iff check_e7f245f3fbe7_18 e, outcome_independent check_e7f245f3fbe7_18 e f⟩
example : tests check_e7f245f3fbe7_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第二十四条（节选）　鼓励金融机构创新服务模式，开发适合职业教育产教融合的融资产品和金融服务，支持职业教育产教融合项目建设和产教融合型企业发展，支持职业教育产教融合设施设备更新以及实训基地和信息化建设。
工作措施与目标分列核对
-/
def check_e7f245f3fbe7_24 : Rule :=
  ⟨"", ["鼓励"], "金融机构创新服务模式，开发适合职业教育产教融合的融资产品和金融服务，支持职业教育产教融合项目建设和产教融合型企业发展，支持职业教育产教融合设施设备更新以及实训基地和信息化建设"⟩
theorem rule_e7f245f3fbe7_24 (e : Evidence) (f : String → Fact) :
    ((review check_e7f245f3fbe7_24 e).1 = .recorded ↔
      check_e7f245f3fbe7_24.verbs ≠ [] ∧ e.scope check_e7f245f3fbe7_24.context = .yes ∧
      e.sameSubject check_e7f245f3fbe7_24.subject = .yes ∧
      ∀ v ∈ check_e7f245f3fbe7_24.verbs, e.measure v check_e7f245f3fbe7_24.subject = .yes) ∧
    review check_e7f245f3fbe7_24 {e with outcome := f} = ((review check_e7f245f3fbe7_24 e).1, f check_e7f245f3fbe7_24.subject) :=
  ⟨recorded_iff check_e7f245f3fbe7_24 e, outcome_independent check_e7f245f3fbe7_24 e f⟩
example : tests check_e7f245f3fbe7_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
