import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第十七条（节选）　市人民政府生态环境主管部门及其派出机构具体负责下列秸秆露天禁烧工作：（一）组织开展本行政区域内的秸秆露天禁烧专项巡查督查；（二）依法查处本行政区域内违反秸秆露天禁烧的违法行为；（三）协调本级行政区域内各行政辖区、各部门做好秸秆露天禁烧区域联防联控工作;（四）逐步建立覆盖本级行政辖区的禁烧网格化监管体系；（五）法律、法规规定的其他职责。
列举事项的分项归属
-/
def check_cc5b01ca839c_17 : Rule :=
  ⟨"市人民政府生态环境主管部门及其派出机构具体负责下列秸秆露天禁烧工作：", .candidate, ["组织开展本行政区域内的秸秆露天禁烧专项巡查督查", "依法查处本行政区域内违反秸秆露天禁烧的违法行为", "协调本级行政区域内各行政辖区、各部门做好秸秆露天禁烧区域联防联控工作", "逐步建立覆盖本级行政辖区的禁烧网格化监管体系", "法律、法规规定的其他职责"]⟩
theorem rule_cc5b01ca839c_17 (e : Evidence) :
    confirmed check_cc5b01ca839c_17 e = true ↔ e.sameCase = true ∧ e.common check_cc5b01ca839c_17.head = .yes ∧
      (∃ s ∈ check_cc5b01ca839c_17.items, matched check_cc5b01ca839c_17 e s = true) ∧
      (requiresAll check_cc5b01ca839c_17.mode = true → ∀ s ∈ check_cc5b01ca839c_17.items, accounted check_cc5b01ca839c_17 e s = true) :=
  confirmed_iff check_cc5b01ca839c_17 e
set_option maxRecDepth 4096 in
example : tests check_cc5b01ca839c_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处具体组织实施本辖区内的下列秸秆露天禁烧工作：（一）建立本辖区、村（社区）、自然屯的网格化秸秆露天禁烧监管体系；（二）建立秸秆露天禁烧值班制度，开展秸秆露天禁烧巡查检查；（三）开展秸秆露天禁烧和综合利用的动员、宣传和教育工作；（四）配合有关部门查处或者依法查处本辖区内违反秸秆露天禁烧的违法行为；（五）法律、法规规定的其他职责。
列举事项的分项归属
-/
def check_cc5b01ca839c_18 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处具体组织实施本辖区内的下列秸秆露天禁烧工作：", .candidate, ["建立本辖区、村（社区）、自然屯的网格化秸秆露天禁烧监管体系", "建立秸秆露天禁烧值班制度，开展秸秆露天禁烧巡查检查", "开展秸秆露天禁烧和综合利用的动员、宣传和教育工作", "配合有关部门查处或者依法查处本辖区内违反秸秆露天禁烧的违法行为", "法律、法规规定的其他职责"]⟩
theorem rule_cc5b01ca839c_18 (e : Evidence) :
    confirmed check_cc5b01ca839c_18 e = true ↔ e.sameCase = true ∧ e.common check_cc5b01ca839c_18.head = .yes ∧
      (∃ s ∈ check_cc5b01ca839c_18.items, matched check_cc5b01ca839c_18 e s = true) ∧
      (requiresAll check_cc5b01ca839c_18.mode = true → ∀ s ∈ check_cc5b01ca839c_18.items, accounted check_cc5b01ca839c_18 e s = true) :=
  confirmed_iff check_cc5b01ca839c_18 e
set_option maxRecDepth 4096 in
example : tests check_cc5b01ca839c_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
