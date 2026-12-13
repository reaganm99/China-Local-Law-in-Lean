import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第十七条（节选）　自然资源部门负责监督、指导责任单位按照山体修复治理方案施工，
分工和事项分别核对
-/
def check_3672ba66ac04_17 : Rule :=
  ⟨"自然资源部门", "", .responsible, none, "监督、指导责任单位按照山体修复治理方案施工"⟩
theorem rule_3672ba66ac04_17 (e : Evidence) :
    review check_3672ba66ac04_17 e = .matched ↔ confirmed check_3672ba66ac04_17 e :=
  matched_iff check_3672ba66ac04_17 e
example : tests check_3672ba66ac04_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第三十八条（节选）　市房产行政主管部门负责全市房屋安全鉴定管理工作，
分工和明示地域核对
-/
def check_20d1ccc376ad_38 : Rule :=
  ⟨"市房产行政主管部门", "", .responsible, (some "全市"), "房屋安全鉴定管理工作"⟩
theorem rule_20d1ccc376ad_38 (e : Evidence) :
    review check_20d1ccc376ad_38 e = .matched ↔ confirmed check_20d1ccc376ad_38 e :=
  matched_iff check_20d1ccc376ad_38 e
example : tests check_20d1ccc376ad_38 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第十五条（节选）　景区管理机构应当协助做好各类公共设施日常维护管理工作，
分工和事项分别核对
-/
def check_a96037fe70b4_15 : Rule :=
  ⟨"景区管理机构", "应当", .assist, none, "做好各类公共设施日常维护管理工作"⟩
theorem rule_a96037fe70b4_15 (e : Evidence) :
    review check_a96037fe70b4_15 e = .matched ↔ confirmed check_a96037fe70b4_15 e :=
  matched_iff check_a96037fe70b4_15 e
example : tests check_a96037fe70b4_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第十二条（节选）　市精神文明建设指导委员会负责确立每年文明行为促进日主题。
分工和事项分别核对
-/
def check_757fea11c5aa_12 : Rule :=
  ⟨"市精神文明建设指导委员会", "", .responsible, none, "确立每年文明行为促进日主题"⟩
theorem rule_757fea11c5aa_12 (e : Evidence) :
    review check_757fea11c5aa_12 e = .matched ↔ confirmed check_757fea11c5aa_12 e :=
  matched_iff check_757fea11c5aa_12 e
example : tests check_757fea11c5aa_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第十七条（节选）　生态环境主管部门负责组织编制饮用水水源保护区环境保护和污染防治规划，
分工和事项分别核对
-/
def check_ddc9b75de941_17 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, none, "组织编制饮用水水源保护区环境保护和污染防治规划"⟩
theorem rule_ddc9b75de941_17 (e : Evidence) :
    review check_ddc9b75de941_17 e = .matched ↔ confirmed check_ddc9b75de941_17 e :=
  matched_iff check_ddc9b75de941_17 e
example : tests check_ddc9b75de941_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第二十一条（节选）　交通运输主管部门负责在饮用水水源保护区内的县乡公路、省道、国道设置交通警示标志牌，
分工和事项分别核对
-/
def check_ddc9b75de941_21 : Rule :=
  ⟨"交通运输主管部门", "", .responsible, none, "在饮用水水源保护区内的县乡公路、省道、国道设置交通警示标志牌"⟩
theorem rule_ddc9b75de941_21 (e : Evidence) :
    review check_ddc9b75de941_21 e = .matched ↔ confirmed check_ddc9b75de941_21 e :=
  matched_iff check_ddc9b75de941_21 e
example : tests check_ddc9b75de941_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第二十二条（节选）　住房和城乡建设主管部门负责加强施工项目的现场管理，
分工和事项分别核对
-/
def check_ddc9b75de941_22 : Rule :=
  ⟨"住房和城乡建设主管部门", "", .responsible, none, "加强施工项目的现场管理"⟩
theorem rule_ddc9b75de941_22 (e : Evidence) :
    review check_ddc9b75de941_22 e = .matched ↔ confirmed check_ddc9b75de941_22 e :=
  matched_iff check_ddc9b75de941_22 e
example : tests check_ddc9b75de941_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第二十五条（节选）　林业和草原行政主管部门负责饮用水水源涵养林等的保护和管理，
分工和事项分别核对
-/
def check_ddc9b75de941_25 : Rule :=
  ⟨"林业和草原行政主管部门", "", .responsible, none, "饮用水水源涵养林等的保护和管理"⟩
theorem rule_ddc9b75de941_25 (e : Evidence) :
    review check_ddc9b75de941_25 e = .matched ↔ confirmed check_ddc9b75de941_25 e :=
  matched_iff check_ddc9b75de941_25 e
example : tests check_ddc9b75de941_25 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
