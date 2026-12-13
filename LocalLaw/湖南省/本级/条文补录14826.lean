import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第二十六条（节选）　产权属于国有的，由乡镇人民政府或者上级人民政府主管部门管理。
机关承办候选逐项核对
-/
def check_a3165bd450e6_26 : Rule :=
  ⟨"产权属于国有的，", "乡镇人民政府", "上级人民政府主管部门", "管理"⟩
theorem rule_a3165bd450e6_26 (e : Evidence) :
    review check_a3165bd450e6_26 e = .found ↔ (e check_a3165bd450e6_26).applicable = .yes ∧
      (documented check_a3165bd450e6_26 e check_a3165bd450e6_26.first ∨ documented check_a3165bd450e6_26 e check_a3165bd450e6_26.second) :=
  found_iff check_a3165bd450e6_26 e
example : tests check_a3165bd450e6_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
