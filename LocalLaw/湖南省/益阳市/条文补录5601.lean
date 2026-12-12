import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第十七条（节选）　需按规定开展环境影响评价的畜禽、水产养殖项目，需要配套建设的环境保护设施必须与养殖主体工程同时设计、同时施工、同时投产使用。
配套多阶段核对
-/
def check_dde632f7bb66_17 : Rule := ⟨"需按规定开展环境影响评价的畜禽、水产养殖项目，需要配套建设的环境保护设施", "养殖主体工程", .design, [.construct, .putInService]⟩
theorem rule_dde632f7bb66_17 (e : Evidence) :
    review check_dde632f7bb66_17 e = .met ↔ coordinated check_dde632f7bb66_17 e :=
  coordinated_iff check_dde632f7bb66_17 e
example : tests check_dde632f7bb66_17 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
