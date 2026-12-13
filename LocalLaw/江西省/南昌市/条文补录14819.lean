import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第四条（节选）　其所属的客运管理机构负责具体工作。
分工和事项分别核对
-/
def check_0f9b0e745a36_4 : Rule :=
  ⟨"其所属的客运管理机构", "", .responsible, none, "具体工作"⟩
theorem rule_0f9b0e745a36_4 (e : Evidence) :
    review check_0f9b0e745a36_4 e = .matched ↔ confirmed check_0f9b0e745a36_4 e :=
  matched_iff check_0f9b0e745a36_4 e
example : tests check_0f9b0e745a36_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第六条（节选）　市水行政主管部门主管全市城市水土保持工作；
分工和明示地域核对
-/
def check_57e9a59c4355_6 : Rule :=
  ⟨"市水行政主管部门", "", .inCharge, (some "全市"), "城市水土保持工作"⟩
theorem rule_57e9a59c4355_6 (e : Evidence) :
    review check_57e9a59c4355_6 e = .matched ↔ confirmed check_57e9a59c4355_6 e :=
  matched_iff check_57e9a59c4355_6 e
example : tests check_57e9a59c4355_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第五条（节选）　市城市绿化主管部门主管市规划区内的城市绿化工作；
分工和事项分别核对
-/
def check_a6ecceefda9d_5 : Rule :=
  ⟨"市城市绿化主管部门", "", .inCharge, none, "市规划区内的城市绿化工作"⟩
theorem rule_a6ecceefda9d_5 (e : Evidence) :
    review check_a6ecceefda9d_5 e = .matched ↔ confirmed check_a6ecceefda9d_5 e :=
  matched_iff check_a6ecceefda9d_5 e
example : tests check_a6ecceefda9d_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第四条（节选）　市市政行政管理部门主管全市市政工程设施管理工作；
分工和明示地域核对
-/
def check_626236e74fa5_4 : Rule :=
  ⟨"市市政行政管理部门", "", .inCharge, (some "全市"), "市政工程设施管理工作"⟩
theorem rule_626236e74fa5_4 (e : Evidence) :
    review check_626236e74fa5_4 e = .matched ↔ confirmed check_626236e74fa5_4 e :=
  matched_iff check_626236e74fa5_4 e
example : tests check_626236e74fa5_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第五条（节选）　各县（区）人民政府民政主管部门负责本行政区域内的殡葬管理工作。
分工和明示地域核对
-/
def check_0929beb286f5_5 : Rule :=
  ⟨"各县（区）人民政府民政主管部门", "", .responsible, (some "本行政区域内的"), "殡葬管理工作"⟩
theorem rule_0929beb286f5_5 (e : Evidence) :
    review check_0929beb286f5_5 e = .matched ↔ confirmed check_0929beb286f5_5 e :=
  matched_iff check_0929beb286f5_5 e
example : tests check_0929beb286f5_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
