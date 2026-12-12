import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第九条（节选）　城市新区内综合管廊的建设应当与道路项目同步实施。
配套单阶段核对
-/
def check_1173fc86e5ae_9 : Rule := ⟨"城市新区内综合管廊的建设", "道路项目", .implement, []⟩
theorem rule_1173fc86e5ae_9 (e : Evidence) :
    review check_1173fc86e5ae_9 e = .met ↔ coordinated check_1173fc86e5ae_9 e :=
  coordinated_iff check_1173fc86e5ae_9 e
example : tests check_1173fc86e5ae_9 =
    [.met, .unmet, .unmet, .pending, .met, .met, .unmet, .outside, .pending, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第十五条（节选）　建设工程项目的附属绿化工程应当与主体工程同步规划、同步设计、同步实施。
配套多阶段核对
-/
def check_1b4dd39acc1e_15 : Rule := ⟨"建设工程项目的附属绿化工程", "主体工程", .plan, [.design, .implement]⟩
theorem rule_1b4dd39acc1e_15 (e : Evidence) :
    review check_1b4dd39acc1e_15 e = .met ↔ coordinated check_1b4dd39acc1e_15 e :=
  coordinated_iff check_1b4dd39acc1e_15 e
example : tests check_1b4dd39acc1e_15 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
