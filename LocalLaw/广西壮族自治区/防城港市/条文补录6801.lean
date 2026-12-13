import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第七条（节选）　交通运输主管部门负责会同财政、价格、审计等主管部门建立规范的运营企业成本费用评价监审制度，
分工和事项分别核对
-/
def check_3ef4a50c3a1c_7 : Rule :=
  ⟨"交通运输主管部门", "", .responsible, none, "会同财政、价格、审计等主管部门建立规范的运营企业成本费用评价监审制度"⟩
theorem rule_3ef4a50c3a1c_7 (e : Evidence) :
    review check_3ef4a50c3a1c_7 e = .matched ↔ confirmed check_3ef4a50c3a1c_7 e :=
  matched_iff check_3ef4a50c3a1c_7 e
example : tests check_3ef4a50c3a1c_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第七条（节选）　村（居）民委员会协助乡镇人民政府、街道办事处做好建筑垃圾的管理和宣传工作，
分工和事项分别核对
-/
def check_896600d8b3fc_7 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "乡镇人民政府、街道办事处做好建筑垃圾的管理和宣传工作"⟩
theorem rule_896600d8b3fc_7 (e : Evidence) :
    review check_896600d8b3fc_7 e = .matched ↔ confirmed check_896600d8b3fc_7 e :=
  matched_iff check_896600d8b3fc_7 e
example : tests check_896600d8b3fc_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
