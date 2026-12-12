import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第六十八条（节选）　安全生产执法人员，在安全生产监督管理工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假或者未依法履行安全生产监督管理责任的，由其所在单位或者监察机关依法处理；
机关承办候选逐项核对
-/
def check_0919c8706069_68 : Rule :=
  ⟨"安全生产执法人员，在安全生产监督管理工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假或者未依法履行安全生产监督管理责任的，", "其所在单位", "监察机关", "依法处理"⟩
theorem rule_0919c8706069_68 (e : Evidence) :
    review check_0919c8706069_68 e = .found ↔ (e check_0919c8706069_68).applicable = .yes ∧
      (documented check_0919c8706069_68 e check_0919c8706069_68.first ∨ documented check_0919c8706069_68 e check_0919c8706069_68.second) :=
  found_iff check_0919c8706069_68 e
example : tests check_0919c8706069_68 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第五十一条（节选）　有关部门及其工作人员在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊或者不作为的，由其所在单位或者监察机关依法处理；
机关承办候选逐项核对
-/
def check_cee220edd7db_51 : Rule :=
  ⟨"有关部门及其工作人员在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊或者不作为的，", "其所在单位", "监察机关", "依法处理"⟩
theorem rule_cee220edd7db_51 (e : Evidence) :
    review check_cee220edd7db_51 e = .found ↔ (e check_cee220edd7db_51).applicable = .yes ∧
      (documented check_cee220edd7db_51 e check_cee220edd7db_51.first ∨ documented check_cee220edd7db_51 e check_cee220edd7db_51.second) :=
  found_iff check_cee220edd7db_51 e
example : tests check_cee220edd7db_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
