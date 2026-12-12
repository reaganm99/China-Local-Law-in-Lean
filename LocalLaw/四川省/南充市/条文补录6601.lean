import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第二十三条（节选）　生活垃圾的收集、运输、处置，由环境卫生主管部门或者镇（乡）人民政府统一组织。
机关承办候选逐项核对
-/
def check_421bb1e539e8_23 : Rule :=
  ⟨"生活垃圾的收集、运输、处置，", "环境卫生主管部门", "镇（乡）人民政府", "统一组织"⟩
theorem rule_421bb1e539e8_23 (e : Evidence) :
    review check_421bb1e539e8_23 e = .found ↔ (e check_421bb1e539e8_23).applicable = .yes ∧
      (documented check_421bb1e539e8_23 e check_421bb1e539e8_23.first ∨ documented check_421bb1e539e8_23 e check_421bb1e539e8_23.second) :=
  found_iff check_421bb1e539e8_23 e
example : tests check_421bb1e539e8_23 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
