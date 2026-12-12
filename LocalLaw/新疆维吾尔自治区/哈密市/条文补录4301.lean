import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第八条（节选）　乡镇人民政府和街道办事处履行下列职责：（一）组织实施辖区内居家养老服务工作；（二）指导村（居）民委员会开展居家养老服务工作；（三）协助有关部门做好居家养老服务监督管理工作；（四）引导和支持企业事业单位、社会组织以及个人参与居家养老服务工作;（五）完善居家养老服务设施，统筹资源，提供便捷居家养老服务；（六）其他应当依法履行的职责。
逐项分工核对
-/
def check_794d13e6434f_8 : Rule := ⟨.responsibility, "乡镇人民政府和街道办事处履行下列职责：", ["组织实施辖区内居家养老服务工作", "指导村（居）民委员会开展居家养老服务工作", "协助有关部门做好居家养老服务监督管理工作", "引导和支持企业事业单位、社会组织以及个人参与居家养老服务工作", "完善居家养老服务设施，统筹资源，提供便捷居家养老服务", "其他应当依法履行的职责"]⟩
theorem rule_794d13e6434f_8 (e : Evidence) (k : Nat) (s : String) (h : check_794d13e6434f_8.items[k]? = some s) :
    (review check_794d13e6434f_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_794d13e6434f_8 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_794d13e6434f_8 e k s h, applicable check_794d13e6434f_8 e k s h⟩
example : probes check_794d13e6434f_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第十二条（节选）　公民应当维护公共秩序，自觉实施下列行为：（一）着装整洁得体，言行举止文明；（二）等候服务遵守秩序，依次排队；（三）开展广场舞、室外唱歌等文体活动时，合理使用场地及设施设备，不得影响他人工作、生活；（四）不得从建（构）筑物、车辆内向外抛洒物品；（五）爱护、合理使用公共设施。
逐项履行核对
-/
def check_6dfdd79723ff_12 : Rule := ⟨.duty, "公民应当维护公共秩序，自觉实施下列行为：", ["着装整洁得体，言行举止文明", "等候服务遵守秩序，依次排队", "开展广场舞、室外唱歌等文体活动时，合理使用场地及设施设备，不得影响他人工作、生活", "不得从建（构）筑物、车辆内向外抛洒物品", "爱护、合理使用公共设施"]⟩
theorem rule_6dfdd79723ff_12 (e : Evidence) (k : Nat) (s : String) (h : check_6dfdd79723ff_12.items[k]? = some s) :
    (review check_6dfdd79723ff_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6dfdd79723ff_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6dfdd79723ff_12 e k s h, applicable check_6dfdd79723ff_12 e k s h⟩
example : probes check_6dfdd79723ff_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
