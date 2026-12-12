import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第三十五条（节选）　市、区司法行政部门、乡镇人民政府、街道办事处、司法所及其工作人员在指导和管理人民调解工作中存在违法、违纪行为的，由相应的上级人民政府或者监察部门责令改正，
机关承办候选逐项核对
-/
def check_48547aa4c076_35 : Rule :=
  ⟨"市、区司法行政部门、乡镇人民政府、街道办事处、司法所及其工作人员在指导和管理人民调解工作中存在违法、违纪行为的，", "相应的上级人民政府", "监察部门", "责令改正"⟩
theorem rule_48547aa4c076_35 (e : Evidence) :
    review check_48547aa4c076_35 e = .found ↔ (e check_48547aa4c076_35).applicable = .yes ∧
      (documented check_48547aa4c076_35 e check_48547aa4c076_35.first ∨ documented check_48547aa4c076_35 e check_48547aa4c076_35.second) :=
  found_iff check_48547aa4c076_35 e
example : tests check_48547aa4c076_35 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第二十五条（节选）　有关部门违反本办法规定，不履行扶持职责，或者不按照规定安排和使用资金的，由监察机关或者上级主管部门责令限期改正，
机关承办候选逐项核对
-/
def check_c3fad2fc045b_25 : Rule :=
  ⟨"有关部门违反本办法规定，不履行扶持职责，或者不按照规定安排和使用资金的，", "监察机关", "上级主管部门", "责令限期改正"⟩
theorem rule_c3fad2fc045b_25 (e : Evidence) :
    review check_c3fad2fc045b_25 e = .found ↔ (e check_c3fad2fc045b_25).applicable = .yes ∧
      (documented check_c3fad2fc045b_25 e check_c3fad2fc045b_25.first ∨ documented check_c3fad2fc045b_25 e check_c3fad2fc045b_25.second) :=
  found_iff check_c3fad2fc045b_25 e
example : tests check_c3fad2fc045b_25 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第六十九条（节选）　国家机关及其工作人员违反本条例规定，不履行保护未成年人合法权益职责或者在未成年人保护工作中滥用职权、玩忽职守、徇私舞弊的，侵害未成年人合法权益的，或者对提出申诉、检举、控告者进行打击报复的，由其所在单位或者上级主管机关责令改正；
机关承办候选逐项核对
-/
def check_486b456528a5_69 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，不履行保护未成年人合法权益职责或者在未成年人保护工作中滥用职权、玩忽职守、徇私舞弊的，侵害未成年人合法权益的，或者对提出申诉、检举、控告者进行打击报复的，", "其所在单位", "上级主管机关", "责令改正"⟩
theorem rule_486b456528a5_69 (e : Evidence) :
    review check_486b456528a5_69 e = .found ↔ (e check_486b456528a5_69).applicable = .yes ∧
      (documented check_486b456528a5_69 e check_486b456528a5_69.first ∨ documented check_486b456528a5_69 e check_486b456528a5_69.second) :=
  found_iff check_486b456528a5_69 e
example : tests check_486b456528a5_69 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第二十二条（节选）　街道办事处及其工作人员违反本条例规定，未依法履行职责的，由区人民政府或者街道办事处责令改正，
机关承办候选逐项核对
-/
def check_c6903295ebfb_22 : Rule :=
  ⟨"街道办事处及其工作人员违反本条例规定，未依法履行职责的，", "区人民政府", "街道办事处", "责令改正"⟩
theorem rule_c6903295ebfb_22 (e : Evidence) :
    review check_c6903295ebfb_22 e = .found ↔ (e check_c6903295ebfb_22).applicable = .yes ∧
      (documented check_c6903295ebfb_22 e check_c6903295ebfb_22.first ∨ documented check_c6903295ebfb_22 e check_c6903295ebfb_22.second) :=
  found_iff check_c6903295ebfb_22 e
example : tests check_c6903295ebfb_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
