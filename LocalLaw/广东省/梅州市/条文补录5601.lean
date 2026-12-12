import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第四十八条（节选）　建设工程分期建设的，配套环境卫生设施应当与首期工程同时交付使用。
配套单阶段核对
-/
def check_e4f9fb83b21e_48 : Rule := ⟨"建设工程分期建设的，配套环境卫生设施", "首期工程", .deliverAndUse, []⟩
theorem rule_e4f9fb83b21e_48 (e : Evidence) :
    review check_e4f9fb83b21e_48 e = .met ↔ coordinated check_e4f9fb83b21e_48 e :=
  coordinated_iff check_e4f9fb83b21e_48 e
example : tests check_e4f9fb83b21e_48 =
    [.met, .unmet, .unmet, .pending, .met, .met, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
