import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第二十五条（节选）　公共场所的经营管理单位，参照前款规定进行清扫保洁，防止扬尘污染。
按参照援引核对办理
-/
def check_0aa6eda68f80_25 : Rule :=
  ⟨"公共场所的经营管理单位，", "参照", "前款规定", "进行清扫保洁，防止扬尘污染", .analogous⟩
theorem rule_0aa6eda68f80_25 (e : Evidence) :
    review check_0aa6eda68f80_25 e = success check_0aa6eda68f80_25.mode ↔
    e.scope check_0aa6eda68f80_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0aa6eda68f80_25.authority = .yes ∧ e.version check_0aa6eda68f80_25.authority = .yes ∧
    route check_0aa6eda68f80_25 e = .yes ∧ e.performed check_0aa6eda68f80_25.act = .yes ∧
    e.conformity check_0aa6eda68f80_25.authority check_0aa6eda68f80_25.act = .yes :=
  success_iff check_0aa6eda68f80_25 e
example : tests check_0aa6eda68f80_25 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第四十条（节选）　岳阳经济技术开发区、南湖新区、屈原管理区依照本条例的规定执行。
按明文援引核对办理
-/
def check_32942594e3c1_40 : Rule :=
  ⟨"岳阳经济技术开发区、南湖新区、屈原管理区", "依照", "本条例的规定", "执行", .direct⟩
theorem rule_32942594e3c1_40 (e : Evidence) :
    review check_32942594e3c1_40 e = success check_32942594e3c1_40.mode ↔
    e.scope check_32942594e3c1_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_32942594e3c1_40.authority = .yes ∧ e.version check_32942594e3c1_40.authority = .yes ∧
    route check_32942594e3c1_40 e = .yes ∧ e.performed check_32942594e3c1_40.act = .yes ∧
    e.conformity check_32942594e3c1_40.authority check_32942594e3c1_40.act = .yes :=
  success_iff check_32942594e3c1_40 e
example : tests check_32942594e3c1_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
