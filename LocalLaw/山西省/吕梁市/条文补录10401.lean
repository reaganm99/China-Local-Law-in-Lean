import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第二十四条（节选）　县人民政府实行县、乡（镇）河长制，做好入库河流管理工作。
工作措施与目标分列核对
-/
def check_d1f860fe7ac5_24 : Rule :=
  ⟨"县人民政府", ["实行"], "县、乡（镇）河长制，做好入库河流管理工作"⟩
theorem rule_d1f860fe7ac5_24 (e : Evidence) (f : String → Fact) :
    ((review check_d1f860fe7ac5_24 e).1 = .recorded ↔
      check_d1f860fe7ac5_24.verbs ≠ [] ∧ e.scope check_d1f860fe7ac5_24.context = .yes ∧
      e.sameSubject check_d1f860fe7ac5_24.subject = .yes ∧
      ∀ v ∈ check_d1f860fe7ac5_24.verbs, e.measure v check_d1f860fe7ac5_24.subject = .yes) ∧
    review check_d1f860fe7ac5_24 {e with outcome := f} = ((review check_d1f860fe7ac5_24 e).1, f check_d1f860fe7ac5_24.subject) :=
  ⟨recorded_iff check_d1f860fe7ac5_24 e, outcome_independent check_d1f860fe7ac5_24 e f⟩
example : tests check_d1f860fe7ac5_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
