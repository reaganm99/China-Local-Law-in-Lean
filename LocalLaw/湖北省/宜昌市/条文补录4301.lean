import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第三十五条（节选）　物业服务人不得在物业服务活动中有下列行为：（一）骗取、挪用或者侵占业主共有部分经营所得收益；（二）擅自改变业主共有部分用途；（三）非法获取或者违反国家有关规定向他人出售、提供业主个人信息；（四）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_e2d60c21cc54_35 : Rule := ⟨.prohibition, "物业服务人不得在物业服务活动中有下列行为：", ["骗取、挪用或者侵占业主共有部分经营所得收益", "擅自改变业主共有部分用途", "非法获取或者违反国家有关规定向他人出售、提供业主个人信息", "法律、法规禁止的其他行为"]⟩
theorem rule_e2d60c21cc54_35 (e : Evidence) (k : Nat) (s : String) (h : check_e2d60c21cc54_35.items[k]? = some s) :
    (review check_e2d60c21cc54_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e2d60c21cc54_35 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e2d60c21cc54_35 e k s h, applicable check_e2d60c21cc54_35 e k s h⟩
example : probes check_e2d60c21cc54_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第十四条（节选）　单位饲养犬只，应当具备下列条件:（一）能够独立承担法律责任；（二）有独立的场所、有专门的圈养设施、有专人负责管理；（三）有健全的养犬安全管理制度；（四）法律、法规规定的其他条件。
逐项履行核对
-/
def check_6274aa828133_14 : Rule := ⟨.duty, "单位饲养犬只，应当具备下列条件:", ["能够独立承担法律责任", "有独立的场所、有专门的圈养设施、有专人负责管理", "有健全的养犬安全管理制度", "法律、法规规定的其他条件"]⟩
theorem rule_6274aa828133_14 (e : Evidence) (k : Nat) (s : String) (h : check_6274aa828133_14.items[k]? = some s) :
    (review check_6274aa828133_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6274aa828133_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6274aa828133_14 e k s h, applicable check_6274aa828133_14 e k s h⟩
example : probes check_6274aa828133_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
