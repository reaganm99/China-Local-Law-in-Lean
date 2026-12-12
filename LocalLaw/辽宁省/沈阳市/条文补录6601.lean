import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第二十二条（节选）　城市道路与铁路平面交叉部位，以铁路道口两侧钢轨外距二米处为界，界限以外由市政设施行政主管部门或者有关产权单位负责养护、维修。
机关承办候选逐项核对
-/
def check_986a460e49dd_22 : Rule :=
  ⟨"城市道路与铁路平面交叉部位，以铁路道口两侧钢轨外距二米处为界，界限以外", "市政设施行政主管部门", "有关产权单位", "负责养护、维修"⟩
theorem rule_986a460e49dd_22 (e : Evidence) :
    review check_986a460e49dd_22 e = .found ↔ (e check_986a460e49dd_22).applicable = .yes ∧
      (documented check_986a460e49dd_22 e check_986a460e49dd_22.first ∨ documented check_986a460e49dd_22 e check_986a460e49dd_22.second) :=
  found_iff check_986a460e49dd_22 e
example : tests check_986a460e49dd_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第四十五条（节选）　有关部门和单位未按照本条例规定提供公共信用信息的，由其上级主管部门或者发展改革主管部门依照管理权限进行约谈，
机关承办候选逐项核对
-/
def check_7964b1f8de6f_45 : Rule :=
  ⟨"有关部门和单位未按照本条例规定提供公共信用信息的，", "其上级主管部门", "发展改革主管部门", "依照管理权限进行约谈"⟩
theorem rule_7964b1f8de6f_45 (e : Evidence) :
    review check_7964b1f8de6f_45 e = .found ↔ (e check_7964b1f8de6f_45).applicable = .yes ∧
      (documented check_7964b1f8de6f_45 e check_7964b1f8de6f_45.first ∨ documented check_7964b1f8de6f_45 e check_7964b1f8de6f_45.second) :=
  found_iff check_7964b1f8de6f_45 e
example : tests check_7964b1f8de6f_45 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
