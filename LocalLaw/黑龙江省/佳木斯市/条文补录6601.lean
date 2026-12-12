import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第十五条（节选）　监督管理职能部门工作人员在文明祭祀管理工作中存在不作为、滥用职权、徇私舞弊等行为，尚不构成犯罪的，由其所在单位或者相关部门依法给予相应处分。
机关承办候选逐项核对
-/
def check_7f0e6b209e7f_15 : Rule :=
  ⟨"监督管理职能部门工作人员在文明祭祀管理工作中存在不作为、滥用职权、徇私舞弊等行为，尚不构成犯罪的，", "其所在单位", "相关部门", "依法给予相应处分"⟩
theorem rule_7f0e6b209e7f_15 (e : Evidence) :
    review check_7f0e6b209e7f_15 e = .found ↔ (e check_7f0e6b209e7f_15).applicable = .yes ∧
      (documented check_7f0e6b209e7f_15 e check_7f0e6b209e7f_15.first ∨ documented check_7f0e6b209e7f_15 e check_7f0e6b209e7f_15.second) :=
  found_iff check_7f0e6b209e7f_15 e
example : tests check_7f0e6b209e7f_15 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第十六条（节选）　公职人员使用违反法律法规或者违背公序良俗的祭祀用品造成不良社会影响的，由其所在单位或者相关部门依法给予相应处分。
机关承办候选逐项核对
-/
def check_7f0e6b209e7f_16 : Rule :=
  ⟨"公职人员使用违反法律法规或者违背公序良俗的祭祀用品造成不良社会影响的，", "其所在单位", "相关部门", "依法给予相应处分"⟩
theorem rule_7f0e6b209e7f_16 (e : Evidence) :
    review check_7f0e6b209e7f_16 e = .found ↔ (e check_7f0e6b209e7f_16).applicable = .yes ∧
      (documented check_7f0e6b209e7f_16 e check_7f0e6b209e7f_16.first ∨ documented check_7f0e6b209e7f_16 e check_7f0e6b209e7f_16.second) :=
  found_iff check_7f0e6b209e7f_16 e
example : tests check_7f0e6b209e7f_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第六十四条（节选）　未达到引入市场化物业管理条件的老旧小区，由街道办事处或者乡（镇）人民政府组织实施环境卫生、秩序维护等基本物业服务，
机关承办候选逐项核对
-/
def check_1e496df3e292_64 : Rule :=
  ⟨"未达到引入市场化物业管理条件的老旧小区，", "街道办事处", "乡（镇）人民政府", "组织实施环境卫生、秩序维护等基本物业服务"⟩
theorem rule_1e496df3e292_64 (e : Evidence) :
    review check_1e496df3e292_64 e = .found ↔ (e check_1e496df3e292_64).applicable = .yes ∧
      (documented check_1e496df3e292_64 e check_1e496df3e292_64.first ∨ documented check_1e496df3e292_64 e check_1e496df3e292_64.second) :=
  found_iff check_1e496df3e292_64 e
example : tests check_1e496df3e292_64 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
