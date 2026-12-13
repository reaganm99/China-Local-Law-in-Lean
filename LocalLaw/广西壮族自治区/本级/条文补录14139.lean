import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第十二条（节选）　车辆在运行过程中应当遵守道路交通安全、运输和环境保护的规定，
规定要求核对
-/
def check_bb61ac1fccbc_12 : Rule := ⟨.provisions, "车辆在运行过程中", "遵守", "道路交通安全、运输和环境保护的规定", []⟩
theorem rule_bb61ac1fccbc_12 (e : Evidence) :
    review check_bb61ac1fccbc_12 e = .unmet ↔ gap check_bb61ac1fccbc_12 e :=
  gap_iff check_bb61ac1fccbc_12 e
example : tests check_bb61ac1fccbc_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第十八条（节选）　专职安全生产管理人员配备数量应当符合国家和行业的有关规定。
规定要求核对
-/
def check_5a84430c13b4_18 : Rule := ⟨.provisions, "专职安全生产管理人员配备数量", "符合", "国家和行业的有关规定", []⟩
theorem rule_5a84430c13b4_18 (e : Evidence) :
    review check_5a84430c13b4_18 e = .unmet ↔ gap check_5a84430c13b4_18 e :=
  gap_iff check_5a84430c13b4_18 e
example : tests check_5a84430c13b4_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第四十七条（节选）　化工园区的设立应当符合国土空间规划和化工产业发展规划，
规划方案核对
-/
def check_5a84430c13b4_47 : Rule := ⟨.planning, "化工园区的设立", "符合", "国土空间规划和化工产业发展规划", []⟩
theorem rule_5a84430c13b4_47 (e : Evidence) :
    review check_5a84430c13b4_47 e = .unmet ↔ gap check_5a84430c13b4_47 e :=
  gap_iff check_5a84430c13b4_47 e
example : tests check_5a84430c13b4_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第七条（节选）　河道采砂规划应当符合河道防洪、通航和涉河工程安全以及水生态环境建设和河势稳定的要求，
规定要求核对
-/
def check_ef0837f3a3ad_7 : Rule := ⟨.provisions, "河道采砂规划", "符合", "河道防洪、通航和涉河工程安全以及水生态环境建设和河势稳定的要求", []⟩
theorem rule_ef0837f3a3ad_7 (e : Evidence) :
    review check_ef0837f3a3ad_7 e = .unmet ↔ gap check_ef0837f3a3ad_7 e :=
  gap_iff check_ef0837f3a3ad_7 e
example : tests check_ef0837f3a3ad_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六十五条（节选）　信用服务机构及其从业人员记录、采集、归集、共享、披露、查询和应用信用信息，提供信用产品，应当符合国家和自治区有关信用服务行业规范，
规定要求核对
-/
def check_c7b050c547da_65 : Rule := ⟨.provisions, "信用服务机构及其从业人员记录、采集、归集、共享、披露、查询和应用信用信息，提供信用产品，", "符合", "国家和自治区有关信用服务行业规范", []⟩
theorem rule_c7b050c547da_65 (e : Evidence) :
    review check_c7b050c547da_65 e = .unmet ↔ gap check_c7b050c547da_65 e :=
  gap_iff check_c7b050c547da_65 e
example : tests check_c7b050c547da_65 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
