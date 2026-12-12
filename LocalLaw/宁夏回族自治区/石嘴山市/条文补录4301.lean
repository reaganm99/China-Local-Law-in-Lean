import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第十九条（节选）　业主享有下列权利：（一）要求物业服务人按照物业服务合同的约定提供服务；（二）提议召开业主大会，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使表决权；（五）选举业主委员会委员，并享有被选举权；（六）监督业主大会筹备组、业主委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对共用部位、共用设施设备和相关场地使用享有知情权、监督权和收益权；（九）监督专项维修资金和共有资金的管理和使用；（十）法律法规规定的其他权利。
逐项权利核对
-/
def check_e18d872fbe8c_19 : Rule := ⟨.right, "业主享有下列权利：", ["要求物业服务人按照物业服务合同的约定提供服务", "提议召开业主大会，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使表决权", "选举业主委员会委员，并享有被选举权", "监督业主大会筹备组、业主委员会的工作", "监督物业服务人履行物业服务合同", "对共用部位、共用设施设备和相关场地使用享有知情权、监督权和收益权", "监督专项维修资金和共有资金的管理和使用", "法律法规规定的其他权利"]⟩
theorem rule_e18d872fbe8c_19 (e : Evidence) (k : Nat) (s : String) (h : check_e18d872fbe8c_19.items[k]? = some s) :
    (review check_e18d872fbe8c_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e18d872fbe8c_19 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_e18d872fbe8c_19 e k s h, applicable check_e18d872fbe8c_19 e k s h⟩
example : probes check_e18d872fbe8c_19 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第四十条（节选）　物业服务人应当建立、保存下列档案和资料：（一）小区共有部分经营管理档案；（二）小区监控系统、电梯、水泵、有限空间等共用部位、共用设施设备档案及其管理、运行、维修、养护记录；（三）水箱清洗记录及水箱水质检测报告等；（四）住宅装饰装修管理资料；（五）业主名册；（六）签订的供水、供电、垃圾清运等书面协议；（七）物业服务活动中形成的与业主利益相关的其他资料。
逐项履行核对
-/
def check_e18d872fbe8c_40 : Rule := ⟨.duty, "物业服务人应当建立、保存下列档案和资料：", ["小区共有部分经营管理档案", "小区监控系统、电梯、水泵、有限空间等共用部位、共用设施设备档案及其管理、运行、维修、养护记录", "水箱清洗记录及水箱水质检测报告等", "住宅装饰装修管理资料", "业主名册", "签订的供水、供电、垃圾清运等书面协议", "物业服务活动中形成的与业主利益相关的其他资料"]⟩
theorem rule_e18d872fbe8c_40 (e : Evidence) (k : Nat) (s : String) (h : check_e18d872fbe8c_40.items[k]? = some s) :
    (review check_e18d872fbe8c_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e18d872fbe8c_40 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e18d872fbe8c_40 e k s h, applicable check_e18d872fbe8c_40 e k s h⟩
example : probes check_e18d872fbe8c_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
