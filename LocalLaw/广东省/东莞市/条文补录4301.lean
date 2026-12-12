import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第四十六条（节选）　市人民政府及有关部门应当按照各自职责，为市场主体发展对外贸易，参与境外投资活动提供下列服务：（一）搭建对外贸易、境外投资交流平台；（二）提供出口、投资国家和地区相关政策法规以及国际惯例的信息；（三）通报有关国家和地区影响国际贸易投资的重大风险信息，并提供应对指导；（四）组织对外贸易、境外投资、贸易摩擦应对、知识产权保护等方面的培训；（五）与对外贸易、境外投资相关的其他服务。
逐项履行核对
-/
def check_1b25e04c884f_46 : Rule := ⟨.duty, "市人民政府及有关部门应当按照各自职责，为市场主体发展对外贸易，参与境外投资活动提供下列服务：", ["搭建对外贸易、境外投资交流平台", "提供出口、投资国家和地区相关政策法规以及国际惯例的信息", "通报有关国家和地区影响国际贸易投资的重大风险信息，并提供应对指导", "组织对外贸易、境外投资、贸易摩擦应对、知识产权保护等方面的培训", "与对外贸易、境外投资相关的其他服务"]⟩
theorem rule_1b25e04c884f_46 (e : Evidence) (k : Nat) (s : String) (h : check_1b25e04c884f_46.items[k]? = some s) :
    (review check_1b25e04c884f_46 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1b25e04c884f_46 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1b25e04c884f_46 e k s h, applicable check_1b25e04c884f_46 e k s h⟩
example : probes check_1b25e04c884f_46 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第二十一条（节选）　业主委员会委员应当从具备下列条件的业主中选举产生：（一）具有完全民事行为能力；（二）遵纪守法，热心公益事业，责任心强，具有较强的公信力和组织能力；（三）遵守管理规约，无损害公共利益的行为；（四）本人及其近亲属未在为本物业管理区域提供物业服务的企业及其下属单位任职。
逐项履行核对
-/
def check_0c0536d35958_21 : Rule := ⟨.duty, "业主委员会委员应当从具备下列条件的业主中选举产生：", ["具有完全民事行为能力", "遵纪守法，热心公益事业，责任心强，具有较强的公信力和组织能力", "遵守管理规约，无损害公共利益的行为", "本人及其近亲属未在为本物业管理区域提供物业服务的企业及其下属单位任职"]⟩
theorem rule_0c0536d35958_21 (e : Evidence) (k : Nat) (s : String) (h : check_0c0536d35958_21.items[k]? = some s) :
    (review check_0c0536d35958_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0c0536d35958_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0c0536d35958_21 e k s h, applicable check_0c0536d35958_21 e k s h⟩
example : probes check_0c0536d35958_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
