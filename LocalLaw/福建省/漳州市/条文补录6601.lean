import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第三十四条（节选）　违反本条例第二十二条规定，未按照规定办理非道路移动机械编码登记或者未安装定位系统的，由市人民政府生态环境主管部门或者其派出机构责令改正；
机关承办候选逐项核对
-/
def check_63f46cd41419_34 : Rule :=
  ⟨"违反本条例第二十二条规定，未按照规定办理非道路移动机械编码登记或者未安装定位系统的，", "市人民政府生态环境主管部门", "其派出机构", "责令改正"⟩
theorem rule_63f46cd41419_34 (e : Evidence) :
    review check_63f46cd41419_34 e = .found ↔ (e check_63f46cd41419_34).applicable = .yes ∧
      (documented check_63f46cd41419_34 e check_63f46cd41419_34.first ∨ documented check_63f46cd41419_34 e check_63f46cd41419_34.second) :=
  found_iff check_63f46cd41419_34 e
example : tests check_63f46cd41419_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
