import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第十三条（节选）　因建设单位注销或有关单位不配合提供业主清册等文件资料的，经业主大会筹备组申请，由街道办事处或者镇人民政府协调区人民政府不动产行政主管等有关部门无偿提供。
机关承办候选逐项核对
-/
def check_d79d5dd38fd4_13 : Rule :=
  ⟨"因建设单位注销或有关单位不配合提供业主清册等文件资料的，经业主大会筹备组申请，", "街道办事处", "镇人民政府", "协调区人民政府不动产行政主管等有关部门无偿提供"⟩
theorem rule_d79d5dd38fd4_13 (e : Evidence) :
    review check_d79d5dd38fd4_13 e = .found ↔ (e check_d79d5dd38fd4_13).applicable = .yes ∧
      (documented check_d79d5dd38fd4_13 e check_d79d5dd38fd4_13.first ∨ documented check_d79d5dd38fd4_13 e check_d79d5dd38fd4_13.second) :=
  found_iff check_d79d5dd38fd4_13 e
example : tests check_d79d5dd38fd4_13 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第五十二条（节选）　物业管理区域内，有业主委员会或者物业管理委员会的，由业主委员会或者物业管理委员会依法组织全体业主制定紧急维修或日常保养方案；
机关承办候选逐项核对
-/
def check_d79d5dd38fd4_52 : Rule :=
  ⟨"物业管理区域内，有业主委员会或者物业管理委员会的，", "业主委员会", "物业管理委员会", "依法组织全体业主制定紧急维修或日常保养方案"⟩
theorem rule_d79d5dd38fd4_52 (e : Evidence) :
    review check_d79d5dd38fd4_52 e = .found ↔ (e check_d79d5dd38fd4_52).applicable = .yes ∧
      (documented check_d79d5dd38fd4_52 e check_d79d5dd38fd4_52.first ∨ documented check_d79d5dd38fd4_52 e check_d79d5dd38fd4_52.second) :=
  found_iff check_d79d5dd38fd4_52 e
example : tests check_d79d5dd38fd4_52 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
