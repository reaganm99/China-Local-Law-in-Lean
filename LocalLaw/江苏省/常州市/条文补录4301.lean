import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第二十九条（节选）　禁止下列损害城市绿化的行为：（一）在树木上刻划、钉钉或者擅自拴挂；（二）采花摘果、攀折树枝、窃取花草树木;（三）在树旁和绿地内倾倒垃圾、热水或者硬化树穴、树池；（四）在绿地内焚烧或者擅自取土、堆物；（五）擅自在绿地内种植或者放生、饲养、投喂动物；（六）擅自在绿地内停放车辆；（七）擅自在绿地内露营、烧烤、搭建；（八）擅自在绿地内举办展览、宣传、演出、影视剧拍摄、商业摄影活动；（九）损毁树木支架、栏杆、标识标牌、绿地内的座椅、垃圾箱、照明设施等绿化设施和公共设施；（十）在公园绿地非指定区域甩鞭、轮滑、放风筝等；（十一）其他损害城市绿化的行为。
逐项禁令核对
-/
def check_262b98132db9_29 : Rule := ⟨.prohibition, "禁止下列损害城市绿化的行为：", ["在树木上刻划、钉钉或者擅自拴挂", "采花摘果、攀折树枝、窃取花草树木", "在树旁和绿地内倾倒垃圾、热水或者硬化树穴、树池", "在绿地内焚烧或者擅自取土、堆物", "擅自在绿地内种植或者放生、饲养、投喂动物", "擅自在绿地内停放车辆", "擅自在绿地内露营、烧烤、搭建", "擅自在绿地内举办展览、宣传、演出、影视剧拍摄、商业摄影活动", "损毁树木支架、栏杆、标识标牌、绿地内的座椅、垃圾箱、照明设施等绿化设施和公共设施", "在公园绿地非指定区域甩鞭、轮滑、放风筝等", "其他损害城市绿化的行为"]⟩
theorem rule_262b98132db9_29 (e : Evidence) (k : Nat) (s : String) (h : check_262b98132db9_29.items[k]? = some s) :
    (review check_262b98132db9_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_262b98132db9_29 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_262b98132db9_29 e k s h, applicable check_262b98132db9_29 e k s h⟩
example : probes check_262b98132db9_29 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
