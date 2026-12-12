import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第八条（节选）　业主在物业管理活动中，享有下列权利：（一）提议召开并参加业主大会会议，提出制定和修改业主公约或者管理规约、业主大会议事规则的建议；（二）选举业主委员会成员，并享有选举权和被选举权；（三）监督业主委员会的工作，监督物业服务人履行物业服务合同；（四）对物业共用部位、共用设施设备和相关场地的使用、收益情况享有知情权、参与决定权和监督权；（五）向业主委员会和物业服务人提出建议；（六）劝阻其他业主、物业使用人损害共同利益的行为；（七）参与共同决定专项维修资金的管理和使用；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_4a578a5cf8b0_8 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["提议召开并参加业主大会会议，提出制定和修改业主公约或者管理规约、业主大会议事规则的建议", "选举业主委员会成员，并享有选举权和被选举权", "监督业主委员会的工作，监督物业服务人履行物业服务合同", "对物业共用部位、共用设施设备和相关场地的使用、收益情况享有知情权、参与决定权和监督权", "向业主委员会和物业服务人提出建议", "劝阻其他业主、物业使用人损害共同利益的行为", "参与共同决定专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_4a578a5cf8b0_8 (e : Evidence) (k : Nat) (s : String) (h : check_4a578a5cf8b0_8.items[k]? = some s) :
    (review check_4a578a5cf8b0_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a578a5cf8b0_8 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_4a578a5cf8b0_8 e k s h, applicable check_4a578a5cf8b0_8 e k s h⟩
example : probes check_4a578a5cf8b0_8 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第九条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守业主公约或者管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照有关规定交纳专项维修资金；（五）遵守国家和省有关房屋装饰装修的规定；（六）按时交纳物业服务费；（七）法律、法规规定的其他义务。
逐项分工核对
-/
def check_4a578a5cf8b0_9 : Rule := ⟨.responsibility, "业主在物业管理活动中，履行下列义务：", ["遵守业主公约或者管理规约、业主大会议事规则", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照有关规定交纳专项维修资金", "遵守国家和省有关房屋装饰装修的规定", "按时交纳物业服务费", "法律、法规规定的其他义务"]⟩
theorem rule_4a578a5cf8b0_9 (e : Evidence) (k : Nat) (s : String) (h : check_4a578a5cf8b0_9.items[k]? = some s) :
    (review check_4a578a5cf8b0_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a578a5cf8b0_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_4a578a5cf8b0_9 e k s h, applicable check_4a578a5cf8b0_9 e k s h⟩
example : probes check_4a578a5cf8b0_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第十二条（节选）　业主大会履行下列职责：（一）制定和修改业主公约或者管理规约、业主大会议事规则、业主大会会议表决规则；（二）选举、罢免或者更换业主委员会成员；（三）确定物业管理方式，选聘和解聘物业服务人；（四）确定物业服务内容、标准以及物业服务收费方案；（五）听取和审查业主委员会工作报告、收支预算决算报告;（六）筹集、使用专项维修资金；（七）改建、重建建（构）筑物及其附属设施；（八）改变共有部分的用途或者利用共有部分从事经营活动；（九）决定业主大会、业主委员会工作经费的筹集、管理和使用，决定业主委员会成员补贴的来源、支付标准；（十）改变或者撤销业主委员会不适当的决定；（十一）决定有关业主共有和共同管理权利的其他重大事项。
逐项分工核对
-/
def check_4a578a5cf8b0_12 : Rule := ⟨.responsibility, "业主大会履行下列职责：", ["制定和修改业主公约或者管理规约、业主大会议事规则、业主大会会议表决规则", "选举、罢免或者更换业主委员会成员", "确定物业管理方式，选聘和解聘物业服务人", "确定物业服务内容、标准以及物业服务收费方案", "听取和审查业主委员会工作报告、收支预算决算报告", "筹集、使用专项维修资金", "改建、重建建（构）筑物及其附属设施", "改变共有部分的用途或者利用共有部分从事经营活动", "决定业主大会、业主委员会工作经费的筹集、管理和使用，决定业主委员会成员补贴的来源、支付标准", "改变或者撤销业主委员会不适当的决定", "决定有关业主共有和共同管理权利的其他重大事项"]⟩
theorem rule_4a578a5cf8b0_12 (e : Evidence) (k : Nat) (s : String) (h : check_4a578a5cf8b0_12.items[k]? = some s) :
    (review check_4a578a5cf8b0_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4a578a5cf8b0_12 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_4a578a5cf8b0_12 e k s h, applicable check_4a578a5cf8b0_12 e k s h⟩
example : probes check_4a578a5cf8b0_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
