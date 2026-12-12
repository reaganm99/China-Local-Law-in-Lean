import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第三十条（节选）　城市道路、桥梁、广场、花坛、绿地等公共场所的夜景灯饰照明设施，由市容市貌主管部门或者产权单位管理。
机关承办候选逐项核对
-/
def check_acb4bdf41d93_30 : Rule :=
  ⟨"城市道路、桥梁、广场、花坛、绿地等公共场所的夜景灯饰照明设施，", "市容市貌主管部门", "产权单位", "管理"⟩
theorem rule_acb4bdf41d93_30 (e : Evidence) :
    review check_acb4bdf41d93_30 e = .found ↔ (e check_acb4bdf41d93_30).applicable = .yes ∧
      (documented check_acb4bdf41d93_30 e check_acb4bdf41d93_30.first ∨ documented check_acb4bdf41d93_30 e check_acb4bdf41d93_30.second) :=
  found_iff check_acb4bdf41d93_30 e
example : tests check_acb4bdf41d93_30 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
