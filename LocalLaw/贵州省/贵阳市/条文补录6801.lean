import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第六条（节选）　村（居）民委员会依法协助做好住房租赁管理相关工作。
分工和事项分别核对
-/
def check_ced654bb83db_6 : Rule :=
  ⟨"村（居）民委员会", "依法", .assist, none, "做好住房租赁管理相关工作"⟩
theorem rule_ced654bb83db_6 (e : Evidence) :
    review check_ced654bb83db_6 e = .matched ↔ confirmed check_ced654bb83db_6 e :=
  matched_iff check_ced654bb83db_6 e
example : tests check_ced654bb83db_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第七条（节选）　村级组织负责本村农村村民住宅建设申请受理、审查和公示，
分工和事项分别核对
-/
def check_bb6772669a0f_7 : Rule :=
  ⟨"村级组织", "", .responsible, none, "本村农村村民住宅建设申请受理、审查和公示"⟩
theorem rule_bb6772669a0f_7 (e : Evidence) :
    review check_bb6772669a0f_7 e = .matched ↔ confirmed check_bb6772669a0f_7 e :=
  matched_iff check_bb6772669a0f_7 e
example : tests check_bb6772669a0f_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第三条（节选）　县级以上人民政府城市市容和环境卫生主管部门，负责本行政区域内城市市容和环境卫生管理工作。
分工和明示地域核对
-/
def check_6b2af3438952_3 : Rule :=
  ⟨"县级以上人民政府城市市容和环境卫生主管部门", "", .responsible, (some "本行政区域内"), "城市市容和环境卫生管理工作"⟩
theorem rule_6b2af3438952_3 (e : Evidence) :
    review check_6b2af3438952_3 e = .matched ↔ confirmed check_6b2af3438952_3 e :=
  matched_iff check_6b2af3438952_3 e
example : tests check_6b2af3438952_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第四条（节选）　贵阳市人民政府城市节水主管部门主管城市计划用水、节约用水工作，
分工和事项分别核对
-/
def check_09ed195d39de_4 : Rule :=
  ⟨"贵阳市人民政府城市节水主管部门", "", .inCharge, none, "城市计划用水、节约用水工作"⟩
theorem rule_09ed195d39de_4 (e : Evidence) :
    review check_09ed195d39de_4 e = .matched ↔ confirmed check_09ed195d39de_4 e :=
  matched_iff check_09ed195d39de_4 e
example : tests check_09ed195d39de_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第三条（节选）　住房城乡建设主管部门所属的建设工程安全生产监督管理机构，负责本行政区域内建设工程安全生产的具体监督管理工作。
分工和明示地域核对
-/
def check_922c6e07c633_3 : Rule :=
  ⟨"住房城乡建设主管部门所属的建设工程安全生产监督管理机构", "", .responsible, (some "本行政区域内"), "建设工程安全生产的具体监督管理工作"⟩
theorem rule_922c6e07c633_3 (e : Evidence) :
    review check_922c6e07c633_3 e = .matched ↔ confirmed check_922c6e07c633_3 e :=
  matched_iff check_922c6e07c633_3 e
example : tests check_922c6e07c633_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
