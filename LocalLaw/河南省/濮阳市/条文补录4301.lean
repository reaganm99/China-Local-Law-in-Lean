import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第二十七条（节选）　公共资源交易平台运行服务机构及其工作人员不得有下列行为:（一）行使任何审批、核准、备案等行政监督管理职能；（二）违法从事或者强制指定竞争性交易、拍卖、工程造价等中介服务；（三）强制公共资源交易目录之外的项目进入平台交易；（四）非法扣押企业和人员的相关证照资料；（五）通过设置注册登记、设立分支机构、资质验证、投标（竞买）许可、强制担保等限制性条件阻碍或者排斥其他地区竞争主体或者中介机构进入本地区公共资源交易市场；（六）违法要求企业法定代表人到场办理相关手续；（七）其他违反法律、法规规定的行为。
逐项禁令核对
-/
def check_93f837e9c1b0_27 : Rule := ⟨.prohibition, "公共资源交易平台运行服务机构及其工作人员不得有下列行为:", ["行使任何审批、核准、备案等行政监督管理职能", "违法从事或者强制指定竞争性交易、拍卖、工程造价等中介服务", "强制公共资源交易目录之外的项目进入平台交易", "非法扣押企业和人员的相关证照资料", "通过设置注册登记、设立分支机构、资质验证、投标（竞买）许可、强制担保等限制性条件阻碍或者排斥其他地区竞争主体或者中介机构进入本地区公共资源交易市场", "违法要求企业法定代表人到场办理相关手续", "其他违反法律、法规规定的行为"]⟩
theorem rule_93f837e9c1b0_27 (e : Evidence) (k : Nat) (s : String) (h : check_93f837e9c1b0_27.items[k]? = some s) :
    (review check_93f837e9c1b0_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_93f837e9c1b0_27 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_93f837e9c1b0_27 e k s h, applicable check_93f837e9c1b0_27 e k s h⟩
example : probes check_93f837e9c1b0_27 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第二十八条（节选）　用水户享有下列权利：（一）安全、连续使用符合国家标准的水；（二）对水表计量有异议的，向供水单位提出进行水表复核和校验；（三）查询用水业务办理、用水量、水质、水价和水费信息；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_076c07539ec0_28 : Rule := ⟨.right, "用水户享有下列权利：", ["安全、连续使用符合国家标准的水", "对水表计量有异议的，向供水单位提出进行水表复核和校验", "查询用水业务办理、用水量、水质、水价和水费信息", "法律、法规规定的其他权利"]⟩
theorem rule_076c07539ec0_28 (e : Evidence) (k : Nat) (s : String) (h : check_076c07539ec0_28.items[k]? = some s) :
    (review check_076c07539ec0_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_076c07539ec0_28 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_076c07539ec0_28 e k s h, applicable check_076c07539ec0_28 e k s h⟩
example : probes check_076c07539ec0_28 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
