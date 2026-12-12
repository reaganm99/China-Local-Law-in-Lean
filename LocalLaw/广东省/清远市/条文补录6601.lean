import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第二十七条（节选）　业主代表的具体人数由街道办事处或者乡镇人民政府根据物业管理区域规模、物业类型、业主户数等因素确定。
机关承办候选逐项核对
-/
def check_5f4a28452e50_27 : Rule :=
  ⟨"业主代表的具体人数", "街道办事处", "乡镇人民政府", "根据物业管理区域规模、物业类型、业主户数等因素确定"⟩
theorem rule_5f4a28452e50_27 (e : Evidence) :
    review check_5f4a28452e50_27 e = .found ↔ (e check_5f4a28452e50_27).applicable = .yes ∧
      (documented check_5f4a28452e50_27 e check_5f4a28452e50_27.first ∨ documented check_5f4a28452e50_27 e check_5f4a28452e50_27.second) :=
  found_iff check_5f4a28452e50_27 e
example : tests check_5f4a28452e50_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
