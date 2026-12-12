import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第七十一条（节选）　违反本条例规定，擅自改变公共养老服务设施用途的，由有关主管部门或者所在地人民政府责令改正；
机关承办候选逐项核对
-/
def check_55da72512b7b_71 : Rule :=
  ⟨"违反本条例规定，擅自改变公共养老服务设施用途的，", "有关主管部门", "所在地人民政府", "责令改正"⟩
theorem rule_55da72512b7b_71 (e : Evidence) :
    review check_55da72512b7b_71 e = .found ↔ (e check_55da72512b7b_71).applicable = .yes ∧
      (documented check_55da72512b7b_71 e check_55da72512b7b_71.first ∨ documented check_55da72512b7b_71 e check_55da72512b7b_71.second) :=
  found_iff check_55da72512b7b_71 e
example : tests check_55da72512b7b_71 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
