import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第六条（节选）　村民委员会协助乡（镇）人民政府做好村庄规划、宅基地申请审查和农村住房质量安全的管理工作，
分工和事项分别核对
-/
def check_f78c0f63a0fc_6 : Rule :=
  ⟨"村民委员会", "", .assist, none, "乡（镇）人民政府做好村庄规划、宅基地申请审查和农村住房质量安全的管理工作"⟩
theorem rule_f78c0f63a0fc_6 (e : Evidence) :
    review check_f78c0f63a0fc_6 e = .matched ↔ confirmed check_f78c0f63a0fc_6 e :=
  matched_iff check_f78c0f63a0fc_6 e
example : tests check_f78c0f63a0fc_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第六条（节选）　居民委员会协助街道办事处或者乡（镇）人民政府建立社区服务、管理措施和机制，
分工和事项分别核对
-/
def check_e39cb1f0f207_6 : Rule :=
  ⟨"居民委员会", "", .assist, none, "街道办事处或者乡（镇）人民政府建立社区服务、管理措施和机制"⟩
theorem rule_e39cb1f0f207_6 (e : Evidence) :
    review check_e39cb1f0f207_6 e = .matched ↔ confirmed check_e39cb1f0f207_6 e :=
  matched_iff check_e39cb1f0f207_6 e
example : tests check_e39cb1f0f207_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
