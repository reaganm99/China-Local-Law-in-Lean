import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第二十二条（节选）　市人民政府提出的法规案，由市级有关部门或者人民团体负责起草；
机关承办候选逐项核对
-/
def check_27c17fb32b75_22 : Rule :=
  ⟨"市人民政府提出的法规案，", "市级有关部门", "人民团体", "负责起草"⟩
theorem rule_27c17fb32b75_22 (e : Evidence) :
    review check_27c17fb32b75_22 e = .found ↔ (e check_27c17fb32b75_22).applicable = .yes ∧
      (documented check_27c17fb32b75_22 e check_27c17fb32b75_22.first ∨ documented check_27c17fb32b75_22 e check_27c17fb32b75_22.second) :=
  found_iff check_27c17fb32b75_22 e
example : tests check_27c17fb32b75_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第八条（节选）　责任区跨管辖区域或者责任区不明确的，由共同的上一级人民政府或者市容环境卫生行政主管部门确定。
机关承办候选逐项核对
-/
def check_e4c724de63d9_8 : Rule :=
  ⟨"责任区跨管辖区域或者责任区不明确的，", "共同的上一级人民政府", "市容环境卫生行政主管部门", "确定"⟩
theorem rule_e4c724de63d9_8 (e : Evidence) :
    review check_e4c724de63d9_8 e = .found ↔ (e check_e4c724de63d9_8).applicable = .yes ∧
      (documented check_e4c724de63d9_8 e check_e4c724de63d9_8.first ∨ documented check_e4c724de63d9_8 e check_e4c724de63d9_8.second) :=
  found_iff check_e4c724de63d9_8 e
example : tests check_e4c724de63d9_8 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
