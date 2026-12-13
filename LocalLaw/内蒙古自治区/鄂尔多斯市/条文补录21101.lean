import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第十九条（节选）　恪守职业道德，爱岗敬业，遵守工作制度和操作规范，使用文明、规范用语，尊重服务对象，提高服务水平。
地方治理明确措施的记录
-/
def check_23258f84f155_19 : Rule :=
  ⟨"恪守职业道德，爱岗敬业，", ["遵守"], "工作制度和操作规范"⟩
theorem rule_23258f84f155_19 (e : Evidence) (f : String → Fact) :
    ((review check_23258f84f155_19 e).1 = .recorded ↔
      check_23258f84f155_19.verbs ≠ [] ∧ e.scope check_23258f84f155_19.context = .yes ∧
      e.sameSubject check_23258f84f155_19.subject = .yes ∧
      ∀ v ∈ check_23258f84f155_19.verbs, e.measure v check_23258f84f155_19.subject = .yes) ∧
    review check_23258f84f155_19 {e with outcome := f} = ((review check_23258f84f155_19 e).1, f check_23258f84f155_19.subject) :=
  ⟨recorded_iff check_23258f84f155_19 e, outcome_independent check_23258f84f155_19 e f⟩
example : tests check_23258f84f155_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第四十一条（节选）　各级人民政府要加强自然生态系统保护和修复，完善生态环境治理和生态修复制度。
地方治理明确措施的记录
-/
def check_acf0f3999ed2_41 : Rule :=
  ⟨"各级人民政府要加强自然生态系统保护和修复，", ["完善"], "生态环境治理和生态修复制度"⟩
theorem rule_acf0f3999ed2_41 (e : Evidence) (f : String → Fact) :
    ((review check_acf0f3999ed2_41 e).1 = .recorded ↔
      check_acf0f3999ed2_41.verbs ≠ [] ∧ e.scope check_acf0f3999ed2_41.context = .yes ∧
      e.sameSubject check_acf0f3999ed2_41.subject = .yes ∧
      ∀ v ∈ check_acf0f3999ed2_41.verbs, e.measure v check_acf0f3999ed2_41.subject = .yes) ∧
    review check_acf0f3999ed2_41 {e with outcome := f} = ((review check_acf0f3999ed2_41 e).1, f check_acf0f3999ed2_41.subject) :=
  ⟨recorded_iff check_acf0f3999ed2_41 e, outcome_independent check_acf0f3999ed2_41 e f⟩
example : tests check_acf0f3999ed2_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
