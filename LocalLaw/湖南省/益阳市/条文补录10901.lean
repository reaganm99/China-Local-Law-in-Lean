import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第六条（节选）　市、区人民政府环境保护、国土资源、林业、水务、住房和城乡建设、城市管理、民政、农业、旅游等相关主管部门按照各自法定职责做好山体水体保护工作。
授权范围和办理记录
-/
def check_0aa0c0866e5c_6 : Rule :=
  ⟨"市、区人民政府环境保护、国土资源、林业、水务、住房和城乡建设、城市管理、民政、农业、旅游等相关主管部门", .authorization, "按照各自法定职责", "做好山体水体保护工作"⟩
theorem rule_0aa0c0866e5c_6 (e : Evidence) :
    review check_0aa0c0866e5c_6 e = .recorded ↔ e.scope check_0aa0c0866e5c_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0aa0c0866e5c_6 e = .yes ∧ e.record check_0aa0c0866e5c_6.action = .yes ∧
      e.follows check_0aa0c0866e5c_6.basis check_0aa0c0866e5c_6.action = .yes :=
  recorded_iff check_0aa0c0866e5c_6 e
example : tests check_0aa0c0866e5c_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
