import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第三十二条（节选）　分期建设的住宅建设项目，配建的居民住宅小区幼儿园应当与首期建设项目同步规划、同步设计、同步施工、同步验收、同步交付使用。
配套多阶段核对
-/
def check_0262f14c67f1_32 : Rule := ⟨"分期建设的住宅建设项目，配建的居民住宅小区幼儿园", "首期建设项目", .plan, [.design, .construct, .inspect, .deliverAndUse]⟩
theorem rule_0262f14c67f1_32 (e : Evidence) :
    review check_0262f14c67f1_32 e = .met ↔ coordinated check_0262f14c67f1_32 e :=
  coordinated_iff check_0262f14c67f1_32 e
example : tests check_0262f14c67f1_32 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第十一条（节选）　海绵城市建设设施设备应当与建设项目主体工程同步设计、同步施工、同步交付使用。
配套多阶段核对
-/
def check_f0ec535b201b_11 : Rule := ⟨"海绵城市建设设施设备", "建设项目主体工程", .design, [.construct, .deliverAndUse]⟩
theorem rule_f0ec535b201b_11 (e : Evidence) :
    review check_f0ec535b201b_11 e = .met ↔ coordinated check_f0ec535b201b_11 e :=
  coordinated_iff check_f0ec535b201b_11 e
example : tests check_f0ec535b201b_11 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
