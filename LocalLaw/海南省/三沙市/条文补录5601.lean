import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第十六条（节选）　新建、改建、扩建建设项目的集水、节水设施应当与主体工程同时设计、同时施工、同时投入使用。
配套多阶段核对
-/
def check_625b6affa2c4_16 : Rule := ⟨"新建、改建、扩建建设项目的集水、节水设施", "主体工程", .design, [.construct, .use]⟩
theorem rule_625b6affa2c4_16 (e : Evidence) :
    review check_625b6affa2c4_16 e = .met ↔ coordinated check_625b6affa2c4_16 e :=
  coordinated_iff check_625b6affa2c4_16 e
example : tests check_625b6affa2c4_16 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
