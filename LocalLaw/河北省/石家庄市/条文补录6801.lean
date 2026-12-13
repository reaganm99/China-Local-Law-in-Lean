import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第二十条（节选）　排水管理部门具体负责污水排入排水管网许可证的核发和监管。
分工和事项分别核对
-/
def check_8af34adee6d2_20 : Rule :=
  ⟨"排水管理部门", "具体", .responsible, none, "污水排入排水管网许可证的核发和监管"⟩
theorem rule_8af34adee6d2_20 (e : Evidence) :
    review check_8af34adee6d2_20 e = .matched ↔ confirmed check_8af34adee6d2_20 e :=
  matched_iff check_8af34adee6d2_20 e
example : tests check_8af34adee6d2_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
