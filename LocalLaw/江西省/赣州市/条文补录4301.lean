import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第十八条（节选）　装卸和运输渣土、砂石、土方、灰浆、垃圾、煤炭等散装、流体物料的，应当采取下列扬尘污染防治措施：（一）装卸和运输车辆，应当采取密闭或者其他措施防止物料遗撒，安装限速装置和卫星定位系统；（二）运输车辆在除泥、冲洗干净后方可上路行驶，按照规定的时间、地点、路线和速度行驶；（三）建设单位、施工单位或者运输单位应当在出土现场和渣土堆场配备现场管理人员，负责运输车辆的保洁、装卸的验收工作；（四）运输单位和个人应当加强对车辆密闭装置的维护，确保设备正常使用，不得超载，装载物不得超过车厢挡板高度；（五）法律、法规规定的其他要求。
逐项履行核对
-/
def check_7c48223a669e_18 : Rule := ⟨.duty, "装卸和运输渣土、砂石、土方、灰浆、垃圾、煤炭等散装、流体物料的，应当采取下列扬尘污染防治措施：", ["装卸和运输车辆，应当采取密闭或者其他措施防止物料遗撒，安装限速装置和卫星定位系统", "运输车辆在除泥、冲洗干净后方可上路行驶，按照规定的时间、地点、路线和速度行驶", "建设单位、施工单位或者运输单位应当在出土现场和渣土堆场配备现场管理人员，负责运输车辆的保洁、装卸的验收工作", "运输单位和个人应当加强对车辆密闭装置的维护，确保设备正常使用，不得超载，装载物不得超过车厢挡板高度", "法律、法规规定的其他要求"]⟩
theorem rule_7c48223a669e_18 (e : Evidence) (k : Nat) (s : String) (h : check_7c48223a669e_18.items[k]? = some s) :
    (review check_7c48223a669e_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7c48223a669e_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7c48223a669e_18 e k s h, applicable check_7c48223a669e_18 e k s h⟩
example : probes check_7c48223a669e_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
