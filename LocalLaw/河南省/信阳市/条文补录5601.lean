import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第十三条（节选）　配建的停车设施应当与主体工程同步规划、同步建设、同步验收和同步投入使用。
配套多阶段核对
-/
def check_878f8b2750ab_13 : Rule := ⟨"配建的停车设施", "主体工程", .plan, [.build, .inspect, .use]⟩
theorem rule_878f8b2750ab_13 (e : Evidence) :
    review check_878f8b2750ab_13 e = .met ↔ coordinated check_878f8b2750ab_13 e :=
  coordinated_iff check_878f8b2750ab_13 e
example : tests check_878f8b2750ab_13 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第十二条（节选）　新建住宅小区、城市更新居民区的社区综合服务设施用房应当与住宅建设项目同步规划、同步建设、同步验收、同步交付使用。
配套多阶段核对
-/
def check_dc728825f41d_12 : Rule := ⟨"新建住宅小区、城市更新居民区的社区综合服务设施用房", "住宅建设项目", .plan, [.build, .inspect, .deliverAndUse]⟩
theorem rule_dc728825f41d_12 (e : Evidence) :
    review check_dc728825f41d_12 e = .met ↔ coordinated check_dc728825f41d_12 e :=
  coordinated_iff check_dc728825f41d_12 e
example : tests check_dc728825f41d_12 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
