import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五十二条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会组成人员的职务相应撤销，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_62d3c5eccecc_52 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_62d3c5eccecc_52 (e : Evidence) :
    review check_62d3c5eccecc_52 e = .found ↔ (e check_62d3c5eccecc_52).applicable = .yes ∧
      (documented check_62d3c5eccecc_52 e check_62d3c5eccecc_52.first ∨ documented check_62d3c5eccecc_52 e check_62d3c5eccecc_52.second) :=
  found_iff check_62d3c5eccecc_52 e
example : tests check_62d3c5eccecc_52 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第六十八条（节选）　违反本条例规定，擅自改变公共养老服务设施用途的，由民政部门或者所在地人民政府责令改正；
机关承办候选逐项核对
-/
def check_76b65bc62918_68 : Rule :=
  ⟨"违反本条例规定，擅自改变公共养老服务设施用途的，", "民政部门", "所在地人民政府", "责令改正"⟩
theorem rule_76b65bc62918_68 (e : Evidence) :
    review check_76b65bc62918_68 e = .found ↔ (e check_76b65bc62918_68).applicable = .yes ∧
      (documented check_76b65bc62918_68 e check_76b65bc62918_68.first ∨ documented check_76b65bc62918_68 e check_76b65bc62918_68.second) :=
  found_iff check_76b65bc62918_68 e
example : tests check_76b65bc62918_68 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
