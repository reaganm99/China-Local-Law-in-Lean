import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第二十条（节选）　违反本条例第十二条第一项规定，在草原禁牧区、休牧期放牧的，由苏木乡镇人民政府或者街道办事处责令改正，
机关承办候选逐项核对
-/
def check_eb9d6bd10dd5_20 : Rule :=
  ⟨"违反本条例第十二条第一项规定，在草原禁牧区、休牧期放牧的，", "苏木乡镇人民政府", "街道办事处", "责令改正"⟩
theorem rule_eb9d6bd10dd5_20 (e : Evidence) :
    review check_eb9d6bd10dd5_20 e = .found ↔ (e check_eb9d6bd10dd5_20).applicable = .yes ∧
      (documented check_eb9d6bd10dd5_20 e check_eb9d6bd10dd5_20.first ∨ documented check_eb9d6bd10dd5_20 e check_eb9d6bd10dd5_20.second) :=
  found_iff check_eb9d6bd10dd5_20 e
example : tests check_eb9d6bd10dd5_20 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
