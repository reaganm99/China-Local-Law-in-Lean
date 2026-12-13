import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第三十七条（节选）　出租汽车驾驶员在一个记分周期内记分达到规定分值的，出租汽车经营者应当暂停其上岗营运并按照规定对其进行培训教育。
按明文援引核对办理
-/
def check_b15b544c0e05_37 : Rule :=
  ⟨"出租汽车驾驶员在一个记分周期内记分达到规定分值的，出租汽车经营者应当暂停其上岗营运并", "按照", "规定", "对其进行培训教育", .direct⟩
theorem rule_b15b544c0e05_37 (e : Evidence) :
    review check_b15b544c0e05_37 e = success check_b15b544c0e05_37.mode ↔
    e.scope check_b15b544c0e05_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b15b544c0e05_37.authority = .yes ∧ e.version check_b15b544c0e05_37.authority = .yes ∧
    route check_b15b544c0e05_37 e = .yes ∧ e.performed check_b15b544c0e05_37.act = .yes ∧
    e.conformity check_b15b544c0e05_37.authority check_b15b544c0e05_37.act = .yes :=
  success_iff check_b15b544c0e05_37 e
example : tests check_b15b544c0e05_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
