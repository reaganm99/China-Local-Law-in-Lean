import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第十八条（节选）　从事生活垃圾经营性清扫、收集、运输的企业应当履行以下义务：（一）按照环境卫生作业标准和作业规范，在规定的时间内及时清扫、收运生活垃圾；（二）将收集的生活垃圾运到州、县人民政府环境卫生主管部门认可的处置场所；（三）清扫、收运生活垃圾后，对生活垃圾收集设施及时保洁、复位，清理作业场地，保持生活垃圾收集设施和周边环境的干净整洁；（四）用于收集、运输生活垃圾的车辆应当做到密闭、完好和整洁。
逐项要求的履行记录
-/
def check_1710a407b6c0_18 : Rule :=
  ⟨"从事生活垃圾经营性清扫、收集、运输的企业应当履行以下义务：", .duty, ["按照环境卫生作业标准和作业规范，在规定的时间内及时清扫、收运生活垃圾", "将收集的生活垃圾运到州、县人民政府环境卫生主管部门认可的处置场所", "清扫、收运生活垃圾后，对生活垃圾收集设施及时保洁、复位，清理作业场地，保持生活垃圾收集设施和周边环境的干净整洁", "用于收集、运输生活垃圾的车辆应当做到密闭、完好和整洁"]⟩
theorem rule_1710a407b6c0_18 (e : Evidence) :
    confirmed check_1710a407b6c0_18 e = true ↔ e.sameCase = true ∧ e.common check_1710a407b6c0_18.head = .yes ∧
      (∃ s ∈ check_1710a407b6c0_18.items, matched check_1710a407b6c0_18 e s = true) ∧
      (requiresAll check_1710a407b6c0_18.mode = true → ∀ s ∈ check_1710a407b6c0_18.items, accounted check_1710a407b6c0_18 e s = true) :=
  confirmed_iff check_1710a407b6c0_18 e
set_option maxRecDepth 4096 in
example : tests check_1710a407b6c0_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
