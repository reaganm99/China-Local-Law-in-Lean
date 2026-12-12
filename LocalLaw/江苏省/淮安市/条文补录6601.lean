import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第十七条（节选）　没有物业服务人的，由住宅小区所在地的镇人民政府或者街道办事处确定管理责任人。
机关承办候选逐项核对
-/
def check_34dc7f8cd778_17 : Rule :=
  ⟨"没有物业服务人的，", "住宅小区所在地的镇人民政府", "街道办事处", "确定管理责任人"⟩
theorem rule_34dc7f8cd778_17 (e : Evidence) :
    review check_34dc7f8cd778_17 e = .found ↔ (e check_34dc7f8cd778_17).applicable = .yes ∧
      (documented check_34dc7f8cd778_17 e check_34dc7f8cd778_17.first ∨ documented check_34dc7f8cd778_17 e check_34dc7f8cd778_17.second) :=
  found_iff check_34dc7f8cd778_17 e
example : tests check_34dc7f8cd778_17 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
