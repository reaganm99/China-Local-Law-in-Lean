import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第六条（节选）　市自然资源和规划主管部门负责组织有关方面专家，
分工和事项分别核对
-/
def check_bf198918c95b_6 : Rule :=
  ⟨"市自然资源和规划主管部门", "", .responsible, none, "组织有关方面专家"⟩
theorem rule_bf198918c95b_6 (e : Evidence) :
    review check_bf198918c95b_6 e = .matched ↔ confirmed check_bf198918c95b_6 e :=
  matched_iff check_bf198918c95b_6 e
example : tests check_bf198918c95b_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第五条（节选）　居民委员会协助街道办事处、镇人民政府开展社区管理以及社区服务中与物业管理有关的工作，
分工和事项分别核对
-/
def check_6a0924ef5b6d_5 : Rule :=
  ⟨"居民委员会", "", .assist, none, "街道办事处、镇人民政府开展社区管理以及社区服务中与物业管理有关的工作"⟩
theorem rule_6a0924ef5b6d_5 (e : Evidence) :
    review check_6a0924ef5b6d_5 e = .matched ↔ confirmed check_6a0924ef5b6d_5 e :=
  matched_iff check_6a0924ef5b6d_5 e
example : tests check_6a0924ef5b6d_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第四条（节选）　市和区县绩效管理工作机构具体负责本行政区域内绩效管理工作。
分工和明示地域核对
-/
def check_183554a0a20c_4 : Rule :=
  ⟨"市和区县绩效管理工作机构", "具体", .responsible, (some "本行政区域内"), "绩效管理工作"⟩
theorem rule_183554a0a20c_4 (e : Evidence) :
    review check_183554a0a20c_4 e = .matched ↔ confirmed check_183554a0a20c_4 e :=
  matched_iff check_183554a0a20c_4 e
example : tests check_183554a0a20c_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
