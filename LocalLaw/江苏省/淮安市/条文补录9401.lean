import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第二十六条（节选）　市人民代表大会修改、废止其制定的地方性法规，改变或者撤销常务委员会制定的地方性法规，依照本章有关规定执行。
按明文援引核对办理
-/
def check_979ba8366144_26 : Rule :=
  ⟨"市人民代表大会修改、废止其制定的地方性法规，改变或者撤销常务委员会制定的地方性法规，", "依照", "本章有关规定", "执行", .direct⟩
theorem rule_979ba8366144_26 (e : Evidence) :
    review check_979ba8366144_26 e = success check_979ba8366144_26.mode ↔
    e.scope check_979ba8366144_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_979ba8366144_26.authority = .yes ∧ e.version check_979ba8366144_26.authority = .yes ∧
    route check_979ba8366144_26 e = .yes ∧ e.performed check_979ba8366144_26.act = .yes ∧
    e.conformity check_979ba8366144_26.authority check_979ba8366144_26.act = .yes :=
  success_iff check_979ba8366144_26 e
example : tests check_979ba8366144_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第四十六条（节选）　本条例规定的行政许可事项实行集中审批的，由集中审批部门依照本条例规定执行。
按明文援引核对办理
-/
def check_519bd1f33e7f_46 : Rule :=
  ⟨"本条例规定的行政许可事项实行集中审批的，由集中审批部门", "依照", "本条例规定", "执行", .direct⟩
theorem rule_519bd1f33e7f_46 (e : Evidence) :
    review check_519bd1f33e7f_46 e = success check_519bd1f33e7f_46.mode ↔
    e.scope check_519bd1f33e7f_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_519bd1f33e7f_46.authority = .yes ∧ e.version check_519bd1f33e7f_46.authority = .yes ∧
    route check_519bd1f33e7f_46 e = .yes ∧ e.performed check_519bd1f33e7f_46.act = .yes ∧
    e.conformity check_519bd1f33e7f_46.authority check_519bd1f33e7f_46.act = .yes :=
  success_iff check_519bd1f33e7f_46 e
example : tests check_519bd1f33e7f_46 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
