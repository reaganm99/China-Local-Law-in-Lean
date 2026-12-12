import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第二十八条（节选）　节约用水设施应当与主体工程同时设计、同时施工、同时投入使用。
配套多阶段核对
-/
def check_eebe28fada6e_28 : Rule := ⟨"节约用水设施", "主体工程", .design, [.construct, .use]⟩
theorem rule_eebe28fada6e_28 (e : Evidence) :
    review check_eebe28fada6e_28 e = .met ↔ coordinated check_eebe28fada6e_28 e :=
  coordinated_iff check_eebe28fada6e_28 e
example : tests check_eebe28fada6e_28 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第二十二条（节选）　城市新建和改建居民区的，社区卫生服务设施应当与居民住宅同步规划、同步建设、同步投入使用。
配套多阶段核对
-/
def check_4aac768808f1_22 : Rule := ⟨"城市新建和改建居民区的，社区卫生服务设施", "居民住宅", .plan, [.build, .use]⟩
theorem rule_4aac768808f1_22 (e : Evidence) :
    review check_4aac768808f1_22 e = .met ↔ coordinated check_4aac768808f1_22 e :=
  coordinated_iff check_4aac768808f1_22 e
example : tests check_4aac768808f1_22 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
