import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第二十二条（节选）　任何组织或者个人不得对民营经济组织实施下列行为：（一）强制或者变相强制参加考核、评比、评优、达标等活动；（二）强制或者变相强制购买指定产品或者接受指定服务；（三）越权收费、超标准收费、自立项目收费、对同一收费项目在法定期限内重复收费；（四）实施没有法律、法规依据的监督检查；（五）其他侵害民营经济组织合法权益的行为。
逐项禁令核对
-/
def check_031a5ec38e46_22 : Rule := ⟨.prohibition, "任何组织或者个人不得对民营经济组织实施下列行为：", ["强制或者变相强制参加考核、评比、评优、达标等活动", "强制或者变相强制购买指定产品或者接受指定服务", "越权收费、超标准收费、自立项目收费、对同一收费项目在法定期限内重复收费", "实施没有法律、法规依据的监督检查", "其他侵害民营经济组织合法权益的行为"]⟩
theorem rule_031a5ec38e46_22 (e : Evidence) (k : Nat) (s : String) (h : check_031a5ec38e46_22.items[k]? = some s) :
    (review check_031a5ec38e46_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_031a5ec38e46_22 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_031a5ec38e46_22 e k s h, applicable check_031a5ec38e46_22 e k s h⟩
example : probes check_031a5ec38e46_22 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第二十九条（节选）　煤炭、石油、天然气开发单位应当加强对作业区域地质环境的动态监测，采取下列措施防止发生地面沉降、塌陷、开裂等地质灾害：（一）对勘探、开采遗留的探槽、探井、钻孔、巷道等进行安全封闭或者回填；（二）对露天采场、排土场的边坡和其他危岩体进行削坡、整修并实施防灾处理；（三）法律、法规规定的其他措施。
逐项履行核对
-/
def check_acf0f3999ed2_29 : Rule := ⟨.duty, "煤炭、石油、天然气开发单位应当加强对作业区域地质环境的动态监测，采取下列措施防止发生地面沉降、塌陷、开裂等地质灾害：", ["对勘探、开采遗留的探槽、探井、钻孔、巷道等进行安全封闭或者回填", "对露天采场、排土场的边坡和其他危岩体进行削坡、整修并实施防灾处理", "法律、法规规定的其他措施"]⟩
theorem rule_acf0f3999ed2_29 (e : Evidence) (k : Nat) (s : String) (h : check_acf0f3999ed2_29.items[k]? = some s) :
    (review check_acf0f3999ed2_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_acf0f3999ed2_29 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_acf0f3999ed2_29 e k s h, applicable check_acf0f3999ed2_29 e k s h⟩
example : probes check_acf0f3999ed2_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
