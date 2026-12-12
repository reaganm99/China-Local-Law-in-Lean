import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第二十条（节选）　违反本办法规定的，由园林绿化主管部门或者有关主管部门依法予以处罚。
机关承办候选逐项核对
-/
def check_6ed1ba1ef240_20 : Rule :=
  ⟨"违反本办法规定的，", "园林绿化主管部门", "有关主管部门", "依法予以处罚"⟩
theorem rule_6ed1ba1ef240_20 (e : Evidence) :
    review check_6ed1ba1ef240_20 e = .found ↔ (e check_6ed1ba1ef240_20).applicable = .yes ∧
      (documented check_6ed1ba1ef240_20 e check_6ed1ba1ef240_20.first ∨ documented check_6ed1ba1ef240_20 e check_6ed1ba1ef240_20.second) :=
  found_iff check_6ed1ba1ef240_20 e
example : tests check_6ed1ba1ef240_20 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第二十六条（节选）　违反本条例规定的，由城市客运管理机构或者有关主管部门依法予以处罚。
机关承办候选逐项核对
-/
def check_77ce5fab741e_26 : Rule :=
  ⟨"违反本条例规定的，", "城市客运管理机构", "有关主管部门", "依法予以处罚"⟩
theorem rule_77ce5fab741e_26 (e : Evidence) :
    review check_77ce5fab741e_26 e = .found ↔ (e check_77ce5fab741e_26).applicable = .yes ∧
      (documented check_77ce5fab741e_26 e check_77ce5fab741e_26.first ∨ documented check_77ce5fab741e_26 e check_77ce5fab741e_26.second) :=
  found_iff check_77ce5fab741e_26 e
example : tests check_77ce5fab741e_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第二十四条（节选）　违反本办法第十三条第三款、第十五条第一款规定的，由水行政主管部门或者环境保护行政管理部门按照职责对水库管理单位，
机关承办候选逐项核对
-/
def check_b13b2f2ff1ec_24 : Rule :=
  ⟨"违反本办法第十三条第三款、第十五条第一款规定的，", "水行政主管部门", "环境保护行政管理部门", "按照职责对水库管理单位"⟩
theorem rule_b13b2f2ff1ec_24 (e : Evidence) :
    review check_b13b2f2ff1ec_24 e = .found ↔ (e check_b13b2f2ff1ec_24).applicable = .yes ∧
      (documented check_b13b2f2ff1ec_24 e check_b13b2f2ff1ec_24.first ∨ documented check_b13b2f2ff1ec_24 e check_b13b2f2ff1ec_24.second) :=
  found_iff check_b13b2f2ff1ec_24 e
example : tests check_b13b2f2ff1ec_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
