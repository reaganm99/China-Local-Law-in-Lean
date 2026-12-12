import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第十三条（节选）　在乡村公路及其公路用地、公路保护用地范围内禁止下列行为：（一）将乡村公路作为检验车辆制动性的试车场地；（二）进行集市贸易、摆摊设点;（三）堆放物料、倾倒垃圾、撒漏砂石、设置障碍;（四）挖沟引水、漫路灌溉、种植作物、放养牲畜；（五）采石取土、采空作业、焚烧物品、堵塞边沟或者利用边沟排放污物;（六）破坏护栏、扶手等附属设施，移动、涂改公路标志；（七）擅自设置公路标志以外的其他标志;（八）其他损坏、破坏、污染、非法占用或者非法利用乡村公路及其公路用地、公路保护用地、公路附属设施，以及影响公路完好、安全、畅通的行为。
逐项禁令核对
-/
def check_193bcf9ccfb6_13 : Rule := ⟨.prohibition, "在乡村公路及其公路用地、公路保护用地范围内禁止下列行为：", ["将乡村公路作为检验车辆制动性的试车场地", "进行集市贸易、摆摊设点", "堆放物料、倾倒垃圾、撒漏砂石、设置障碍", "挖沟引水、漫路灌溉、种植作物、放养牲畜", "采石取土、采空作业、焚烧物品、堵塞边沟或者利用边沟排放污物", "破坏护栏、扶手等附属设施，移动、涂改公路标志", "擅自设置公路标志以外的其他标志", "其他损坏、破坏、污染、非法占用或者非法利用乡村公路及其公路用地、公路保护用地、公路附属设施，以及影响公路完好、安全、畅通的行为"]⟩
theorem rule_193bcf9ccfb6_13 (e : Evidence) (k : Nat) (s : String) (h : check_193bcf9ccfb6_13.items[k]? = some s) :
    (review check_193bcf9ccfb6_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_193bcf9ccfb6_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_193bcf9ccfb6_13 e k s h, applicable check_193bcf9ccfb6_13 e k s h⟩
example : probes check_193bcf9ccfb6_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
