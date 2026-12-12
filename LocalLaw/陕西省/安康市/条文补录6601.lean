import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第四十三条（节选）　仍不公开的，由物业所在地街道办事处或者镇人民政府责令公开。
机关承办候选逐项核对
-/
def check_653562bb8a03_43 : Rule :=
  ⟨"仍不公开的，", "物业所在地街道办事处", "镇人民政府", "责令公开"⟩
theorem rule_653562bb8a03_43 (e : Evidence) :
    review check_653562bb8a03_43 e = .found ↔ (e check_653562bb8a03_43).applicable = .yes ∧
      (documented check_653562bb8a03_43 e check_653562bb8a03_43.first ∨ documented check_653562bb8a03_43 e check_653562bb8a03_43.second) :=
  found_iff check_653562bb8a03_43 e
example : tests check_653562bb8a03_43 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第四十八条（节选）　业主大会、业主委员会或者物业管理委员会工作经费从物业服务区域公共收益中支出，具体额度由业主委员会或者物业管理委员会提出预算，
机关承办候选逐项核对
-/
def check_653562bb8a03_48 : Rule :=
  ⟨"业主大会、业主委员会或者物业管理委员会工作经费从物业服务区域公共收益中支出，具体额度", "业主委员会", "物业管理委员会", "提出预算"⟩
theorem rule_653562bb8a03_48 (e : Evidence) :
    review check_653562bb8a03_48 e = .found ↔ (e check_653562bb8a03_48).applicable = .yes ∧
      (documented check_653562bb8a03_48 e check_653562bb8a03_48.first ∨ documented check_653562bb8a03_48 e check_653562bb8a03_48.second) :=
  found_iff check_653562bb8a03_48 e
example : tests check_653562bb8a03_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
