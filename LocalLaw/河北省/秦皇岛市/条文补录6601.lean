import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第三十五条（节选）　尚未聘用物业服务人的老旧小区，应当由镇人民政府或者街道办事处组织协调共有排水设施的维护管理，
机关承办候选逐项核对
-/
def check_fad214dbd945_35 : Rule :=
  ⟨"尚未聘用物业服务人的老旧小区，应当", "镇人民政府", "街道办事处", "组织协调共有排水设施的维护管理"⟩
theorem rule_fad214dbd945_35 (e : Evidence) :
    review check_fad214dbd945_35 e = .found ↔ (e check_fad214dbd945_35).applicable = .yes ∧
      (documented check_fad214dbd945_35 e check_fad214dbd945_35.first ∨ documented check_fad214dbd945_35 e check_fad214dbd945_35.second) :=
  found_iff check_fad214dbd945_35 e
example : tests check_fad214dbd945_35 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
