import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第六条（节选）　安岳石刻保护机构具体负责安岳石刻的安全保护、修缮保养、科学研究、价值传播、文化旅游等工作。
分工和事项分别核对
-/
def check_6ddd552e21a3_6 : Rule :=
  ⟨"安岳石刻保护机构", "具体", .responsible, none, "安岳石刻的安全保护、修缮保养、科学研究、价值传播、文化旅游等工作"⟩
theorem rule_6ddd552e21a3_6 (e : Evidence) :
    review check_6ddd552e21a3_6 e = .matched ↔ confirmed check_6ddd552e21a3_6 e :=
  matched_iff check_6ddd552e21a3_6 e
example : tests check_6ddd552e21a3_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
