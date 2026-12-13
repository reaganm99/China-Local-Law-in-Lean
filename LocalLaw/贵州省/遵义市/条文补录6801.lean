import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第十七条（节选）　市人民政府组织编制历史文化名城、历史文化街区保护规划，
分工和事项分别核对
-/
def check_44cd8f29d895_17 : Rule :=
  ⟨"市人民政府", "", .organize, none, "编制历史文化名城、历史文化街区保护规划"⟩
theorem rule_44cd8f29d895_17 (e : Evidence) :
    review check_44cd8f29d895_17 e = .matched ↔ confirmed check_44cd8f29d895_17 e :=
  matched_iff check_44cd8f29d895_17 e
example : tests check_44cd8f29d895_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第九条（节选）　市林业主管部门组织编制凤凰山公园总体规划、专项规划和详细规划，
分工和事项分别核对
-/
def check_7f17e2c29315_9 : Rule :=
  ⟨"市林业主管部门", "", .organize, none, "编制凤凰山公园总体规划、专项规划和详细规划"⟩
theorem rule_7f17e2c29315_9 (e : Evidence) :
    review check_7f17e2c29315_9 e = .matched ↔ confirmed check_7f17e2c29315_9 e :=
  matched_iff check_7f17e2c29315_9 e
example : tests check_7f17e2c29315_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
