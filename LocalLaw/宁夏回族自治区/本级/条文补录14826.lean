import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第五条（节选）　县级以上人民政府农业机械行政主管部门，负责本行政区域内农业机械管理和农业机械化促进工作。
分工和明示地域核对
-/
def check_7e82613b92be_5 : Rule :=
  ⟨"县级以上人民政府农业机械行政主管部门", "", .responsible, (some "本行政区域内"), "农业机械管理和农业机械化促进工作"⟩
theorem rule_7e82613b92be_5 (e : Evidence) :
    review check_7e82613b92be_5 e = .matched ↔ confirmed check_7e82613b92be_5 e :=
  matched_iff check_7e82613b92be_5 e
example : tests check_7e82613b92be_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第五条（节选）　企业有关机构负责厂务公开工作。
分工和事项分别核对
-/
def check_09f06efc14a4_5 : Rule :=
  ⟨"企业有关机构", "", .responsible, none, "厂务公开工作"⟩
theorem rule_09f06efc14a4_5 (e : Evidence) :
    review check_09f06efc14a4_5 e = .matched ↔ confirmed check_09f06efc14a4_5 e :=
  matched_iff check_09f06efc14a4_5 e
example : tests check_09f06efc14a4_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第三十六条（节选）　县级以上人民政府负责本行政区域土地征收工作，
分工和事项分别核对
-/
def check_ff1f1d0a0ad6_36 : Rule :=
  ⟨"县级以上人民政府", "", .responsible, none, "本行政区域土地征收工作"⟩
theorem rule_ff1f1d0a0ad6_36 (e : Evidence) :
    review check_ff1f1d0a0ad6_36 e = .matched ↔ confirmed check_ff1f1d0a0ad6_36 e :=
  matched_iff check_ff1f1d0a0ad6_36 e
example : tests check_ff1f1d0a0ad6_36 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
