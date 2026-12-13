import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第六十一条（节选）　市人民代表大会常务委员会法制工作机构负责对地方性法规有关具体问题的询问进行研究，
分工和事项分别核对
-/
def check_ff11cf0aafc1_61 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "", .responsible, none, "对地方性法规有关具体问题的询问进行研究"⟩
theorem rule_ff11cf0aafc1_61 (e : Evidence) :
    review check_ff11cf0aafc1_61 e = .matched ↔ confirmed check_ff11cf0aafc1_61 e :=
  matched_iff check_ff11cf0aafc1_61 e
example : tests check_ff11cf0aafc1_61 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第四条（节选）　村（居）民委员会协助做好武山旋鼓舞保护传承工作。
分工和事项分别核对
-/
def check_d69c52f8a0f0_4 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "做好武山旋鼓舞保护传承工作"⟩
theorem rule_d69c52f8a0f0_4 (e : Evidence) :
    review check_d69c52f8a0f0_4 e = .matched ↔ confirmed check_d69c52f8a0f0_4 e :=
  matched_iff check_d69c52f8a0f0_4 e
example : tests check_d69c52f8a0f0_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
