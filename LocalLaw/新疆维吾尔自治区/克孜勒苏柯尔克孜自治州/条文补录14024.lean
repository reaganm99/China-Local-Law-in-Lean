import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二条（节选）　本条例适用于自治州行政区域内从事城市供热规划、建设、经营、服务、管理和用热等活动。
地域边界与适用事项比对
-/
def check_787e04958ef7_2 : Rule :=
  ⟨.area, "自治州行政区域内", "从事城市供热规划、建设、经营、服务、管理和用热等活动"⟩
theorem rule_787e04958ef7_2 (e : Evidence) :
    route check_787e04958ef7_2 e = .matches ↔ e.sameVersion = true ∧ gate check_787e04958ef7_2 e = .yes ∧
      e.matter check_787e04958ef7_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_787e04958ef7_2 e
example : tests check_787e04958ef7_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第二条（节选）　本条例适用于自治州行政区域内新建、改建、扩建和生产矿山的绿色矿山建设促进和管理。
地域边界与适用事项比对
-/
def check_fd538ac1607f_2 : Rule :=
  ⟨.area, "自治州行政区域内", "新建、改建、扩建和生产矿山的绿色矿山建设促进和管理"⟩
theorem rule_fd538ac1607f_2 (e : Evidence) :
    route check_fd538ac1607f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_fd538ac1607f_2 e = .yes ∧
      e.matter check_fd538ac1607f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fd538ac1607f_2 e
example : tests check_fd538ac1607f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第二条（节选）　自治州行政区域内保障中小企业款项和农民工工资支付及相关监督管理工作，适用本条例。
地域边界与适用事项比对
-/
def check_dc6cc4a09377_2 : Rule :=
  ⟨.area, "自治州行政区域内", "保障中小企业款项和农民工工资支付及相关监督管理工作"⟩
theorem rule_dc6cc4a09377_2 (e : Evidence) :
    route check_dc6cc4a09377_2 e = .matches ↔ e.sameVersion = true ∧ gate check_dc6cc4a09377_2 e = .yes ∧
      e.matter check_dc6cc4a09377_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_dc6cc4a09377_2 e
example : tests check_dc6cc4a09377_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第二条（节选）　本条例适用于自治州行政区域内阿图什无花果种植、加工、经营、品牌保护、监督管理等产业发展的相关活动。
地域边界与适用事项比对
-/
def check_db9752601df9_2 : Rule :=
  ⟨.area, "自治州行政区域内", "阿图什无花果种植、加工、经营、品牌保护、监督管理等产业发展的相关活动"⟩
theorem rule_db9752601df9_2 (e : Evidence) :
    route check_db9752601df9_2 e = .matches ↔ e.sameVersion = true ∧ gate check_db9752601df9_2 e = .yes ∧
      e.matter check_db9752601df9_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_db9752601df9_2 e
example : tests check_db9752601df9_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069
原文节选
第一条（节选）　本规定适用于自治州行政区域内城镇建成区餐饮服务业环境污染防治及相关管理活动。
地域边界与适用事项比对
-/
def check_fe5cde4812da_1 : Rule :=
  ⟨.area, "自治州行政区域内", "城镇建成区餐饮服务业环境污染防治及相关管理活动"⟩
theorem rule_fe5cde4812da_1 (e : Evidence) :
    route check_fe5cde4812da_1 e = .matches ↔ e.sameVersion = true ∧ gate check_fe5cde4812da_1 e = .yes ∧
      e.matter check_fe5cde4812da_1.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_fe5cde4812da_1 e
example : tests check_fe5cde4812da_1 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
