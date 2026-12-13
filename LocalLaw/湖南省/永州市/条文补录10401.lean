import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第十七条（节选）　县（市、区）人民政府依法组织相关部门对农贸市场进行专项检查，加强对农贸市场以及周边环境综合整治工作，建立农贸市场监督管理和考核通报制度。
工作措施与目标分列核对
-/
def check_24c5a6cae68f_17 : Rule :=
  ⟨"县（市、区）人民政府依法", ["组织"], "相关部门对农贸市场进行专项检查，加强对农贸市场以及周边环境综合整治工作，建立农贸市场监督管理和考核通报制度"⟩
theorem rule_24c5a6cae68f_17 (e : Evidence) (f : String → Fact) :
    ((review check_24c5a6cae68f_17 e).1 = .recorded ↔
      check_24c5a6cae68f_17.verbs ≠ [] ∧ e.scope check_24c5a6cae68f_17.context = .yes ∧
      e.sameSubject check_24c5a6cae68f_17.subject = .yes ∧
      ∀ v ∈ check_24c5a6cae68f_17.verbs, e.measure v check_24c5a6cae68f_17.subject = .yes) ∧
    review check_24c5a6cae68f_17 {e with outcome := f} = ((review check_24c5a6cae68f_17 e).1, f check_24c5a6cae68f_17.subject) :=
  ⟨recorded_iff check_24c5a6cae68f_17 e, outcome_independent check_24c5a6cae68f_17 e f⟩
example : tests check_24c5a6cae68f_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
