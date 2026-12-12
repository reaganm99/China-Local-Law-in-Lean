import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第四十九条（节选）　配套建设的城乡环境卫生设施应当与建设项目主体工程同时设计、同时施工、同时验收，
配套多阶段核对
-/
def check_3b3cf57934b0_49 : Rule := ⟨"配套建设的城乡环境卫生设施", "建设项目主体工程", .design, [.construct, .inspect]⟩
theorem rule_3b3cf57934b0_49 (e : Evidence) :
    review check_3b3cf57934b0_49 e = .met ↔ coordinated check_3b3cf57934b0_49 e :=
  coordinated_iff check_3b3cf57934b0_49 e
example : tests check_3b3cf57934b0_49 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二十四条（节选）　工程项目的附属绿地应当与主体工程同时设计，
配套单阶段核对
-/
def check_69c6da57150c_24 : Rule := ⟨"工程项目的附属绿地", "主体工程", .design, []⟩
theorem rule_69c6da57150c_24 (e : Evidence) :
    review check_69c6da57150c_24 e = .met ↔ coordinated check_69c6da57150c_24 e :=
  coordinated_iff check_69c6da57150c_24 e
example : tests check_69c6da57150c_24 =
    [.met, .unmet, .unmet, .pending, .met, .met, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
