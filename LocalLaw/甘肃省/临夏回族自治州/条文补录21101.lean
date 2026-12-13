import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第四十一条（节选）　自治州人民政府有关部门会同三市（州）人民政府有关部门共建黄河文化研究基地、协同创新平台，开展黄河文化系统研究，推动合作交流、联合培养、联合攻关、成果共享与转化应用。
地方治理明确措施的记录
-/
def check_0ad06c494d1c_41 : Rule :=
  ⟨"自治州人民政府有关部门会同三市（州）人民政府有关部门共建黄河文化研究基地、协同创新平台，", ["开展"], "黄河文化系统研究"⟩
theorem rule_0ad06c494d1c_41 (e : Evidence) (f : String → Fact) :
    ((review check_0ad06c494d1c_41 e).1 = .recorded ↔
      check_0ad06c494d1c_41.verbs ≠ [] ∧ e.scope check_0ad06c494d1c_41.context = .yes ∧
      e.sameSubject check_0ad06c494d1c_41.subject = .yes ∧
      ∀ v ∈ check_0ad06c494d1c_41.verbs, e.measure v check_0ad06c494d1c_41.subject = .yes) ∧
    review check_0ad06c494d1c_41 {e with outcome := f} = ((review check_0ad06c494d1c_41 e).1, f check_0ad06c494d1c_41.subject) :=
  ⟨recorded_iff check_0ad06c494d1c_41 e, outcome_independent check_0ad06c494d1c_41 e f⟩
example : tests check_0ad06c494d1c_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
