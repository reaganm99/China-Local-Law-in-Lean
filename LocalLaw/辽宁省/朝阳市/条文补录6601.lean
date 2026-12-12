import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第二十条（节选）　擅自、临时占用绿地不按期退还的，由市行政综合执法部门或者县人民政府绿化行政主管部门责令限期归还、恢复原状，
机关承办候选逐项核对
-/
def check_b64c880e607e_20 : Rule :=
  ⟨"擅自、临时占用绿地不按期退还的，", "市行政综合执法部门", "县人民政府绿化行政主管部门", "责令限期归还、恢复原状"⟩
theorem rule_b64c880e607e_20 (e : Evidence) :
    review check_b64c880e607e_20 e = .found ↔ (e check_b64c880e607e_20).applicable = .yes ∧
      (documented check_b64c880e607e_20 e check_b64c880e607e_20.first ∨ documented check_b64c880e607e_20 e check_b64c880e607e_20.second) :=
  found_iff check_b64c880e607e_20 e
example : tests check_b64c880e607e_20 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第四十二条（节选）　有关部门和单位未按照本条例规定提供公共信用信息的，由其上级主管部门或者社会信用主管部门依照管理权限进行约谈，
机关承办候选逐项核对
-/
def check_a432044acb04_42 : Rule :=
  ⟨"有关部门和单位未按照本条例规定提供公共信用信息的，", "其上级主管部门", "社会信用主管部门", "依照管理权限进行约谈"⟩
theorem rule_a432044acb04_42 (e : Evidence) :
    review check_a432044acb04_42 e = .found ↔ (e check_a432044acb04_42).applicable = .yes ∧
      (documented check_a432044acb04_42 e check_a432044acb04_42.first ∨ documented check_a432044acb04_42 e check_a432044acb04_42.second) :=
  found_iff check_a432044acb04_42 e
example : tests check_a432044acb04_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
