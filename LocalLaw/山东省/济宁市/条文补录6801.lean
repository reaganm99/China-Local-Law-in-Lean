import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第四十五条（节选）　物业主管部门负责本行政区域内物业管理活动的监督管理工作，
分工和明示地域核对
-/
def check_cc49fe915bac_45 : Rule :=
  ⟨"物业主管部门", "", .responsible, (some "本行政区域内"), "物业管理活动的监督管理工作"⟩
theorem rule_cc49fe915bac_45 (e : Evidence) :
    review check_cc49fe915bac_45 e = .matched ↔ confirmed check_cc49fe915bac_45 e :=
  matched_iff check_cc49fe915bac_45 e
example : tests check_cc49fe915bac_45 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第四条（节选）　各级人民政府负责本行政区域内的文物保护工作，
分工和明示地域核对
-/
def check_7ab21dc29727_4 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内的"), "文物保护工作"⟩
theorem rule_7ab21dc29727_4 (e : Evidence) :
    review check_7ab21dc29727_4 e = .matched ↔ confirmed check_7ab21dc29727_4 e :=
  matched_iff check_7ab21dc29727_4 e
example : tests check_7ab21dc29727_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第十二条（节选）　生态环境主管部门负责本辖区内水环境保护的统一监督和管理工作，
分工和明示地域核对
-/
def check_037a28b8c8f0_12 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, (some "本辖区内"), "水环境保护的统一监督和管理工作"⟩
theorem rule_037a28b8c8f0_12 (e : Evidence) :
    review check_037a28b8c8f0_12 e = .matched ↔ confirmed check_037a28b8c8f0_12 e :=
  matched_iff check_037a28b8c8f0_12 e
example : tests check_037a28b8c8f0_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第十五条（节选）　自然资源和规划主管部门负责天然湿地资源的生态保护修复，
分工和事项分别核对
-/
def check_037a28b8c8f0_15 : Rule :=
  ⟨"自然资源和规划主管部门", "", .responsible, none, "天然湿地资源的生态保护修复"⟩
theorem rule_037a28b8c8f0_15 (e : Evidence) :
    review check_037a28b8c8f0_15 e = .matched ↔ confirmed check_037a28b8c8f0_15 e :=
  matched_iff check_037a28b8c8f0_15 e
example : tests check_037a28b8c8f0_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
