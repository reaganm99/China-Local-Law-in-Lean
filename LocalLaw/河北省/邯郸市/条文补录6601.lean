import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第四十八条（节选）　市、县级人民政府交通运输主管部门及其他相关行政部门的工作人员，滥用职权、玩忽职守、徇私舞弊的，由同级人民政府或者上级机关责令改正；
机关承办候选逐项核对
-/
def check_ff77a28c0f33_48 : Rule :=
  ⟨"市、县级人民政府交通运输主管部门及其他相关行政部门的工作人员，滥用职权、玩忽职守、徇私舞弊的，", "同级人民政府", "上级机关", "责令改正"⟩
theorem rule_ff77a28c0f33_48 (e : Evidence) :
    review check_ff77a28c0f33_48 e = .found ↔ (e check_ff77a28c0f33_48).applicable = .yes ∧
      (documented check_ff77a28c0f33_48 e check_ff77a28c0f33_48.first ∨ documented check_ff77a28c0f33_48 e check_ff77a28c0f33_48.second) :=
  found_iff check_ff77a28c0f33_48 e
example : tests check_ff77a28c0f33_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第二十二条（节选）　当事人是国家工作人员的，由其所在单位或者上级机关给予行政处分。
机关承办候选逐项核对
-/
def check_057d1334abd3_22 : Rule :=
  ⟨"当事人是国家工作人员的，", "其所在单位", "上级机关", "给予行政处分"⟩
theorem rule_057d1334abd3_22 (e : Evidence) :
    review check_057d1334abd3_22 e = .found ↔ (e check_057d1334abd3_22).applicable = .yes ∧
      (documented check_057d1334abd3_22 e check_057d1334abd3_22.first ∨ documented check_057d1334abd3_22 e check_057d1334abd3_22.second) :=
  found_iff check_057d1334abd3_22 e
example : tests check_057d1334abd3_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第二十七条（节选）　违反本条例规定的违法行为，由有关部门或者综合执法机构依据相关法律法规的规定予以处罚。
机关承办候选逐项核对
-/
def check_6106e8ddad70_27 : Rule :=
  ⟨"违反本条例规定的违法行为，", "有关部门", "综合执法机构", "依据相关法律法规的规定予以处罚"⟩
theorem rule_6106e8ddad70_27 (e : Evidence) :
    review check_6106e8ddad70_27 e = .found ↔ (e check_6106e8ddad70_27).applicable = .yes ∧
      (documented check_6106e8ddad70_27 e check_6106e8ddad70_27.first ∨ documented check_6106e8ddad70_27 e check_6106e8ddad70_27.second) :=
  found_iff check_6106e8ddad70_27 e
example : tests check_6106e8ddad70_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第三十七条（节选）　违反本条例规定，弄虚作假，骗取见义勇为荣誉称号、奖金、相关优惠待遇或者补助、资助的，经承担平安建设职能的领导机构核实，由人民政府或者有关部门撤销其称号等奖励，
机关承办候选逐项核对
-/
def check_4c1e339b97ca_37 : Rule :=
  ⟨"违反本条例规定，弄虚作假，骗取见义勇为荣誉称号、奖金、相关优惠待遇或者补助、资助的，经承担平安建设职能的领导机构核实，", "人民政府", "有关部门", "撤销其称号等奖励"⟩
theorem rule_4c1e339b97ca_37 (e : Evidence) :
    review check_4c1e339b97ca_37 e = .found ↔ (e check_4c1e339b97ca_37).applicable = .yes ∧
      (documented check_4c1e339b97ca_37 e check_4c1e339b97ca_37.first ∨ documented check_4c1e339b97ca_37 e check_4c1e339b97ca_37.second) :=
  found_iff check_4c1e339b97ca_37 e
example : tests check_4c1e339b97ca_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
