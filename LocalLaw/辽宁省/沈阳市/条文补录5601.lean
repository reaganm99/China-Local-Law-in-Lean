import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第十二条（节选）　新建城市社区的综合服务设施应当与住宅建设项目同步规划、同步建设、同步验收、同步交付使用。
配套多阶段核对
-/
def check_d4a0d6f40023_12 : Rule := ⟨"新建城市社区的综合服务设施", "住宅建设项目", .plan, [.build, .inspect, .deliverAndUse]⟩
theorem rule_d4a0d6f40023_12 (e : Evidence) :
    review check_d4a0d6f40023_12 e = .met ↔ coordinated check_d4a0d6f40023_12 e :=
  coordinated_iff check_d4a0d6f40023_12 e
example : tests check_d4a0d6f40023_12 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第九条（节选）　建设项目的职业病防护设施应当与主体工程同时设计、同时施工、同时投入生产和使用。
配套多阶段核对
-/
def check_2510e7210ace_9 : Rule := ⟨"建设项目的职业病防护设施", "主体工程", .design, [.construct, .produceAndUse]⟩
theorem rule_2510e7210ace_9 (e : Evidence) :
    review check_2510e7210ace_9 e = .met ↔ coordinated check_2510e7210ace_9 e :=
  coordinated_iff check_2510e7210ace_9 e
example : tests check_2510e7210ace_9 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
