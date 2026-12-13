import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二十二条（节选）　设置大型户外广告，应当在征得旗县级以上人民政府城市市容和环境卫生主管部门同意后，按照有关规定办理审批手续。
按明文援引核对办理
-/
def check_a49dbf7bc2f6_22 : Rule :=
  ⟨"设置大型户外广告，应当在征得旗县级以上人民政府城市市容和环境卫生主管部门同意后，", "按照", "有关规定", "办理审批手续", .direct⟩
theorem rule_a49dbf7bc2f6_22 (e : Evidence) :
    review check_a49dbf7bc2f6_22 e = success check_a49dbf7bc2f6_22.mode ↔
    e.scope check_a49dbf7bc2f6_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a49dbf7bc2f6_22.authority = .yes ∧ e.version check_a49dbf7bc2f6_22.authority = .yes ∧
    route check_a49dbf7bc2f6_22 e = .yes ∧ e.performed check_a49dbf7bc2f6_22.act = .yes ∧
    e.conformity check_a49dbf7bc2f6_22.authority check_a49dbf7bc2f6_22.act = .yes :=
  success_iff check_a49dbf7bc2f6_22 e
example : tests check_a49dbf7bc2f6_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《通辽市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
原文节选
第二十三条（节选）　通辽经济技术开发区应对极端天气工作参照本条例关于旗县级人民政府的有关规定执行。
按参照援引核对办理
-/
def check_aaaf00b61ab1_23 : Rule :=
  ⟨"通辽经济技术开发区应对极端天气工作", "参照", "本条例关于旗县级人民政府的有关规定", "执行", .analogous⟩
theorem rule_aaaf00b61ab1_23 (e : Evidence) :
    review check_aaaf00b61ab1_23 e = success check_aaaf00b61ab1_23.mode ↔
    e.scope check_aaaf00b61ab1_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_aaaf00b61ab1_23.authority = .yes ∧ e.version check_aaaf00b61ab1_23.authority = .yes ∧
    route check_aaaf00b61ab1_23 e = .yes ∧ e.performed check_aaaf00b61ab1_23.act = .yes ∧
    e.conformity check_aaaf00b61ab1_23.authority check_aaaf00b61ab1_23.act = .yes :=
  success_iff check_aaaf00b61ab1_23 e
example : tests check_aaaf00b61ab1_23 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
