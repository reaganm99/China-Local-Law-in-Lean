import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第二条（节选）　自治区行政区域内企业、事业单位在职专业技术人员（含专业技术管理人员）的继续教育适用本条例。
地域边界与适用事项比对
-/
def check_580fd4d878e2_2 : Rule :=
  ⟨.area, "自治区行政区域内", "企业、事业单位在职专业技术人员（含专业技术管理人员）的继续教育"⟩
theorem rule_580fd4d878e2_2 (e : Evidence) :
    route check_580fd4d878e2_2 e = .matches ↔ e.sameVersion = true ∧ gate check_580fd4d878e2_2 e = .yes ∧
      e.matter check_580fd4d878e2_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_580fd4d878e2_2 e
example : tests check_580fd4d878e2_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第三条（节选）　本条例适用于自治区行政区域内基本农田的划定、保护、建设的管理和监督。
地域边界与适用事项比对
-/
def check_8cc958491582_3 : Rule :=
  ⟨.area, "自治区行政区域内", "基本农田的划定、保护、建设的管理和监督"⟩
theorem rule_8cc958491582_3 (e : Evidence) :
    route check_8cc958491582_3 e = .matches ↔ e.sameVersion = true ∧ gate check_8cc958491582_3 e = .yes ∧
      e.matter check_8cc958491582_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8cc958491582_3 e
example : tests check_8cc958491582_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第二条（节选）　本办法适用于自治区行政区域内各级各类学校和其他教育机构中专门从事教育教学工作的教师。
地域边界与适用事项比对
-/
def check_0b1039559448_2 : Rule :=
  ⟨.area, "自治区行政区域内", "各级各类学校和其他教育机构中专门从事教育教学工作的教师"⟩
theorem rule_0b1039559448_2 (e : Evidence) :
    route check_0b1039559448_2 e = .matches ↔ e.sameVersion = true ∧ gate check_0b1039559448_2 e = .yes ∧
      e.matter check_0b1039559448_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_0b1039559448_2 e
example : tests check_0b1039559448_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二条（节选）　本条例适用于自治区行政区域内的水工程及其附属设施的建设、管理与保护。
地域边界与适用事项比对
-/
def check_1c7120a31bcb_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "水工程及其附属设施的建设、管理与保护"⟩
theorem rule_1c7120a31bcb_2 (e : Evidence) :
    route check_1c7120a31bcb_2 e = .matches ↔ e.sameVersion = true ∧ gate check_1c7120a31bcb_2 e = .yes ∧
      e.matter check_1c7120a31bcb_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_1c7120a31bcb_2 e
example : tests check_1c7120a31bcb_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第二条（节选）　自治区行政区域内的国家机关、社会团体、企业事业单位和其他组织以及对有接受教育能力的公民开展法制宣传教育活动，适用本条例。
地域边界与适用事项比对
-/
def check_e83f645c482c_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "国家机关、社会团体、企业事业单位和其他组织以及对有接受教育能力的公民开展法制宣传教育活动"⟩
theorem rule_e83f645c482c_2 (e : Evidence) :
    route check_e83f645c482c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e83f645c482c_2 e = .yes ∧
      e.matter check_e83f645c482c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e83f645c482c_2 e
example : tests check_e83f645c482c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第二条（节选）　自治区行政区域内的国家机关、社会团体、企业事业单位和其他组织以及对有接受教育能力的公民开展法治宣传教育活动，适用本条例。
地域边界与适用事项比对
-/
def check_66198c7e8493_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "国家机关、社会团体、企业事业单位和其他组织以及对有接受教育能力的公民开展法治宣传教育活动"⟩
theorem rule_66198c7e8493_2 (e : Evidence) :
    route check_66198c7e8493_2 e = .matches ↔ e.sameVersion = true ∧ gate check_66198c7e8493_2 e = .yes ∧
      e.matter check_66198c7e8493_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_66198c7e8493_2 e
example : tests check_66198c7e8493_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第二条（节选）　本条例适用于自治区行政区域内的私营企业。
地域边界与适用事项比对
-/
def check_7c3127bc424e_2 : Rule :=
  ⟨.area, "自治区行政区域内的", "私营企业"⟩
theorem rule_7c3127bc424e_2 (e : Evidence) :
    route check_7c3127bc424e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7c3127bc424e_2 e = .yes ∧
      e.matter check_7c3127bc424e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7c3127bc424e_2 e
example : tests check_7c3127bc424e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第二条（节选）　自治区行政区域内各级人民政府对其工作部门和下级人民政府，以及上级人民政府工作部门对下级人民政府工作部门行政执法活动的监督适用本条例。
地域边界与适用事项比对
-/
def check_59a581020a34_2 : Rule :=
  ⟨.area, "自治区行政区域内", "各级人民政府对其工作部门和下级人民政府，以及上级人民政府工作部门对下级人民政府工作部门行政执法活动的监督"⟩
theorem rule_59a581020a34_2 (e : Evidence) :
    route check_59a581020a34_2 e = .matches ↔ e.sameVersion = true ∧ gate check_59a581020a34_2 e = .yes ∧
      e.matter check_59a581020a34_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_59a581020a34_2 e
example : tests check_59a581020a34_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
