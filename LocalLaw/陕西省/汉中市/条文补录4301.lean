import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第十三条（节选）　业主依法享有下列权利：（一）参加业主大会会议，发表意见，行使投票权；（二）选举业主委员会，并享有被选举权；（三）监督业主委员会或者物业管理委员会的工作和物业服务人履行物业服务合同；（四）对共有部分、共用设施设备和业主共有资金使用管理的知情权、决定权和监督权；（五）就制订或者修改管理规约、业主大会议事规则、物业服务合同及其他物业服务事项提出意见和建议；（六）法律法规规定的其他权利。
逐项权利核对
-/
def check_6e1c84881818_13 : Rule := ⟨.right, "业主依法享有下列权利：", ["参加业主大会会议，发表意见，行使投票权", "选举业主委员会，并享有被选举权", "监督业主委员会或者物业管理委员会的工作和物业服务人履行物业服务合同", "对共有部分、共用设施设备和业主共有资金使用管理的知情权、决定权和监督权", "就制订或者修改管理规约、业主大会议事规则、物业服务合同及其他物业服务事项提出意见和建议", "法律法规规定的其他权利"]⟩
theorem rule_6e1c84881818_13 (e : Evidence) (k : Nat) (s : String) (h : check_6e1c84881818_13.items[k]? = some s) :
    (review check_6e1c84881818_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6e1c84881818_13 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_6e1c84881818_13 e k s h, applicable check_6e1c84881818_13 e k s h⟩
example : probes check_6e1c84881818_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第七条（节选）　任何单位和个人不得对电动车实施下列行为：（一）改装或者改动电动机，使其超过原车出厂设置的额定功率；（二）改装或者拆除限速装置、脚踏骑行设备；（三）拆除车速提示音装置；（四）加装蓄电池或者更换不符合原车出厂设置额定电压的蓄电池；（五）擅自加装车箱、棚架等影响行驶安全的装置；（六）其他影响通行安全的拼装、改装行为。
逐项禁令核对
-/
def check_9a52990f049d_7 : Rule := ⟨.prohibition, "任何单位和个人不得对电动车实施下列行为：", ["改装或者改动电动机，使其超过原车出厂设置的额定功率", "改装或者拆除限速装置、脚踏骑行设备", "拆除车速提示音装置", "加装蓄电池或者更换不符合原车出厂设置额定电压的蓄电池", "擅自加装车箱、棚架等影响行驶安全的装置", "其他影响通行安全的拼装、改装行为"]⟩
theorem rule_9a52990f049d_7 (e : Evidence) (k : Nat) (s : String) (h : check_9a52990f049d_7.items[k]? = some s) :
    (review check_9a52990f049d_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9a52990f049d_7 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_9a52990f049d_7 e k s h, applicable check_9a52990f049d_7 e k s h⟩
example : probes check_9a52990f049d_7 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
