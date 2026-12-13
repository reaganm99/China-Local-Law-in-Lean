import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第五条（节选）　市林业草原主管部门负责水系保护工作的统一监督管理，
分工和事项分别核对
-/
def check_235a1e614333_5 : Rule :=
  ⟨"市林业草原主管部门", "", .responsible, none, "水系保护工作的统一监督管理"⟩
theorem rule_235a1e614333_5 (e : Evidence) :
    review check_235a1e614333_5 e = .matched ↔ confirmed check_235a1e614333_5 e :=
  matched_iff check_235a1e614333_5 e
example : tests check_235a1e614333_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第四十二条（节选）　各功能园区管理机构负责本区域内的优化营商环境工作，
分工和明示地域核对
-/
def check_d487ee24f5d7_42 : Rule :=
  ⟨"各功能园区管理机构", "", .responsible, (some "本区域内的"), "优化营商环境工作"⟩
theorem rule_d487ee24f5d7_42 (e : Evidence) :
    review check_d487ee24f5d7_42 e = .matched ↔ confirmed check_d487ee24f5d7_42 e :=
  matched_iff check_d487ee24f5d7_42 e
example : tests check_d487ee24f5d7_42 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第五十五条（节选）　各功能园区管理机构负责本区域内全域旅游相关的监督管理，
分工和明示地域核对
-/
def check_f15b0f499e32_55 : Rule :=
  ⟨"各功能园区管理机构", "", .responsible, (some "本区域内"), "全域旅游相关的监督管理"⟩
theorem rule_f15b0f499e32_55 (e : Evidence) :
    review check_f15b0f499e32_55 e = .matched ↔ confirmed check_f15b0f499e32_55 e :=
  matched_iff check_f15b0f499e32_55 e
example : tests check_f15b0f499e32_55 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第四十一条（节选）　各经济功能园区管理机构负责本区域内供水用水及相关监督管理活动，
分工和明示地域核对
-/
def check_5dca7e863091_41 : Rule :=
  ⟨"各经济功能园区管理机构", "", .responsible, (some "本区域内"), "供水用水及相关监督管理活动"⟩
theorem rule_5dca7e863091_41 (e : Evidence) :
    review check_5dca7e863091_41 e = .matched ↔ confirmed check_5dca7e863091_41 e :=
  matched_iff check_5dca7e863091_41 e
example : tests check_5dca7e863091_41 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第四十条（节选）　各经济功能园区管理机构负责本区域内城市管理工作，
分工和明示地域核对
-/
def check_4cba56d63f79_40 : Rule :=
  ⟨"各经济功能园区管理机构", "", .responsible, (some "本区域内"), "城市管理工作"⟩
theorem rule_4cba56d63f79_40 (e : Evidence) :
    review check_4cba56d63f79_40 e = .matched ↔ confirmed check_4cba56d63f79_40 e :=
  matched_iff check_4cba56d63f79_40 e
example : tests check_4cba56d63f79_40 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第三十三条（节选）　各经济功能园区管理机构负责本区域内建筑垃圾产生、收集、贮存、运输、利用、处置及其监督管理等活动，
分工和明示地域核对
-/
def check_d62f32ccbf35_33 : Rule :=
  ⟨"各经济功能园区管理机构", "", .responsible, (some "本区域内"), "建筑垃圾产生、收集、贮存、运输、利用、处置及其监督管理等活动"⟩
theorem rule_d62f32ccbf35_33 (e : Evidence) :
    review check_d62f32ccbf35_33 e = .matched ↔ confirmed check_d62f32ccbf35_33 e :=
  matched_iff check_d62f32ccbf35_33 e
example : tests check_d62f32ccbf35_33 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第六条（节选）　拉鲁湿地国家级自然保护区行政主管部门负责自然保护区的综合管理，
分工和事项分别核对
-/
def check_debea8418514_6 : Rule :=
  ⟨"拉鲁湿地国家级自然保护区行政主管部门", "", .responsible, none, "自然保护区的综合管理"⟩
theorem rule_debea8418514_6 (e : Evidence) :
    review check_debea8418514_6 e = .matched ↔ confirmed check_debea8418514_6 e :=
  matched_iff check_debea8418514_6 e
example : tests check_debea8418514_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第三十一条（节选）　各功能园区管理机构负责本区域内机动车停车场的规划、建设、使用和管理等活动，
分工和明示地域核对
-/
def check_a19eb95e29a2_31 : Rule :=
  ⟨"各功能园区管理机构", "", .responsible, (some "本区域内"), "机动车停车场的规划、建设、使用和管理等活动"⟩
theorem rule_a19eb95e29a2_31 (e : Evidence) :
    review check_a19eb95e29a2_31 e = .matched ↔ confirmed check_a19eb95e29a2_31 e :=
  matched_iff check_a19eb95e29a2_31 e
example : tests check_a19eb95e29a2_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第五条（节选）　市住房和城乡建设主管部门负责本市海绵城市建设管理工作，
分工和事项分别核对
-/
def check_f4b7430b8971_5 : Rule :=
  ⟨"市住房和城乡建设主管部门", "", .responsible, none, "本市海绵城市建设管理工作"⟩
theorem rule_f4b7430b8971_5 (e : Evidence) :
    review check_f4b7430b8971_5 e = .matched ↔ confirmed check_f4b7430b8971_5 e :=
  matched_iff check_f4b7430b8971_5 e
example : tests check_f4b7430b8971_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第三十四条（节选）　各经济功能园区管理机构负责本区域内海绵城市建设相关工作，
分工和明示地域核对
-/
def check_f4b7430b8971_34 : Rule :=
  ⟨"各经济功能园区管理机构", "", .responsible, (some "本区域内"), "海绵城市建设相关工作"⟩
theorem rule_f4b7430b8971_34 (e : Evidence) :
    review check_f4b7430b8971_34 e = .matched ↔ confirmed check_f4b7430b8971_34 e :=
  matched_iff check_f4b7430b8971_34 e
example : tests check_f4b7430b8971_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第三十一条（节选）　各经济功能园区管理机构负责本区域内的爱国卫生工作，
分工和明示地域核对
-/
def check_89b5bd1e1f8d_31 : Rule :=
  ⟨"各经济功能园区管理机构", "", .responsible, (some "本区域内的"), "爱国卫生工作"⟩
theorem rule_89b5bd1e1f8d_31 (e : Evidence) :
    review check_89b5bd1e1f8d_31 e = .matched ↔ confirmed check_89b5bd1e1f8d_31 e :=
  matched_iff check_89b5bd1e1f8d_31 e
example : tests check_89b5bd1e1f8d_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第七十六条（节选）　各功能园区管理机构负责本区域内物业管理活动的监督管理工作，
分工和明示地域核对
-/
def check_6ce3c5d2fad8_76 : Rule :=
  ⟨"各功能园区管理机构", "", .responsible, (some "本区域内"), "物业管理活动的监督管理工作"⟩
theorem rule_6ce3c5d2fad8_76 (e : Evidence) :
    review check_6ce3c5d2fad8_76 e = .matched ↔ confirmed check_6ce3c5d2fad8_76 e :=
  matched_iff check_6ce3c5d2fad8_76 e
example : tests check_6ce3c5d2fad8_76 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第十条（节选）　拉萨市人民政府负责组织编制《拉萨市老城区保护规划》，
分工和事项分别核对
-/
def check_f03be32c6508_10 : Rule :=
  ⟨"拉萨市人民政府", "", .responsible, none, "组织编制《拉萨市老城区保护规划》"⟩
theorem rule_f03be32c6508_10 (e : Evidence) :
    review check_f03be32c6508_10 e = .matched ↔ confirmed check_f03be32c6508_10 e :=
  matched_iff check_f03be32c6508_10 e
example : tests check_f03be32c6508_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
