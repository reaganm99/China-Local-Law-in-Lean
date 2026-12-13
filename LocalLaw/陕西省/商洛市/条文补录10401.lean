import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第二十六条（节选）　市、县（区）精神文明建设办公室建立不文明行为重点治理清单制度，定期公布不文明行为重点治理清单，开展重点监督、联合执法，及时发现、劝阻、制止、查处不文明行为，不断提升群众文明素质和社会文明程度。
工作措施与目标分列核对
-/
def check_230b6b215b5e_26 : Rule :=
  ⟨"市、县（区）精神文明建设办公室", ["建立"], "不文明行为重点治理清单制度，定期公布不文明行为重点治理清单，开展重点监督、联合执法，及时发现、劝阻、制止、查处不文明行为，不断提升群众文明素质和社会文明程度"⟩
theorem rule_230b6b215b5e_26 (e : Evidence) (f : String → Fact) :
    ((review check_230b6b215b5e_26 e).1 = .recorded ↔
      check_230b6b215b5e_26.verbs ≠ [] ∧ e.scope check_230b6b215b5e_26.context = .yes ∧
      e.sameSubject check_230b6b215b5e_26.subject = .yes ∧
      ∀ v ∈ check_230b6b215b5e_26.verbs, e.measure v check_230b6b215b5e_26.subject = .yes) ∧
    review check_230b6b215b5e_26 {e with outcome := f} = ((review check_230b6b215b5e_26 e).1, f check_230b6b215b5e_26.subject) :=
  ⟨recorded_iff check_230b6b215b5e_26 e, outcome_independent check_230b6b215b5e_26 e f⟩
example : tests check_230b6b215b5e_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第二十六条（节选）　市、县（区）住房和城乡建设部门组织对现行建设工程项目的行政审批事项、流程、条件、内容进行整合，将海绵城市建设管理内容纳入建设工程项目管理全过程。
工作措施与目标分列核对
-/
def check_1b6df95c55ff_26 : Rule :=
  ⟨"市、县（区）住房和城乡建设部门", ["组织"], "对现行建设工程项目的行政审批事项、流程、条件、内容进行整合，将海绵城市建设管理内容纳入建设工程项目管理全过程"⟩
theorem rule_1b6df95c55ff_26 (e : Evidence) (f : String → Fact) :
    ((review check_1b6df95c55ff_26 e).1 = .recorded ↔
      check_1b6df95c55ff_26.verbs ≠ [] ∧ e.scope check_1b6df95c55ff_26.context = .yes ∧
      e.sameSubject check_1b6df95c55ff_26.subject = .yes ∧
      ∀ v ∈ check_1b6df95c55ff_26.verbs, e.measure v check_1b6df95c55ff_26.subject = .yes) ∧
    review check_1b6df95c55ff_26 {e with outcome := f} = ((review check_1b6df95c55ff_26 e).1, f check_1b6df95c55ff_26.subject) :=
  ⟨recorded_iff check_1b6df95c55ff_26 e, outcome_independent check_1b6df95c55ff_26 e f⟩
example : tests check_1b6df95c55ff_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
