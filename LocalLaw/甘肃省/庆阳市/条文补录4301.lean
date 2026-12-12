import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第三十九条（节选）　在办理物业承接验收手续时，建设单位应当向物业服务人移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）设施设备的安装、使用和维护保养等技术资料；（三）物业质量保修文件和物业使用说明文件；（四）物业管理所必需的其他资料。
逐项履行核对
-/
def check_e39cb1f0f207_39 : Rule := ⟨.duty, "在办理物业承接验收手续时，建设单位应当向物业服务人移交下列资料：", ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "设施设备的安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "物业管理所必需的其他资料"]⟩
theorem rule_e39cb1f0f207_39 (e : Evidence) (k : Nat) (s : String) (h : check_e39cb1f0f207_39.items[k]? = some s) :
    (review check_e39cb1f0f207_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e39cb1f0f207_39 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e39cb1f0f207_39 e k s h, applicable check_e39cb1f0f207_39 e k s h⟩
example : probes check_e39cb1f0f207_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第五十三条（节选）　物业服务人在物业服务活动中享有下列权利：（一）根据法律、法规规定和物业服务合同约定，对物业及物业管理区域内的环境、秩序进行管理；（二）依照国家、省市有关规定和物业服务合同约定收取物业服务费；（三）劝阻、制止损害物业、妨碍物业管理区域秩序和其他损害业主利益的行为；（四）法律、法规规定和物业服务合同约定以及业主大会授予的其他权利。
逐项权利核对
-/
def check_e39cb1f0f207_53 : Rule := ⟨.right, "物业服务人在物业服务活动中享有下列权利：", ["根据法律、法规规定和物业服务合同约定，对物业及物业管理区域内的环境、秩序进行管理", "依照国家、省市有关规定和物业服务合同约定收取物业服务费", "劝阻、制止损害物业、妨碍物业管理区域秩序和其他损害业主利益的行为", "法律、法规规定和物业服务合同约定以及业主大会授予的其他权利"]⟩
theorem rule_e39cb1f0f207_53 (e : Evidence) (k : Nat) (s : String) (h : check_e39cb1f0f207_53.items[k]? = some s) :
    (review check_e39cb1f0f207_53 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e39cb1f0f207_53 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_e39cb1f0f207_53 e k s h, applicable check_e39cb1f0f207_53 e k s h⟩
example : probes check_e39cb1f0f207_53 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
