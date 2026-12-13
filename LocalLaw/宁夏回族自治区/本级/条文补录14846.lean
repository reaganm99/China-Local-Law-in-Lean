import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三十三条（节选）　本条例规定的行政处罚，由产品质量监督管理部门或者工商行政管理部门依照各自的职权范围决定。
机关承办候选逐项核对
-/
def check_1b117e7da3da_33 : Rule :=
  ⟨"本条例规定的行政处罚，", "产品质量监督管理部门", "工商行政管理部门", "依照各自的职权范围决定"⟩
theorem rule_1b117e7da3da_33 (e : Evidence) :
    review check_1b117e7da3da_33 e = .found ↔ (e check_1b117e7da3da_33).applicable = .yes ∧
      (documented check_1b117e7da3da_33 e check_1b117e7da3da_33.first ∨ documented check_1b117e7da3da_33 e check_1b117e7da3da_33.second) :=
  found_iff check_1b117e7da3da_33 e
example : tests check_1b117e7da3da_33 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第二十一条（节选）　统计人员参与篡改、编造虚假统计资料的，由其所在单位或者上级主管部门依法给予行政处分。
机关承办候选逐项核对
-/
def check_08ed4e88bc27_21 : Rule :=
  ⟨"统计人员参与篡改、编造虚假统计资料的，", "其所在单位", "上级主管部门", "依法给予行政处分"⟩
theorem rule_08ed4e88bc27_21 (e : Evidence) :
    review check_08ed4e88bc27_21 e = .found ↔ (e check_08ed4e88bc27_21).applicable = .yes ∧
      (documented check_08ed4e88bc27_21 e check_08ed4e88bc27_21.first ∨ documented check_08ed4e88bc27_21 e check_08ed4e88bc27_21.second) :=
  found_iff check_08ed4e88bc27_21 e
example : tests check_08ed4e88bc27_21 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
