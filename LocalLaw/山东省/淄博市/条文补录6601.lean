import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第四十七条（节选）　违反本条例第二十二条第三款规定，监理单位未按规定对地下管线建设工程监理的，由住房城乡建设行政主管部门或者相关行业管理部门依照法律、法规的有关规定实施处罚。
机关承办候选逐项核对
-/
def check_c7fd25d443ef_47 : Rule :=
  ⟨"违反本条例第二十二条第三款规定，监理单位未按规定对地下管线建设工程监理的，", "住房城乡建设行政主管部门", "相关行业管理部门", "依照法律、法规的有关规定实施处罚"⟩
theorem rule_c7fd25d443ef_47 (e : Evidence) :
    review check_c7fd25d443ef_47 e = .found ↔ (e check_c7fd25d443ef_47).applicable = .yes ∧
      (documented check_c7fd25d443ef_47 e check_c7fd25d443ef_47.first ∨ documented check_c7fd25d443ef_47 e check_c7fd25d443ef_47.second) :=
  found_iff check_c7fd25d443ef_47 e
example : tests check_c7fd25d443ef_47 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
