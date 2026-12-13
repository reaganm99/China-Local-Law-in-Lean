import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第六条（节选）　市文物管理局主管本市的文物工作，
分工和明示地域核对
-/
def check_12c9344db151_6 : Rule :=
  ⟨"市文物管理局", "", .inCharge, (some "本市的"), "文物工作"⟩
theorem rule_12c9344db151_6 (e : Evidence) :
    review check_12c9344db151_6 e = .matched ↔ confirmed check_12c9344db151_6 e :=
  matched_iff check_12c9344db151_6 e
example : tests check_12c9344db151_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第三十三条（节选）　城市管理部门负责非机动车停放的监督管理，
分工和事项分别核对
-/
def check_baf0b35fe86c_33 : Rule :=
  ⟨"城市管理部门", "", .responsible, none, "非机动车停放的监督管理"⟩
theorem rule_baf0b35fe86c_33 (e : Evidence) :
    review check_baf0b35fe86c_33 e = .matched ↔ confirmed check_baf0b35fe86c_33 e :=
  matched_iff check_baf0b35fe86c_33 e
example : tests check_baf0b35fe86c_33 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第十二条（节选）　生态环境主管部门负责组织建设与管理本行政区域大气环境质量和大气污染源监测网，
分工和事项分别核对
-/
def check_93b9ec6be6c3_12 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, none, "组织建设与管理本行政区域大气环境质量和大气污染源监测网"⟩
theorem rule_93b9ec6be6c3_12 (e : Evidence) :
    review check_93b9ec6be6c3_12 e = .matched ↔ confirmed check_93b9ec6be6c3_12 e :=
  matched_iff check_93b9ec6be6c3_12 e
example : tests check_93b9ec6be6c3_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第三条（节选）　市汉魏故城保护管理机构具体负责汉魏故城的日常保护、管理和研究工作。
分工和事项分别核对
-/
def check_2788ff0531ad_3 : Rule :=
  ⟨"市汉魏故城保护管理机构", "具体", .responsible, none, "汉魏故城的日常保护、管理和研究工作"⟩
theorem rule_2788ff0531ad_3 (e : Evidence) :
    review check_2788ff0531ad_3 e = .matched ↔ confirmed check_2788ff0531ad_3 e :=
  matched_iff check_2788ff0531ad_3 e
example : tests check_2788ff0531ad_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第三十二条（节选）　市水行政主管部门负责公园内河道的管理，
分工和事项分别核对
-/
def check_2c8faa8e105d_32 : Rule :=
  ⟨"市水行政主管部门", "", .responsible, none, "公园内河道的管理"⟩
theorem rule_2c8faa8e105d_32 (e : Evidence) :
    review check_2c8faa8e105d_32 e = .matched ↔ confirmed check_2c8faa8e105d_32 e :=
  matched_iff check_2c8faa8e105d_32 e
example : tests check_2c8faa8e105d_32 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《洛阳市环境保护教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785
原文节选
第十一条（节选）　市生态环境主管部门负责组织编制本市环境保护教育工作年度计划，
分工和事项分别核对
-/
def check_bc61a6a7e48a_11 : Rule :=
  ⟨"市生态环境主管部门", "", .responsible, none, "组织编制本市环境保护教育工作年度计划"⟩
theorem rule_bc61a6a7e48a_11 (e : Evidence) :
    review check_bc61a6a7e48a_11 e = .matched ↔ confirmed check_bc61a6a7e48a_11 e :=
  matched_iff check_bc61a6a7e48a_11 e
example : tests check_bc61a6a7e48a_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
