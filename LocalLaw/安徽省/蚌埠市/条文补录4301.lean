import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第十一条（节选）　业主在物业管理活动中享有下列权利：（一）提议召开业主大会会议，参加业主大会会议，提出制定和修改管理规约、业主大会议事规则的建议；（二）向业主委员会和物业服务企业提出建议或者质询；（三）选举业主委员会成员，并享有被选举权；（四）依法使用物业共用部位、共用设施设备，监督专项维修资金、业主共有部分经营收益的管理和使用；（五）要求其他业主、物业使用人停止违反共同利益的行为；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_95f0f617c283_11 : Rule := ⟨.right, "业主在物业管理活动中享有下列权利：", ["提议召开业主大会会议，参加业主大会会议，提出制定和修改管理规约、业主大会议事规则的建议", "向业主委员会和物业服务企业提出建议或者质询", "选举业主委员会成员，并享有被选举权", "依法使用物业共用部位、共用设施设备，监督专项维修资金、业主共有部分经营收益的管理和使用", "要求其他业主、物业使用人停止违反共同利益的行为", "法律、法规规定的其他权利"]⟩
theorem rule_95f0f617c283_11 (e : Evidence) (k : Nat) (s : String) (h : check_95f0f617c283_11.items[k]? = some s) :
    (review check_95f0f617c283_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_95f0f617c283_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_95f0f617c283_11 e k s h, applicable check_95f0f617c283_11 e k s h⟩
example : probes check_95f0f617c283_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第十三条（节选）　公共资源交易竞争主体和其他利害关系人不得有下列扰乱公共资源交易秩序的行为：（一）捏造事实或者伪造、变造、盗用资格、资质、印章、材料等进行虚假投诉；（二）投诉事项经查失实后仍恶意缠诉；（三）对投诉调查拒不配合或者提供虚假材料；（四）以投诉为名非法获取单位或者个人利益；（五）其他扰乱公共资源交易秩序的行为。
逐项禁令核对
-/
def check_394f4cc1c28f_13 : Rule := ⟨.prohibition, "公共资源交易竞争主体和其他利害关系人不得有下列扰乱公共资源交易秩序的行为：", ["捏造事实或者伪造、变造、盗用资格、资质、印章、材料等进行虚假投诉", "投诉事项经查失实后仍恶意缠诉", "对投诉调查拒不配合或者提供虚假材料", "以投诉为名非法获取单位或者个人利益", "其他扰乱公共资源交易秩序的行为"]⟩
theorem rule_394f4cc1c28f_13 (e : Evidence) (k : Nat) (s : String) (h : check_394f4cc1c28f_13.items[k]? = some s) :
    (review check_394f4cc1c28f_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_394f4cc1c28f_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_394f4cc1c28f_13 e k s h, applicable check_394f4cc1c28f_13 e k s h⟩
example : probes check_394f4cc1c28f_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第十一条（节选）　个人养犬应当符合下列条件:（一）具有完全民事行为能力；（二）具有固定住所；（三）取得合法有效的犬只免疫证。
逐项履行核对
-/
def check_43cdc5e12ee2_11 : Rule := ⟨.duty, "个人养犬应当符合下列条件:", ["具有完全民事行为能力", "具有固定住所", "取得合法有效的犬只免疫证"]⟩
theorem rule_43cdc5e12ee2_11 (e : Evidence) (k : Nat) (s : String) (h : check_43cdc5e12ee2_11.items[k]? = some s) :
    (review check_43cdc5e12ee2_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_43cdc5e12ee2_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_43cdc5e12ee2_11 e k s h, applicable check_43cdc5e12ee2_11 e k s h⟩
example : probes check_43cdc5e12ee2_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
