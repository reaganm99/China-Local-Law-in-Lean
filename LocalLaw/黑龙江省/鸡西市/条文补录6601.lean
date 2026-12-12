import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第十三条（节选）　国家机关及其工作人员在文明祭祀管理工作中不作为、滥用职权、徇私舞弊的，由其所在单位或者有关部门依法依规处理。
机关承办候选逐项核对
-/
def check_9d5192c0df9d_13 : Rule :=
  ⟨"国家机关及其工作人员在文明祭祀管理工作中不作为、滥用职权、徇私舞弊的，", "其所在单位", "有关部门", "依法依规处理"⟩
theorem rule_9d5192c0df9d_13 (e : Evidence) :
    review check_9d5192c0df9d_13 e = .found ↔ (e check_9d5192c0df9d_13).applicable = .yes ∧
      (documented check_9d5192c0df9d_13 e check_9d5192c0df9d_13.first ∨ documented check_9d5192c0df9d_13 e check_9d5192c0df9d_13.second) :=
  found_iff check_9d5192c0df9d_13 e
example : tests check_9d5192c0df9d_13 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文节选
第十六条（节选）　有关单位及其工作人员在文明行为促进工作中不履行职责或者滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者有关部门依法依规处理。
机关承办候选逐项核对
-/
def check_f006f1565eb7_16 : Rule :=
  ⟨"有关单位及其工作人员在文明行为促进工作中不履行职责或者滥用职权、玩忽职守、徇私舞弊的，", "其所在单位", "有关部门", "依法依规处理"⟩
theorem rule_f006f1565eb7_16 (e : Evidence) :
    review check_f006f1565eb7_16 e = .found ↔ (e check_f006f1565eb7_16).applicable = .yes ∧
      (documented check_f006f1565eb7_16 e check_f006f1565eb7_16.first ∨ documented check_f006f1565eb7_16 e check_f006f1565eb7_16.second) :=
  found_iff check_f006f1565eb7_16 e
example : tests check_f006f1565eb7_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《鸡西市防御雷电灾害管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d225125c01bef
原文节选
第十六条（节选）　有关机构和部门工作人员在防御雷电灾害工作中违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，由所在单位或者相关部门依法依规予以处理。
机关承办候选逐项核对
-/
def check_b8e60fc5a8aa_16 : Rule :=
  ⟨"有关机构和部门工作人员在防御雷电灾害工作中违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，", "所在单位", "相关部门", "依法依规予以处理"⟩
theorem rule_b8e60fc5a8aa_16 (e : Evidence) :
    review check_b8e60fc5a8aa_16 e = .found ↔ (e check_b8e60fc5a8aa_16).applicable = .yes ∧
      (documented check_b8e60fc5a8aa_16 e check_b8e60fc5a8aa_16.first ∨ documented check_b8e60fc5a8aa_16 e check_b8e60fc5a8aa_16.second) :=
  found_iff check_b8e60fc5a8aa_16 e
example : tests check_b8e60fc5a8aa_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
