import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第七条（节选）　水利工程必要的管理设施应当与主体工程同步设计、同步施工、同步投入使用。
配套多阶段核对
-/
def check_9d12f80c5e90_7 : Rule := ⟨"水利工程必要的管理设施", "主体工程", .design, [.construct, .use]⟩
theorem rule_9d12f80c5e90_7 (e : Evidence) :
    review check_9d12f80c5e90_7 e = .met ↔ coordinated check_9d12f80c5e90_7 e :=
  coordinated_iff check_9d12f80c5e90_7 e
example : tests check_9d12f80c5e90_7 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第四十条（节选）　节水配套设施应当与主体工程同时设计、同时施工、同时验收。
配套多阶段核对
-/
def check_2cd644869775_40 : Rule := ⟨"节水配套设施", "主体工程", .design, [.construct, .inspect]⟩
theorem rule_2cd644869775_40 (e : Evidence) :
    review check_2cd644869775_40 e = .met ↔ coordinated check_2cd644869775_40 e :=
  coordinated_iff check_2cd644869775_40 e
example : tests check_2cd644869775_40 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
