import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第十五条（节选）　新建、扩建、改建工程，需实施二次供水的，二次供水设施应与主体工程同时设计、同时施工、同时交付使用。
配套多阶段核对
-/
def check_59caad0b5898_15 : Rule := ⟨"新建、扩建、改建工程，需实施二次供水的，二次供水设施", "主体工程", .design, [.construct, .deliverAndUse]⟩
theorem rule_59caad0b5898_15 (e : Evidence) :
    review check_59caad0b5898_15 e = .met ↔ coordinated check_59caad0b5898_15 e :=
  coordinated_iff check_59caad0b5898_15 e
example : tests check_59caad0b5898_15 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第十四条（节选）　建设项目的附属绿化工程应当与主体工程同步设计、同步建设、同步验收。
配套多阶段核对
-/
def check_ac4ce39fa7fc_14 : Rule := ⟨"建设项目的附属绿化工程", "主体工程", .design, [.build, .inspect]⟩
theorem rule_ac4ce39fa7fc_14 (e : Evidence) :
    review check_ac4ce39fa7fc_14 e = .met ↔ coordinated check_ac4ce39fa7fc_14 e :=
  coordinated_iff check_ac4ce39fa7fc_14 e
example : tests check_ac4ce39fa7fc_14 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
