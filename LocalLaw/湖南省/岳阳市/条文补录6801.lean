import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第六条（节选）　村民委员会协助乡镇人民政府做好村民住房建设的审查、批准和监管等工作，
分工和事项分别核对
-/
def check_381442d90b91_6 : Rule :=
  ⟨"村民委员会", "", .assist, none, "乡镇人民政府做好村民住房建设的审查、批准和监管等工作"⟩
theorem rule_381442d90b91_6 (e : Evidence) :
    review check_381442d90b91_6 e = .matched ↔ confirmed check_381442d90b91_6 e :=
  matched_iff check_381442d90b91_6 e
example : tests check_381442d90b91_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
