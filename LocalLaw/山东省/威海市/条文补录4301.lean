import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第二十四条（节选）　瓶装气体使用人应当遵守下列用气规定:（一）选择使用合法的销售单位提供的气瓶；（二）选择使用合格的减压装置和连接管，并按照要求进行更换；（三）使用前检查瓶体、瓶阀、减压装置和连接管是否完好；（四）使用后及时关闭瓶阀，将气瓶放置在安全位置；（五）遵守安全用气的其他规定。
逐项履行核对
-/
def check_1dd54055c470_24 : Rule := ⟨.duty, "瓶装气体使用人应当遵守下列用气规定:", ["选择使用合法的销售单位提供的气瓶", "选择使用合格的减压装置和连接管，并按照要求进行更换", "使用前检查瓶体、瓶阀、减压装置和连接管是否完好", "使用后及时关闭瓶阀，将气瓶放置在安全位置", "遵守安全用气的其他规定"]⟩
theorem rule_1dd54055c470_24 (e : Evidence) (k : Nat) (s : String) (h : check_1dd54055c470_24.items[k]? = some s) :
    (review check_1dd54055c470_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1dd54055c470_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1dd54055c470_24 e k s h, applicable check_1dd54055c470_24 e k s h⟩
example : probes check_1dd54055c470_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
