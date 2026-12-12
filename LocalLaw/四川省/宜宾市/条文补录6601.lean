import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第四十九条（节选）　相关主管部门及其工作人员在地下管线管理工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，由其上级机关或者监察机关依法处理。
机关承办候选逐项核对
-/
def check_5791222809b9_49 : Rule :=
  ⟨"相关主管部门及其工作人员在地下管线管理工作中滥用职权、玩忽职守、徇私舞弊或者不履行法定职责的，", "其上级机关", "监察机关", "依法处理"⟩
theorem rule_5791222809b9_49 (e : Evidence) :
    review check_5791222809b9_49 e = .found ↔ (e check_5791222809b9_49).applicable = .yes ∧
      (documented check_5791222809b9_49 e check_5791222809b9_49.first ∨ documented check_5791222809b9_49 e check_5791222809b9_49.second) :=
  found_iff check_5791222809b9_49 e
example : tests check_5791222809b9_49 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
