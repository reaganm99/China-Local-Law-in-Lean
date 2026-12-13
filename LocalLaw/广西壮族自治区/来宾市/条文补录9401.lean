import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第三十四条（节选）　本市行政区域内在其他固定场所经营活禽的自然人、法人或者非法人组织，参照本条例第三章第二十一条、第二十四条的有关规定执行。
按参照援引核对办理
-/
def check_114f15131365_34 : Rule :=
  ⟨"本市行政区域内在其他固定场所经营活禽的自然人、法人或者非法人组织，", "参照", "本条例第三章第二十一条、第二十四条的有关规定", "执行", .analogous⟩
theorem rule_114f15131365_34 (e : Evidence) :
    review check_114f15131365_34 e = success check_114f15131365_34.mode ↔
    e.scope check_114f15131365_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_114f15131365_34.authority = .yes ∧ e.version check_114f15131365_34.authority = .yes ∧
    route check_114f15131365_34 e = .yes ∧ e.performed check_114f15131365_34.act = .yes ∧
    e.conformity check_114f15131365_34.authority check_114f15131365_34.act = .yes :=
  success_iff check_114f15131365_34 e
example : tests check_114f15131365_34 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
