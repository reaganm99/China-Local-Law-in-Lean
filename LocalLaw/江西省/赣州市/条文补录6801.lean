import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第五条（节选）　县级以上人民政府城市管理委员会，负责对城市管理工作的组织指导、监督检查和考核奖惩，
分工和事项分别核对
-/
def check_cbe634df6daf_5 : Rule :=
  ⟨"县级以上人民政府城市管理委员会", "", .responsible, none, "对城市管理工作的组织指导、监督检查和考核奖惩"⟩
theorem rule_cbe634df6daf_5 (e : Evidence) :
    review check_cbe634df6daf_5 e = .matched ↔ confirmed check_cbe634df6daf_5 e :=
  matched_iff check_cbe634df6daf_5 e
example : tests check_cbe634df6daf_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
