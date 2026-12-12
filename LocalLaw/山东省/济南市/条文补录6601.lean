import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第二十七条（节选）　本条例规定的行政处罚，由行业主管部门或者有关部门按照职责分工实施。
机关承办候选逐项核对
-/
def check_d69e5555fb81_27 : Rule :=
  ⟨"本条例规定的行政处罚，", "行业主管部门", "有关部门", "按照职责分工实施"⟩
theorem rule_d69e5555fb81_27 (e : Evidence) :
    review check_d69e5555fb81_27 e = .found ↔ (e check_d69e5555fb81_27).applicable = .yes ∧
      (documented check_d69e5555fb81_27 e check_d69e5555fb81_27.first ∨ documented check_d69e5555fb81_27 e check_d69e5555fb81_27.second) :=
  found_iff check_d69e5555fb81_27 e
example : tests check_d69e5555fb81_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
