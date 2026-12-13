import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第三十六条（节选）　市、县（区）人民政府农业农村、自然资源、住房和城乡建设等主管部门和乡（镇）人民政府履行农村村民住房建设监督检查职责时，有权在职责范围内采取下列措施：（一）要求被检查的农村村民提供农村住房建设审批文件和资料，进行查阅或者予以复制；（二）要求被检查的农村村民、乡村建设工匠或者施工单位就农村住房建设的有关问题作出说明；（三）进入被检查的农村村民非法占用的土地现场进行勘测；（四）责令违法建设农村住房的村民、乡村建设工匠或者施工单位停止违法建设行为；（五）督促农村村民自行拆除原有住房；（六）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_f78c0f63a0fc_36 : Rule :=
  ⟨"市、县（区）人民政府农业农村、自然资源、住房和城乡建设等主管部门和乡（镇）人民政府履行农村村民住房建设监督检查职责时，有权在职责范围内采取下列措施：", .candidate, ["要求被检查的农村村民提供农村住房建设审批文件和资料，进行查阅或者予以复制", "要求被检查的农村村民、乡村建设工匠或者施工单位就农村住房建设的有关问题作出说明", "进入被检查的农村村民非法占用的土地现场进行勘测", "责令违法建设农村住房的村民、乡村建设工匠或者施工单位停止违法建设行为", "督促农村村民自行拆除原有住房", "法律、法规规定的其他措施"]⟩
theorem rule_f78c0f63a0fc_36 (e : Evidence) :
    confirmed check_f78c0f63a0fc_36 e = true ↔ e.sameCase = true ∧ e.common check_f78c0f63a0fc_36.head = .yes ∧
      (∃ s ∈ check_f78c0f63a0fc_36.items, matched check_f78c0f63a0fc_36 e s = true) ∧
      (requiresAll check_f78c0f63a0fc_36.mode = true → ∀ s ∈ check_f78c0f63a0fc_36.items, accounted check_f78c0f63a0fc_36 e s = true) :=
  confirmed_iff check_f78c0f63a0fc_36 e
set_option maxRecDepth 4096 in
example : tests check_f78c0f63a0fc_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
