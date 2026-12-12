import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第二十条（节选）　热源单位或者供热单位不得实施下列行为:（一）擅自转让、出租供热经营项目;（二）擅自转让、移交、接管供热设施、供热区域；（三）擅自停业、歇业、弃管；（四）采暖供热期间未安全、稳定、连续、保质保量供热；（五）违反法律、法规规定的其他行为。
逐项禁令核对
-/
def check_16409ff17925_20 : Rule := ⟨.prohibition, "热源单位或者供热单位不得实施下列行为:", ["擅自转让、出租供热经营项目", "擅自转让、移交、接管供热设施、供热区域", "擅自停业、歇业、弃管", "采暖供热期间未安全、稳定、连续、保质保量供热", "违反法律、法规规定的其他行为"]⟩
theorem rule_16409ff17925_20 (e : Evidence) (k : Nat) (s : String) (h : check_16409ff17925_20.items[k]? = some s) :
    (review check_16409ff17925_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_16409ff17925_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_16409ff17925_20 e k s h, applicable check_16409ff17925_20 e k s h⟩
example : probes check_16409ff17925_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第二十一条（节选）　热用户不得有下列行为:（一）擅自改装、拆除、迁移、连接供热设施；（二）排放和取用供热设施内的循环水；（三）阻碍供热经营企业对公共供热设施进行管理维护；（四）其他损害公共供热设施或影响其他热用户供热效果的行为。
逐项禁令核对
-/
def check_16409ff17925_21 : Rule := ⟨.prohibition, "热用户不得有下列行为:", ["擅自改装、拆除、迁移、连接供热设施", "排放和取用供热设施内的循环水", "阻碍供热经营企业对公共供热设施进行管理维护", "其他损害公共供热设施或影响其他热用户供热效果的行为"]⟩
theorem rule_16409ff17925_21 (e : Evidence) (k : Nat) (s : String) (h : check_16409ff17925_21.items[k]? = some s) :
    (review check_16409ff17925_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_16409ff17925_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_16409ff17925_21 e k s h, applicable check_16409ff17925_21 e k s h⟩
example : probes check_16409ff17925_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第十六条（节选）　业主在物业管理活动中，依法享有下列权利：（一）按照物业服务合同的约定，接受物业服务人提供的服务；（二）提议召开业主大会会议，并就物业管理有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员和候补成员，并享有被选举权；（六）监督业主委员会或者物业管理委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对共有部分的使用、经营等情况享有知情权、监督权；（九）监督维修资金的管理和使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_b1a783e046e3_16 : Rule := ⟨.right, "业主在物业管理活动中，依法享有下列权利：", ["按照物业服务合同的约定，接受物业服务人提供的服务", "提议召开业主大会会议，并就物业管理有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员和候补成员，并享有被选举权", "监督业主委员会或者物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对共有部分的使用、经营等情况享有知情权、监督权", "监督维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_b1a783e046e3_16 (e : Evidence) (k : Nat) (s : String) (h : check_b1a783e046e3_16.items[k]? = some s) :
    (review check_b1a783e046e3_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b1a783e046e3_16 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b1a783e046e3_16 e k s h, applicable check_b1a783e046e3_16 e k s h⟩
example : probes check_b1a783e046e3_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第二十三条（节选）　饮用水水源所在地县级人民政府应当对饮用水水源采取下列保护措施：（一）在湖库型饮用水水源一级保护区边界逐步建设围栏、围网，或者种植生态防护林等；（二）在河道型饮用水水源取水口50米范围边界建设围栏、围网等；（三）在地下饮用水水源井口建设围栏、围网等；（四）在容易造成污染的其他饮用水水源一级保护区边界设置隔离设施等保护措施。
逐项履行核对
-/
def check_c65d18a93cf7_23 : Rule := ⟨.duty, "饮用水水源所在地县级人民政府应当对饮用水水源采取下列保护措施：", ["在湖库型饮用水水源一级保护区边界逐步建设围栏、围网，或者种植生态防护林等", "在河道型饮用水水源取水口50米范围边界建设围栏、围网等", "在地下饮用水水源井口建设围栏、围网等", "在容易造成污染的其他饮用水水源一级保护区边界设置隔离设施等保护措施"]⟩
theorem rule_c65d18a93cf7_23 (e : Evidence) (k : Nat) (s : String) (h : check_c65d18a93cf7_23.items[k]? = some s) :
    (review check_c65d18a93cf7_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c65d18a93cf7_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c65d18a93cf7_23 e k s h, applicable check_c65d18a93cf7_23 e k s h⟩
example : probes check_c65d18a93cf7_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
