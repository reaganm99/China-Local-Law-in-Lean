import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第二十四条（节选）　新建、改建、扩建建（构）筑物的各类夜景灯饰应当与主体建筑同时设计、同时施工、同时验收。
配套多阶段核对
-/
def check_9c5f62fb3172_24 : Rule := ⟨"新建、改建、扩建建（构）筑物的各类夜景灯饰", "主体建筑", .design, [.construct, .inspect]⟩
theorem rule_9c5f62fb3172_24 (e : Evidence) :
    review check_9c5f62fb3172_24 e = .met ↔ coordinated check_9c5f62fb3172_24 e :=
  coordinated_iff check_9c5f62fb3172_24 e
example : tests check_9c5f62fb3172_24 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第十四条（节选）　城市新建、扩建、改建工程项目，需要绿化的，附属绿化工程必须与主体工程同步规划、同步设计，
配套多阶段核对
-/
def check_025ff1eca78b_14 : Rule := ⟨"城市新建、扩建、改建工程项目，需要绿化的，附属绿化工程", "主体工程", .plan, [.design]⟩
theorem rule_025ff1eca78b_14 (e : Evidence) :
    review check_025ff1eca78b_14 e = .met ↔ coordinated check_025ff1eca78b_14 e :=
  coordinated_iff check_025ff1eca78b_14 e
example : tests check_025ff1eca78b_14 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
