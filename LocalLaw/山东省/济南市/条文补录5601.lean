import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第八条（节选）　城市供水设施应当与主体工程同时设计、同时施工、同时投入使用。
配套多阶段核对
-/
def check_9af1d8333214_8 : Rule := ⟨"城市供水设施", "主体工程", .design, [.construct, .use]⟩
theorem rule_9af1d8333214_8 (e : Evidence) :
    review check_9af1d8333214_8 e = .met ↔ coordinated check_9af1d8333214_8 e :=
  coordinated_iff check_9af1d8333214_8 e
example : tests check_9af1d8333214_8 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第三十五条（节选）　新建、改建、扩建工程的城市照明设施应当与主体工程同步设计、同步施工、同步验收、同步投入使用。
配套多阶段核对
-/
def check_62465ef20e47_35 : Rule := ⟨"新建、改建、扩建工程的城市照明设施", "主体工程", .design, [.construct, .inspect, .use]⟩
theorem rule_62465ef20e47_35 (e : Evidence) :
    review check_62465ef20e47_35 e = .met ↔ coordinated check_62465ef20e47_35 e :=
  coordinated_iff check_62465ef20e47_35 e
example : tests check_62465ef20e47_35 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第十一条（节选）　在市政燃气管网覆盖范围内，配套建设的燃气工程项目应当与主体工程同时设计、同时施工、同时投入使用。
配套多阶段核对
-/
def check_828f9557fba9_11 : Rule := ⟨"在市政燃气管网覆盖范围内，配套建设的燃气工程项目", "主体工程", .design, [.construct, .use]⟩
theorem rule_828f9557fba9_11 (e : Evidence) :
    review check_828f9557fba9_11 e = .met ↔ coordinated check_828f9557fba9_11 e :=
  coordinated_iff check_828f9557fba9_11 e
example : tests check_828f9557fba9_11 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
