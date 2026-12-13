import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第四十条（节选）　下列利用业主专有部分以外的共用部位、共用设施设备开展生产、经营、租赁等活动所产生的收益，在扣除合理成本后，属于全体业主共有：（一）利用住宅小区的围墙、小区出入口或者大门、建筑物外立面、楼道、屋面、电梯、外墙、道闸等所得的经营收入；（二）利用业主共有的机动车位停放车辆收取的停车费；（三）利用公共场地摆摊、引进自助售卖机或者快递柜等收取的进场费；（四）利用全体业主共有的会所、游泳池（馆）、健身室（馆）、架空层等进行租赁或者经营产生的收入；（五）公共收益利息收入；（六）经业主同意处置报废的共用设施设备回收残值产生的收入；（七）共用部位被依法征收的补偿费；（八）其他依法属于全体业主的收益。
列举事项的分项归属
-/
def check_95f0f617c283_40 : Rule :=
  ⟨"下列利用业主专有部分以外的共用部位、共用设施设备开展生产、经营、租赁等活动所产生的收益，在扣除合理成本后，属于全体业主共有：", .candidate, ["利用住宅小区的围墙、小区出入口或者大门、建筑物外立面、楼道、屋面、电梯、外墙、道闸等所得的经营收入", "利用业主共有的机动车位停放车辆收取的停车费", "利用公共场地摆摊、引进自助售卖机或者快递柜等收取的进场费", "利用全体业主共有的会所、游泳池（馆）、健身室（馆）、架空层等进行租赁或者经营产生的收入", "公共收益利息收入", "经业主同意处置报废的共用设施设备回收残值产生的收入", "共用部位被依法征收的补偿费", "其他依法属于全体业主的收益"]⟩
theorem rule_95f0f617c283_40 (e : Evidence) :
    confirmed check_95f0f617c283_40 e = true ↔ e.sameCase = true ∧ e.common check_95f0f617c283_40.head = .yes ∧
      (∃ s ∈ check_95f0f617c283_40.items, matched check_95f0f617c283_40 e s = true) ∧
      (requiresAll check_95f0f617c283_40.mode = true → ∀ s ∈ check_95f0f617c283_40.items, accounted check_95f0f617c283_40 e s = true) :=
  confirmed_iff check_95f0f617c283_40 e
set_option maxRecDepth 4096 in
example : tests check_95f0f617c283_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
