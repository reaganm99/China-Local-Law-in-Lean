import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第四十八条（节选）　违反本条例规定，违规搭建生产生活用房、畜禽养殖圈舍，私自扩建庭院的，由乡（镇）人民政府或者街道办事处责令限期改正；
机关承办候选逐项核对
-/
def check_b649b4c03e2e_48 : Rule :=
  ⟨"违反本条例规定，违规搭建生产生活用房、畜禽养殖圈舍，私自扩建庭院的，", "乡（镇）人民政府", "街道办事处", "责令限期改正"⟩
theorem rule_b649b4c03e2e_48 (e : Evidence) :
    review check_b649b4c03e2e_48 e = .found ↔ (e check_b649b4c03e2e_48).applicable = .yes ∧
      (documented check_b649b4c03e2e_48 e check_b649b4c03e2e_48.first ∨ documented check_b649b4c03e2e_48 e check_b649b4c03e2e_48.second) :=
  found_iff check_b649b4c03e2e_48 e
example : tests check_b649b4c03e2e_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
