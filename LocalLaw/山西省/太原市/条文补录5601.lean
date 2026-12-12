import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第二十九条（节选）　分期建设的住宅建设项目，配建中小学校、幼儿园应当与首期建设项目同步设计、同步施工、同步验收、同步交付使用。
配套多阶段核对
-/
def check_664e89766914_29 : Rule := ⟨"分期建设的住宅建设项目，配建中小学校、幼儿园", "首期建设项目", .design, [.construct, .inspect, .deliverAndUse]⟩
theorem rule_664e89766914_29 (e : Evidence) :
    review check_664e89766914_29 e = .met ↔ coordinated check_664e89766914_29 e :=
  coordinated_iff check_664e89766914_29 e
example : tests check_664e89766914_29 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第十一条（节选）　城市排水设施应当与城市建设主体工程同时设计、同时施工、同时交付使用。
配套多阶段核对
-/
def check_67c417e9b154_11 : Rule := ⟨"城市排水设施", "城市建设主体工程", .design, [.construct, .deliverAndUse]⟩
theorem rule_67c417e9b154_11 (e : Evidence) :
    review check_67c417e9b154_11 e = .met ↔ coordinated check_67c417e9b154_11 e :=
  coordinated_iff check_67c417e9b154_11 e
example : tests check_67c417e9b154_11 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
