import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第七条（节选）　城市新区开发和旧城改造的市政工程设施建设应当与主体工程同时设计、同时施工、同时验收、同时交付使用。
配套多阶段核对
-/
def check_935e61382b9c_7 : Rule := ⟨"城市新区开发和旧城改造的市政工程设施建设", "主体工程", .design, [.construct, .inspect, .deliverAndUse]⟩
theorem rule_935e61382b9c_7 (e : Evidence) :
    review check_935e61382b9c_7 e = .met ↔ coordinated check_935e61382b9c_7 e :=
  coordinated_iff check_935e61382b9c_7 e
example : tests check_935e61382b9c_7 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第七条（节选）　新建、改建、扩建建设项目的节水设施应当与主体工程同时设计、同时施工、同时投入使用。
配套多阶段核对
-/
def check_70c5c3eef338_7 : Rule := ⟨"新建、改建、扩建建设项目的节水设施", "主体工程", .design, [.construct, .use]⟩
theorem rule_70c5c3eef338_7 (e : Evidence) :
    review check_70c5c3eef338_7 e = .met ↔ coordinated check_70c5c3eef338_7 e :=
  coordinated_iff check_70c5c3eef338_7 e
example : tests check_70c5c3eef338_7 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
