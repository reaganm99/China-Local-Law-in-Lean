import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第十六条（节选）　自治区加强宗教事务管理法治化，保护合法、制止非法、遏制极端、抵御渗透、打击犯罪，依法管理活佛转世事务，深入开展宪法法律、宗教法规政策和国家意识、公民意识、法治意识宣传教育，建立健全依法管理、民主管理、社会管理、自我管理相结合的宗教活动场所管理机制，维护宗教领域和谐稳定。
地方措施的行为与目标分别核实
-/
def check_c64de994d8bc_16 : Rule :=
  ⟨"自治区", ["加强"], "宗教事务管理法治化，保护合法、制止非法、遏制极端、抵御渗透、打击犯罪，依法管理活佛转世事务，深入开展宪法法律、宗教法规政策和国家意识、公民意识、法治意识宣传教育，建立健全依法管理、民主管理、社会管理、自我管理相结合的宗教活动场所管理机制，维护宗教领域和谐稳定"⟩
theorem rule_c64de994d8bc_16 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_16 e).1 = .recorded ↔
      check_c64de994d8bc_16.verbs ≠ [] ∧ e.scope check_c64de994d8bc_16.context = .yes ∧
      e.sameSubject check_c64de994d8bc_16.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_16.verbs, e.measure v check_c64de994d8bc_16.subject = .yes) ∧
    review check_c64de994d8bc_16 {e with outcome := f} = ((review check_c64de994d8bc_16 e).1, f check_c64de994d8bc_16.subject) :=
  ⟨recorded_iff check_c64de994d8bc_16 e, outcome_independent check_c64de994d8bc_16 e f⟩
example : tests check_c64de994d8bc_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
