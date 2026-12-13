import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第十八条（节选）　全民健身设施受赠单位、健身场地设施的产权单位负责所属场地设施的管理、维修、维护工作。
机构身份与职责记录
-/
def check_4d6bf2d4a39f_18 : Rule :=
  ⟨"全民健身设施受赠单位、健身场地设施的产权单位", "所属场地设施的管理、维修、维护工作", .responsible⟩
theorem rule_4d6bf2d4a39f_18 (e : Evidence) :
    review check_4d6bf2d4a39f_18 e = finding check_4d6bf2d4a39f_18.role true ↔ e.sameCase = true ∧
    e.identity check_4d6bf2d4a39f_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d6bf2d4a39f_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d6bf2d4a39f_18.office check_4d6bf2d4a39f_18.remit = .yes :=
  seen_iff check_4d6bf2d4a39f_18 e
example : tests check_4d6bf2d4a39f_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第六十条（节选）　地下管网产权单位或者管理单位负责所属地下管网的日常管理，确保地下管网的安全运行。
机构身份与职责记录
-/
def check_95e8e9156565_60 : Rule :=
  ⟨"地下管网产权单位或者管理单位", "所属地下管网的日常管理，确保地下管网的安全运行", .responsible⟩
theorem rule_95e8e9156565_60 (e : Evidence) :
    review check_95e8e9156565_60 e = finding check_95e8e9156565_60.role true ↔ e.sameCase = true ∧
    e.identity check_95e8e9156565_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_95e8e9156565_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_95e8e9156565_60.office check_95e8e9156565_60.remit = .yes :=
  seen_iff check_95e8e9156565_60 e
example : tests check_95e8e9156565_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第十条（节选）　县（市、区）、乡镇人民政府、街道办事处负责本辖区内的社区教育工作，组织整合本辖区内的各类教育资源，实现教育资源共享。
机构身份与职责记录
-/
def check_13ee6d05dd8e_10 : Rule :=
  ⟨"县（市、区）、乡镇人民政府、街道办事处", "本辖区内的社区教育工作，组织整合本辖区内的各类教育资源，实现教育资源共享", .responsible⟩
theorem rule_13ee6d05dd8e_10 (e : Evidence) :
    review check_13ee6d05dd8e_10 e = finding check_13ee6d05dd8e_10.role true ↔ e.sameCase = true ∧
    e.identity check_13ee6d05dd8e_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_13ee6d05dd8e_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_13ee6d05dd8e_10.office check_13ee6d05dd8e_10.remit = .yes :=
  seen_iff check_13ee6d05dd8e_10 e
example : tests check_13ee6d05dd8e_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第十六条（节选）　人力资源和社会保障、民政等部门和残疾人联合会负责残疾人教育培训工作。
机构身份与职责记录
-/
def check_13ee6d05dd8e_16 : Rule :=
  ⟨"人力资源和社会保障、民政等部门和残疾人联合会", "残疾人教育培训工作", .responsible⟩
theorem rule_13ee6d05dd8e_16 (e : Evidence) :
    review check_13ee6d05dd8e_16 e = finding check_13ee6d05dd8e_16.role true ↔ e.sameCase = true ∧
    e.identity check_13ee6d05dd8e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_13ee6d05dd8e_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_13ee6d05dd8e_16.office check_13ee6d05dd8e_16.remit = .yes :=
  seen_iff check_13ee6d05dd8e_16 e
example : tests check_13ee6d05dd8e_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
