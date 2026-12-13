import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第三十五条（节选）　其他行政处罚，由建设行政主管部门或者有关部门依照法律、法规规定在其职权范围决定。
机关承办候选逐项核对
-/
def check_992dd5d68951_35 : Rule :=
  ⟨"其他行政处罚，", "建设行政主管部门", "有关部门", "依照法律、法规规定在其职权范围决定"⟩
theorem rule_992dd5d68951_35 (e : Evidence) :
    review check_992dd5d68951_35 e = .found ↔ (e check_992dd5d68951_35).applicable = .yes ∧
      (documented check_992dd5d68951_35 e check_992dd5d68951_35.first ∨ documented check_992dd5d68951_35 e check_992dd5d68951_35.second) :=
  found_iff check_992dd5d68951_35 e
example : tests check_992dd5d68951_35 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第三十五条（节选）　本条例规定的行政处罚，由县级以上人民政府渔业行政主管部门或者其所属的渔政渔港监督管理机构决定并执行。
机关承办候选逐项核对
-/
def check_ea0fab5e7bb2_35 : Rule :=
  ⟨"本条例规定的行政处罚，", "县级以上人民政府渔业行政主管部门", "其所属的渔政渔港监督管理机构", "决定并执行"⟩
theorem rule_ea0fab5e7bb2_35 (e : Evidence) :
    review check_ea0fab5e7bb2_35 e = .found ↔ (e check_ea0fab5e7bb2_35).applicable = .yes ∧
      (documented check_ea0fab5e7bb2_35 e check_ea0fab5e7bb2_35.first ∨ documented check_ea0fab5e7bb2_35 e check_ea0fab5e7bb2_35.second) :=
  found_iff check_ea0fab5e7bb2_35 e
example : tests check_ea0fab5e7bb2_35 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六十九条（节选）　物业服务人退出物业管理区域且业主大会尚未选聘新物业服务人的，由业主委员会在街道办事处或者乡镇人民政府监督下，
机关承办候选逐项核对
-/
def check_d2c63f5fc350_69 : Rule :=
  ⟨"物业服务人退出物业管理区域且业主大会尚未选聘新物业服务人的，", "业主委员会在街道办事处", "乡镇人民政府", "监督下"⟩
theorem rule_d2c63f5fc350_69 (e : Evidence) :
    review check_d2c63f5fc350_69 e = .found ↔ (e check_d2c63f5fc350_69).applicable = .yes ∧
      (documented check_d2c63f5fc350_69 e check_d2c63f5fc350_69.first ∨ documented check_d2c63f5fc350_69 e check_d2c63f5fc350_69.second) :=
  found_iff check_d2c63f5fc350_69 e
example : tests check_d2c63f5fc350_69 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第四十七条（节选）　其工作人员玩忽职守、滥用职权、徇私舞弊、以权谋私、索贿受贿的，由所在单位或者上级主管部门给予行政处分；
机关承办候选逐项核对
-/
def check_ad85c9b891b0_47 : Rule :=
  ⟨"其工作人员玩忽职守、滥用职权、徇私舞弊、以权谋私、索贿受贿的，", "所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_ad85c9b891b0_47 (e : Evidence) :
    review check_ad85c9b891b0_47 e = .found ↔ (e check_ad85c9b891b0_47).applicable = .yes ∧
      (documented check_ad85c9b891b0_47 e check_ad85c9b891b0_47.first ∨ documented check_ad85c9b891b0_47 e check_ad85c9b891b0_47.second) :=
  found_iff check_ad85c9b891b0_47 e
example : tests check_ad85c9b891b0_47 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
