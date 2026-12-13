import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第十六条（节选）　下列车辆、设备、装置、器械、工具不得在道路上通行：（一）未经国家机动车产品主管部门许可生产的机动车；（二）拼装、改装、加装的电动摩托车和电动自行车；（三）无进口凭证的进口机动车；（四）叉车、非公路用旅游观光车等有动力驱动的设备或者装置；（五）不符合有关国家标准的残疾人机动轮椅车、电动自行车等车辆；（六）依法应当注册登记但未登记的车辆；（七）滑板车、独轮车、自平衡车；（八）法律、法规规定的其他不得在道路上通行的车辆、设备、装置、器械、工具。
连续编号分项核对·列举禁令的行为命中
-/
def check_25e421d70eb8_16 : Rule :=
  ⟨"下列车辆、设备、装置、器械、工具不得在道路上通行：", .prohibited, ["未经国家机动车产品主管部门许可生产的机动车", "拼装、改装、加装的电动摩托车和电动自行车", "无进口凭证的进口机动车", "叉车、非公路用旅游观光车等有动力驱动的设备或者装置", "不符合有关国家标准的残疾人机动轮椅车、电动自行车等车辆", "依法应当注册登记但未登记的车辆", "滑板车、独轮车、自平衡车", "法律、法规规定的其他不得在道路上通行的车辆、设备、装置、器械、工具"]⟩
theorem rule_25e421d70eb8_16 (e : Evidence) :
    confirmed check_25e421d70eb8_16 e = true ↔ e.sameCase = true ∧ e.common check_25e421d70eb8_16.head = .yes ∧
      (∃ s ∈ check_25e421d70eb8_16.items, matched check_25e421d70eb8_16 e s = true) ∧
      (requiresAll check_25e421d70eb8_16.mode = true → ∀ s ∈ check_25e421d70eb8_16.items, accounted check_25e421d70eb8_16 e s = true) :=
  confirmed_iff check_25e421d70eb8_16 e
set_option maxRecDepth 4096 in
example : tests check_25e421d70eb8_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
