import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第二十条（节选）　道路、排水、公园、绿地、广场、停车场、坑塘、河湖、湿地等基础设施项目的海绵城市设施，由各项目管理单位或者相关行业主管部门负责运行维护。
机关承办候选逐项核对
-/
def check_8e637a517c4f_20 : Rule :=
  ⟨"道路、排水、公园、绿地、广场、停车场、坑塘、河湖、湿地等基础设施项目的海绵城市设施，", "各项目管理单位", "相关行业主管部门", "负责运行维护"⟩
theorem rule_8e637a517c4f_20 (e : Evidence) :
    review check_8e637a517c4f_20 e = .found ↔ (e check_8e637a517c4f_20).applicable = .yes ∧
      (documented check_8e637a517c4f_20 e check_8e637a517c4f_20.first ∨ documented check_8e637a517c4f_20 e check_8e637a517c4f_20.second) :=
  found_iff check_8e637a517c4f_20 e
example : tests check_8e637a517c4f_20 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
