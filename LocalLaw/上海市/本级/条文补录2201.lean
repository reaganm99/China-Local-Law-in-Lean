import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第四条（节选）　专门委员会的设立、合并、撤销和名称变更，由市人民代表大会决定。
决定审批主体
-/
def check_67e45eb19923_4 : Rule := ⟨"专门委员会的设立、合并、撤销和名称变更，", "市人民代表大会", .decide, "决定", false, false⟩
theorem rule_67e45eb19923_4 (e : Evidence) :
    review check_67e45eb19923_4 e = .missing ↔ gap check_67e45eb19923_4 e :=
  gap_iff check_67e45eb19923_4 e
example : tests check_67e45eb19923_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第八条（节选）　任免由市人大常委会批准设立的各农场区人民检察院检察长、副检察长、检察委员会委员、检察员。
决定审批主体
-/
def check_01c31fa0278a_8 : Rule := ⟨"任免", "市人大常委会", .decide, "批准设立的各农场区人民检察院检察长、副检察长、检察委员会委员、检察员", false, false⟩
theorem rule_01c31fa0278a_8 (e : Evidence) :
    review check_01c31fa0278a_8 e = .missing ↔ gap check_01c31fa0278a_8 e :=
  gap_iff check_01c31fa0278a_8 e
example : tests check_01c31fa0278a_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第八条（节选）　国民经济和社会发展计划、预算草案等由财政经济委员会提出初步审查意见。
制定编制主体
-/
def check_e21a86e8a194_8 : Rule := ⟨"国民经济和社会发展计划、预算草案等", "财政经济委员会", .prepare, "提出初步审查意见", false, false⟩
theorem rule_e21a86e8a194_8 (e : Evidence) :
    review check_e21a86e8a194_8 e = .missing ↔ gap check_e21a86e8a194_8 e :=
  gap_iff check_e21a86e8a194_8 e
example : tests check_e21a86e8a194_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三十一条（节选）　执法检查组的执法检查报告由主任会议决定提请常务委员会审议；
决定审批主体
-/
def check_38835c5162f5_31 : Rule := ⟨"执法检查组的执法检查报告", "主任会议", .decide, "决定提请常务委员会审议", false, false⟩
theorem rule_38835c5162f5_31 (e : Evidence) :
    review check_38835c5162f5_31 e = .missing ↔ gap check_38835c5162f5_31 e :=
  gap_iff check_38835c5162f5_31 e
example : tests check_38835c5162f5_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第五十一条（节选）　常务委员会会议通过的地方性法规以及关于市人大代表选举、补选、辞职、罢免等事项，由常务委员会发布公告，
公告发布主体
-/
def check_38835c5162f5_51 : Rule := ⟨"常务委员会会议通过的地方性法规以及关于市人大代表选举、补选、辞职、罢免等事项，", "常务委员会", .publish, "发布公告", false, false⟩
theorem rule_38835c5162f5_51 (e : Evidence) :
    review check_38835c5162f5_51 e = .missing ↔ gap check_38835c5162f5_51 e :=
  gap_iff check_38835c5162f5_51 e
example : tests check_38835c5162f5_51 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第六条（节选）　会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_7de648ef3620_6 : Rule := ⟨"会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_7de648ef3620_6 (e : Evidence) :
    review check_7de648ef3620_6 e = .missing ↔ gap check_7de648ef3620_6 e :=
  gap_iff check_7de648ef3620_6 e
example : tests check_7de648ef3620_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第十八条（节选）　市人民代表大会会议审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_7de648ef3620_18 : Rule := ⟨"市人民代表大会会议审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_7de648ef3620_18 (e : Evidence) :
    review check_7de648ef3620_18 e = .missing ↔ gap check_7de648ef3620_18 e :=
  gap_iff check_7de648ef3620_18 e
example : tests check_7de648ef3620_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第二十五条（节选）　举行秘密会议由主席团会议决定。
决定审批主体
-/
def check_7de648ef3620_25 : Rule := ⟨"举行秘密会议", "主席团会议", .decide, "决定", false, false⟩
theorem rule_7de648ef3620_25 (e : Evidence) :
    review check_7de648ef3620_25 e = .missing ↔ gap check_7de648ef3620_25 e :=
  gap_iff check_7de648ef3620_25 e
example : tests check_7de648ef3620_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第二十二条（节选）　会展活动信息备案的具体管理办法由市商务部门另行制定。
制定编制主体
-/
def check_56181f5cf451_22 : Rule := ⟨"会展活动信息备案的具体管理办法", "市商务部门", .prepare, "制定", false, true⟩
theorem rule_56181f5cf451_22 (e : Evidence) :
    review check_56181f5cf451_22 e = .missing ↔ gap check_56181f5cf451_22 e :=
  gap_iff check_56181f5cf451_22 e
example : tests check_56181f5cf451_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第六十四条（节选）　公有房屋租赁的管理办法，由市人民政府另行制定。
制定编制主体
-/
def check_c9246deba8e8_64 : Rule := ⟨"公有房屋租赁的管理办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_c9246deba8e8_64 (e : Evidence) :
    review check_c9246deba8e8_64 e = .missing ↔ gap check_c9246deba8e8_64 e :=
  gap_iff check_c9246deba8e8_64 e
example : tests check_c9246deba8e8_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第八条（节选）　对在本市供水、节约用水工作中作出显著成绩的单位和个人，由各级人民政府及其有关部门给予奖励。
办理管理主体
-/
def check_40a5d7374c2c_8 : Rule := ⟨"对在本市供水、节约用水工作中作出显著成绩的单位和个人，", "各级人民政府及其有关部门", .administer, "给予奖励", false, false⟩
theorem rule_40a5d7374c2c_8 (e : Evidence) :
    review check_40a5d7374c2c_8 e = .missing ↔ gap check_40a5d7374c2c_8 e :=
  gap_iff check_40a5d7374c2c_8 e
example : tests check_40a5d7374c2c_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第四十七条（节选）　原水引水管渠保护、计划用水和节约用水、取水许可制度实施等具体规定，由市人民政府制定。
制定编制主体
-/
def check_40a5d7374c2c_47 : Rule := ⟨"原水引水管渠保护、计划用水和节约用水、取水许可制度实施等具体规定，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_40a5d7374c2c_47 (e : Evidence) :
    review check_40a5d7374c2c_47 e = .missing ↔ gap check_40a5d7374c2c_47 e :=
  gap_iff check_40a5d7374c2c_47 e
example : tests check_40a5d7374c2c_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第二十四条（节选）　经检定，异议成立的，检定费用由供电企业承担；
办理管理主体
-/
def check_bcdf40d25b74_24 : Rule := ⟨"经检定，异议成立的，检定费用", "供电企业", .administer, "承担", false, false⟩
theorem rule_bcdf40d25b74_24 (e : Evidence) :
    review check_bcdf40d25b74_24 e = .missing ↔ gap check_bcdf40d25b74_24 e :=
  gap_iff check_bcdf40d25b74_24 e
example : tests check_bcdf40d25b74_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第十三条（节选）　大调解工作由司法行政部门负责牵头推进，
办理管理主体
-/
def check_6fc2556db1f8_13 : Rule := ⟨"大调解工作", "司法行政部门", .administer, "负责牵头推进", false, false⟩
theorem rule_6fc2556db1f8_13 (e : Evidence) :
    review check_6fc2556db1f8_13 e = .missing ↔ gap check_6fc2556db1f8_13 e :=
  gap_iff check_6fc2556db1f8_13 e
example : tests check_6fc2556db1f8_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第六条（节选）　市共享服务平台的日常运行和维护工作由市科技行政管理部门负责。
办理管理主体
-/
def check_3530722c2e52_6 : Rule := ⟨"市共享服务平台的日常运行和维护工作", "市科技行政管理部门", .administer, "负责", false, false⟩
theorem rule_3530722c2e52_6 (e : Evidence) :
    review check_3530722c2e52_6 e = .missing ↔ gap check_3530722c2e52_6 e :=
  gap_iff check_3530722c2e52_6 e
example : tests check_3530722c2e52_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第二十一条（节选）　举办全国性的展览以及其他活动，由市绿化行政管理部门批准；
决定审批主体
-/
def check_90f9289fdf52_21 : Rule := ⟨"举办全国性的展览以及其他活动，", "市绿化行政管理部门", .decide, "批准", false, false⟩
theorem rule_90f9289fdf52_21 (e : Evidence) :
    review check_90f9289fdf52_21 e = .missing ↔ gap check_90f9289fdf52_21 e :=
  gap_iff check_90f9289fdf52_21 e
example : tests check_90f9289fdf52_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第五十六条（节选）　收费公路的设立由市人民政府批准。
决定审批主体
-/
def check_a738fb39af4d_56 : Rule := ⟨"收费公路的设立", "市人民政府", .decide, "批准", false, false⟩
theorem rule_a738fb39af4d_56 (e : Evidence) :
    review check_a738fb39af4d_56 e = .missing ↔ gap check_a738fb39af4d_56 e :=
  gap_iff check_a738fb39af4d_56 e
example : tests check_a738fb39af4d_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第五十五条（节选）　全市统一的老年照护需求评估标准以及评估机构的管理办法，由市卫生健康、民政、医疗保障等部门制定。
制定编制主体
-/
def check_47edc0560861_55 : Rule := ⟨"全市统一的老年照护需求评估标准以及评估机构的管理办法，", "市卫生健康、民政、医疗保障等部门", .prepare, "制定", false, false⟩
theorem rule_47edc0560861_55 (e : Evidence) :
    review check_47edc0560861_55 e = .missing ↔ gap check_47edc0560861_55 e :=
  gap_iff check_47edc0560861_55 e
example : tests check_47edc0560861_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第十二条（节选）　农村经济联合社和农村经济合作社（以下统称经济合作社）由区农业农村部门登记并发放证书，
办理管理主体
-/
def check_9bb66f7a66d1_12 : Rule := ⟨"农村经济联合社和农村经济合作社（以下统称经济合作社）", "区农业农村部门", .administer, "登记并发放证书", false, false⟩
theorem rule_9bb66f7a66d1_12 (e : Evidence) :
    review check_9bb66f7a66d1_12 e = .missing ↔ gap check_9bb66f7a66d1_12 e :=
  gap_iff check_9bb66f7a66d1_12 e
example : tests check_9bb66f7a66d1_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第四十八条（节选）　市人民代表大会常务委员会通过的地方性法规，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_46784262d050_48 : Rule := ⟨"市人民代表大会常务委员会通过的地方性法规，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_46784262d050_48 (e : Evidence) :
    review check_46784262d050_48 e = .missing ↔ gap check_46784262d050_48 e :=
  gap_iff check_46784262d050_48 e
example : tests check_46784262d050_48 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五十二条（节选）　非全日制用工形式的社会保险费的缴纳办法，由市人民政府另行制订。
制定编制主体
-/
def check_0c5515efa38c_52 : Rule := ⟨"非全日制用工形式的社会保险费的缴纳办法，", "市人民政府", .prepare, "制订", false, true⟩
theorem rule_0c5515efa38c_52 (e : Evidence) :
    review check_0c5515efa38c_52 e = .missing ↔ gap check_0c5515efa38c_52 e :=
  gap_iff check_0c5515efa38c_52 e
example : tests check_0c5515efa38c_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第二十九条（节选）　经营者注册地与实际经营地不一致的，由注册地的区人民政府承担风险防范与处置主体责任，
办理管理主体
-/
def check_99fe222c87bb_29 : Rule := ⟨"经营者注册地与实际经营地不一致的，", "注册地的区人民政府", .administer, "承担风险防范与处置主体责任", false, false⟩
theorem rule_99fe222c87bb_29 (e : Evidence) :
    review check_99fe222c87bb_29 e = .missing ↔ gap check_99fe222c87bb_29 e :=
  gap_iff check_99fe222c87bb_29 e
example : tests check_99fe222c87bb_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第二十三条（节选）　需要保留的历史建筑的具体管理办法，由市人民政府另行制定。
制定编制主体
-/
def check_2fb566997ab1_23 : Rule := ⟨"需要保留的历史建筑的具体管理办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_2fb566997ab1_23 (e : Evidence) :
    review check_2fb566997ab1_23 e = .missing ↔ gap check_2fb566997ab1_23 e :=
  gap_iff check_2fb566997ab1_23 e
example : tests check_2fb566997ab1_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第十三条（节选）　发展规划由市、区人民政府根据同级党委关于制定发展规划的建议组织编制，
制定编制主体
-/
def check_0cdb7b1f3301_13 : Rule := ⟨"发展规划", "市、区人民政府根据同级党委关于制定发展规划的建议组织", .prepare, "编制", false, false⟩
theorem rule_0cdb7b1f3301_13 (e : Evidence) :
    review check_0cdb7b1f3301_13 e = .missing ↔ gap check_0cdb7b1f3301_13 e :=
  gap_iff check_0cdb7b1f3301_13 e
example : tests check_0cdb7b1f3301_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第九条（节选）　古树、名木和古树后续资源的鉴定标准和鉴定程序由市绿化行政管理部门另行制定。
制定编制主体
-/
def check_494cf19965a3_9 : Rule := ⟨"古树、名木和古树后续资源的鉴定标准和鉴定程序", "市绿化行政管理部门", .prepare, "制定", false, true⟩
theorem rule_494cf19965a3_9 (e : Evidence) :
    review check_494cf19965a3_9 e = .missing ↔ gap check_494cf19965a3_9 e :=
  gap_iff check_494cf19965a3_9 e
example : tests check_494cf19965a3_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第三十一条（节选）　规划纲要在实施中依法确需调整的，由市、区人民政府提出调整方案，
制定编制主体
-/
def check_c63def2813fc_31 : Rule := ⟨"规划纲要在实施中依法确需调整的，", "市、区人民政府", .prepare, "提出调整方案", false, false⟩
theorem rule_c63def2813fc_31 (e : Evidence) :
    review check_c63def2813fc_31 e = .missing ↔ gap check_c63def2813fc_31 e :=
  gap_iff check_c63def2813fc_31 e
example : tests check_c63def2813fc_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四十七条（节选）　执法检查组提出的执法检查报告由主任会议决定提请常务委员会审议。
决定审批主体
-/
def check_c63def2813fc_47 : Rule := ⟨"执法检查组提出的执法检查报告", "主任会议", .decide, "决定提请常务委员会审议", false, false⟩
theorem rule_c63def2813fc_47 (e : Evidence) :
    review check_c63def2813fc_47 e = .missing ↔ gap check_c63def2813fc_47 e :=
  gap_iff check_c63def2813fc_47 e
example : tests check_c63def2813fc_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第二十条（节选）　地下建设项目的建设用地使用权出让金的收取，由市人民政府制定具体办法，
制定编制主体
-/
def check_4e0a855a74b7_20 : Rule := ⟨"地下建设项目的建设用地使用权出让金的收取，", "市人民政府", .prepare, "制定具体办法", false, false⟩
theorem rule_4e0a855a74b7_20 (e : Evidence) :
    review check_4e0a855a74b7_20 e = .missing ↔ gap check_4e0a855a74b7_20 e :=
  gap_iff check_4e0a855a74b7_20 e
example : tests check_4e0a855a74b7_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第十条（节选）　乡、镇行政区划及街道名称，由市民政部门征求市地名办意见后报市人民政府审批。
决定审批主体
-/
def check_ca0bdcdcb82c_10 : Rule := ⟨"乡、镇行政区划及街道名称，", "市民政部门征求市地名办意见后报市人民政府", .decide, "审批", false, false⟩
theorem rule_ca0bdcdcb82c_10 (e : Evidence) :
    review check_ca0bdcdcb82c_10 e = .missing ↔ gap check_ca0bdcdcb82c_10 e :=
  gap_iff check_ca0bdcdcb82c_10 e
example : tests check_ca0bdcdcb82c_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第十二条（节选）　市级开发区名称，由开发区主管部门征求市地名办意见后报市人民政府审批。
决定审批主体
-/
def check_ca0bdcdcb82c_12 : Rule := ⟨"市级开发区名称，", "开发区主管部门征求市地名办意见后报市人民政府", .decide, "审批", false, false⟩
theorem rule_ca0bdcdcb82c_12 (e : Evidence) :
    review check_ca0bdcdcb82c_12 e = .missing ↔ gap check_ca0bdcdcb82c_12 e :=
  gap_iff check_ca0bdcdcb82c_12 e
example : tests check_ca0bdcdcb82c_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第十五条（节选）　港口名称，由市交通行政主管部门征求市地名办意见后报市人民政府审批。
决定审批主体
-/
def check_ca0bdcdcb82c_15 : Rule := ⟨"港口名称，", "市交通行政主管部门征求市地名办意见后报市人民政府", .decide, "审批", false, false⟩
theorem rule_ca0bdcdcb82c_15 (e : Evidence) :
    review check_ca0bdcdcb82c_15 e = .missing ↔ gap check_ca0bdcdcb82c_15 e :=
  gap_iff check_ca0bdcdcb82c_15 e
example : tests check_ca0bdcdcb82c_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第六条（节选）　监管平台由市地方金融监管部门负责建设运营。
办理管理主体
-/
def check_973b23b2ff80_6 : Rule := ⟨"监管平台", "市地方金融监管部门", .administer, "负责建设运营", false, false⟩
theorem rule_973b23b2ff80_6 (e : Evidence) :
    review check_973b23b2ff80_6 e = .missing ↔ gap check_973b23b2ff80_6 e :=
  gap_iff check_973b23b2ff80_6 e
example : tests check_973b23b2ff80_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第十三条（节选）　城市总体规划由市人民政府组织编制，
组织实施主体
-/
def check_f9563f9fdfd6_13 : Rule := ⟨"城市总体规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_f9563f9fdfd6_13 (e : Evidence) :
    review check_f9563f9fdfd6_13 e = .missing ↔ gap check_f9563f9fdfd6_13 e :=
  gap_iff check_f9563f9fdfd6_13 e
example : tests check_f9563f9fdfd6_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第二十条（节选）　更新统筹主体遴选机制由市人民政府另行制定。
制定编制主体
-/
def check_6b4826a0ef79_20 : Rule := ⟨"更新统筹主体遴选机制", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_6b4826a0ef79_20 (e : Evidence) :
    review check_6b4826a0ef79_20 e = .missing ↔ gap check_6b4826a0ef79_20 e :=
  gap_iff check_6b4826a0ef79_20 e
example : tests check_6b4826a0ef79_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第二十四条（节选）　具体分工和程序，由市人民政府另行规定。
制定编制主体
-/
def check_6b4826a0ef79_24 : Rule := ⟨"具体分工和程序，", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_6b4826a0ef79_24 (e : Evidence) :
    review check_6b4826a0ef79_24 e = .missing ↔ gap check_6b4826a0ef79_24 e :=
  gap_iff check_6b4826a0ef79_24 e
example : tests check_6b4826a0ef79_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第十九条（节选）　机场、港口、铁路站场、工厂等内部的专用道路，由建设单位负责养护、维修和管理。
办理管理主体
-/
def check_228b198d9dc6_19 : Rule := ⟨"机场、港口、铁路站场、工厂等内部的专用道路，", "建设单位", .administer, "负责养护、维修和管理", false, false⟩
theorem rule_228b198d9dc6_19 (e : Evidence) :
    review check_228b198d9dc6_19 e = .missing ↔ gap check_228b198d9dc6_19 e :=
  gap_iff check_228b198d9dc6_19 e
example : tests check_228b198d9dc6_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第二十三条（节选）　掘路控制总量和综合掘路计划由市建设行政管理部门确定并定期公布。
决定审批主体
-/
def check_228b198d9dc6_23 : Rule := ⟨"掘路控制总量和综合掘路计划", "市建设行政管理部门", .decide, "确定并定期公布", false, false⟩
theorem rule_228b198d9dc6_23 (e : Evidence) :
    review check_228b198d9dc6_23 e = .missing ↔ gap check_228b198d9dc6_23 e :=
  gap_iff check_228b198d9dc6_23 e
example : tests check_228b198d9dc6_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第四十二条（节选）　本市外商投资项目核准和备案管理办法，由市人民政府制定发布。
制定编制主体
-/
def check_c9d2e14e3855_42 : Rule := ⟨"本市外商投资项目核准和备案管理办法，", "市人民政府", .prepare, "制定发布", false, false⟩
theorem rule_c9d2e14e3855_42 (e : Evidence) :
    review check_c9d2e14e3855_42 e = .missing ↔ gap check_c9d2e14e3855_42 e :=
  gap_iff check_c9d2e14e3855_42 e
example : tests check_c9d2e14e3855_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第十七条（节选）　本市寺观教堂与其他固定宗教活动处所的区分标准，由市宗教事务部门制定，
制定编制主体
-/
def check_d24e8c610dab_17 : Rule := ⟨"本市寺观教堂与其他固定宗教活动处所的区分标准，", "市宗教事务部门", .prepare, "制定", false, false⟩
theorem rule_d24e8c610dab_17 (e : Evidence) :
    review check_d24e8c610dab_17 e = .missing ↔ gap check_d24e8c610dab_17 e :=
  gap_iff check_d24e8c610dab_17 e
example : tests check_d24e8c610dab_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第二十二条（节选）　农业技术推广专项资金的筹集、使用和管理办法，由市人民政府另行规定。
制定编制主体
-/
def check_ddc7d9b8d56c_22 : Rule := ⟨"农业技术推广专项资金的筹集、使用和管理办法，", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_ddc7d9b8d56c_22 (e : Evidence) :
    review check_ddc7d9b8d56c_22 e = .missing ↔ gap check_ddc7d9b8d56c_22 e :=
  gap_iff check_ddc7d9b8d56c_22 e
example : tests check_ddc7d9b8d56c_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第二十三条（节选）　村级农民技术人员的经费，由村集体经济组织统筹解决。
组织实施主体
-/
def check_ddc7d9b8d56c_23 : Rule := ⟨"村级农民技术人员的经费，", "村集体经济组织", .organize, "统筹解决", false, false⟩
theorem rule_ddc7d9b8d56c_23 (e : Evidence) :
    review check_ddc7d9b8d56c_23 e = .missing ↔ gap check_ddc7d9b8d56c_23 e :=
  gap_iff check_ddc7d9b8d56c_23 e
example : tests check_ddc7d9b8d56c_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第三十五条（节选）　本办法的具体应用问题由市农业委员会负责解释。
办理管理主体
-/
def check_ddc7d9b8d56c_35 : Rule := ⟨"本办法的具体应用问题", "市农业委员会", .administer, "负责解释", false, false⟩
theorem rule_ddc7d9b8d56c_35 (e : Evidence) :
    review check_ddc7d9b8d56c_35 e = .missing ↔ gap check_ddc7d9b8d56c_35 e :=
  gap_iff check_ddc7d9b8d56c_35 e
example : tests check_ddc7d9b8d56c_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第五条（节选）　国土资源利用年度计划的编制办法由市规划资源部门制定。
制定编制主体
-/
def check_0a5e96b40015_5 : Rule := ⟨"国土资源利用年度计划的编制办法", "市规划资源部门", .prepare, "制定", false, false⟩
theorem rule_0a5e96b40015_5 (e : Evidence) :
    review check_0a5e96b40015_5 e = .missing ↔ gap check_0a5e96b40015_5 e :=
  gap_iff check_0a5e96b40015_5 e
example : tests check_0a5e96b40015_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第十九条（节选）　国有建设用地供应，由区规划资源部门审查，
决定审批主体
-/
def check_0a5e96b40015_19 : Rule := ⟨"国有建设用地供应，", "区规划资源部门", .decide, "审查", false, false⟩
theorem rule_0a5e96b40015_19 (e : Evidence) :
    review check_0a5e96b40015_19 e = .missing ↔ gap check_0a5e96b40015_19 e :=
  gap_iff check_0a5e96b40015_19 e
example : tests check_0a5e96b40015_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第二十三条（节选）　本办法的具体应用问题，由市教育行政部门负责解释。
办理管理主体
-/
def check_338df1f281c2_23 : Rule := ⟨"本办法的具体应用问题，", "市教育行政部门", .administer, "负责解释", false, false⟩
theorem rule_338df1f281c2_23 (e : Evidence) :
    review check_338df1f281c2_23 e = .missing ↔ gap check_338df1f281c2_23 e :=
  gap_iff check_338df1f281c2_23 e
example : tests check_338df1f281c2_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第八条（节选）　按照国家有关规定建设专用地震监测台网的重大建设工程，其专用地震监测台网的建设资金和运行经费由建设单位承担。
办理管理主体
-/
def check_5883591698f6_8 : Rule := ⟨"按照国家有关规定建设专用地震监测台网的重大建设工程，其专用地震监测台网的建设资金和运行经费", "建设单位", .administer, "承担", false, false⟩
theorem rule_5883591698f6_8 (e : Evidence) :
    review check_5883591698f6_8 e = .missing ↔ gap check_5883591698f6_8 e :=
  gap_iff check_5883591698f6_8 e
example : tests check_5883591698f6_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第二十五条（节选）　本办法的具体应用问题，由市人民政府负责解释。
办理管理主体
-/
def check_eb353d980f9d_25 : Rule := ⟨"本办法的具体应用问题，", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_eb353d980f9d_25 (e : Evidence) :
    review check_eb353d980f9d_25 e = .missing ↔ gap check_eb353d980f9d_25 e :=
  gap_iff check_eb353d980f9d_25 e
example : tests check_eb353d980f9d_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272
原文节选
第四条（节选）　宣誓仪式由市人民代表大会会议主席团组织。
组织实施主体
-/
def check_4984a0d410fb_4 : Rule := ⟨"宣誓仪式", "市人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_4984a0d410fb_4 (e : Evidence) :
    review check_4984a0d410fb_4 e = .missing ↔ gap check_4984a0d410fb_4 e :=
  gap_iff check_4984a0d410fb_4 e
example : tests check_4984a0d410fb_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272
原文节选
第五条（节选）　宣誓仪式由市人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_4984a0d410fb_5 : Rule := ⟨"宣誓仪式", "市人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_4984a0d410fb_5 (e : Evidence) :
    review check_4984a0d410fb_5 e = .missing ↔ gap check_4984a0d410fb_5 e :=
  gap_iff check_4984a0d410fb_5 e
example : tests check_4984a0d410fb_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272
原文节选
第六条（节选）　宣誓仪式由市人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_4984a0d410fb_6 : Rule := ⟨"宣誓仪式", "市人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_4984a0d410fb_6 (e : Evidence) :
    review check_4984a0d410fb_6 e = .missing ↔ gap check_4984a0d410fb_6 e :=
  gap_iff check_4984a0d410fb_6 e
example : tests check_4984a0d410fb_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272
原文节选
第七条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_4984a0d410fb_7 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_4984a0d410fb_7 (e : Evidence) :
    review check_4984a0d410fb_7 e = .missing ↔ gap check_4984a0d410fb_7 e :=
  gap_iff check_4984a0d410fb_7 e
example : tests check_4984a0d410fb_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第六条（节选）　城市管理综合执法部门实施行政执法的具体事项，由市人民政府确定。
决定审批主体
-/
def check_99d08ad3a950_6 : Rule := ⟨"城市管理综合执法部门实施行政执法的具体事项，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_99d08ad3a950_6 (e : Evidence) :
    review check_99d08ad3a950_6 e = .missing ↔ gap check_99d08ad3a950_6 e :=
  gap_iff check_99d08ad3a950_6 e
example : tests check_99d08ad3a950_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第五十九条（节选）　未实行物业管理的居住区，由居民委员会、村民委员会负责。
办理管理主体
-/
def check_99d08ad3a950_59 : Rule := ⟨"未实行物业管理的居住区，", "居民委员会、村民委员会", .administer, "负责", false, false⟩
theorem rule_99d08ad3a950_59 (e : Evidence) :
    review check_99d08ad3a950_59 e = .missing ↔ gap check_99d08ad3a950_59 e :=
  gap_iff check_99d08ad3a950_59 e
example : tests check_99d08ad3a950_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第二十三条（节选）　公共体育场馆、公办学校、社区文化活动中心等体育健身设施实行收费的，具体价格由政府有关部门核定，
决定审批主体
-/
def check_35b03af98b37_23 : Rule := ⟨"公共体育场馆、公办学校、社区文化活动中心等体育健身设施实行收费的，具体价格", "政府有关部门", .decide, "核定", false, false⟩
theorem rule_35b03af98b37_23 (e : Evidence) :
    review check_35b03af98b37_23 e = .missing ↔ gap check_35b03af98b37_23 e :=
  gap_iff check_35b03af98b37_23 e
example : tests check_35b03af98b37_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第十五条（节选）　具体办法由市建设行政管理部门另行制定。
制定编制主体
-/
def check_c911e051243c_15 : Rule := ⟨"具体办法", "市建设行政管理部门", .prepare, "制定", false, true⟩
theorem rule_c911e051243c_15 (e : Evidence) :
    review check_c911e051243c_15 e = .missing ↔ gap check_c911e051243c_15 e :=
  gap_iff check_c911e051243c_15 e
example : tests check_c911e051243c_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第二十一条（节选）　征兵体格检查工作在市和区、县人民政府征兵办公室统一组织和协调下，由市和区、县卫生部门负责实施。
办理管理主体
-/
def check_881baf7c18cf_21 : Rule := ⟨"征兵体格检查工作在市和区、县人民政府征兵办公室统一组织和协调下，", "市和区、县卫生部门", .administer, "负责实施", false, false⟩
theorem rule_881baf7c18cf_21 (e : Evidence) :
    review check_881baf7c18cf_21 e = .missing ↔ gap check_881baf7c18cf_21 e :=
  gap_iff check_881baf7c18cf_21 e
example : tests check_881baf7c18cf_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第三十二条（节选）　义务兵及其家属优待金的支出纳入市和区、县人民政府的财政预算，其发放标准和管理办法由市人民政府制定。
制定编制主体
-/
def check_881baf7c18cf_32 : Rule := ⟨"义务兵及其家属优待金的支出纳入市和区、县人民政府的财政预算，其发放标准和管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_881baf7c18cf_32 (e : Evidence) :
    review check_881baf7c18cf_32 e = .missing ↔ gap check_881baf7c18cf_32 e :=
  gap_iff check_881baf7c18cf_32 e
example : tests check_881baf7c18cf_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第三十五条（节选）　本市逐步建立和完善义务兵风险基金，基金的来源、管理和使用办法，由市人民政府另行制定。
制定编制主体
-/
def check_881baf7c18cf_35 : Rule := ⟨"本市逐步建立和完善义务兵风险基金，基金的来源、管理和使用办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_881baf7c18cf_35 (e : Evidence) :
    review check_881baf7c18cf_35 e = .missing ↔ gap check_881baf7c18cf_35 e :=
  gap_iff check_881baf7c18cf_35 e
example : tests check_881baf7c18cf_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第二十条（节选）　具体办法由市民政部门另行制定。
制定编制主体
-/
def check_c72788648042_20 : Rule := ⟨"具体办法", "市民政部门", .prepare, "制定", false, true⟩
theorem rule_c72788648042_20 (e : Evidence) :
    review check_c72788648042_20 e = .missing ↔ gap check_c72788648042_20 e :=
  gap_iff check_c72788648042_20 e
example : tests check_c72788648042_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第十七条（节选）　技术市场基金的设立和管理办法，由市人民政府制定。
制定编制主体
-/
def check_2c0142faf49a_17 : Rule := ⟨"技术市场基金的设立和管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_2c0142faf49a_17 (e : Evidence) :
    review check_2c0142faf49a_17 e = .missing ↔ gap check_2c0142faf49a_17 e :=
  gap_iff check_2c0142faf49a_17 e
example : tests check_2c0142faf49a_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第二十六条（节选）　对于建筑面积在一定规模以下的建设项目，其内部排水设施的接入，由区水务部门负责连接排水与污水处理设施。
办理管理主体
-/
def check_efc9d9465cf8_26 : Rule := ⟨"对于建筑面积在一定规模以下的建设项目，其内部排水设施的接入，", "区水务部门", .administer, "负责连接排水与污水处理设施", false, false⟩
theorem rule_efc9d9465cf8_26 (e : Evidence) :
    review check_efc9d9465cf8_26 e = .missing ↔ gap check_efc9d9465cf8_26 e :=
  gap_iff check_efc9d9465cf8_26 e
example : tests check_efc9d9465cf8_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第四十二条（节选）　公共数据开放具体规则，由市经济信息化部门制定。
制定编制主体
-/
def check_73ae098bb7c2_42 : Rule := ⟨"公共数据开放具体规则，", "市经济信息化部门", .prepare, "制定", false, false⟩
theorem rule_73ae098bb7c2_42 (e : Evidence) :
    review check_73ae098bb7c2_42 e = .missing ↔ gap check_73ae098bb7c2_42 e :=
  gap_iff check_73ae098bb7c2_42 e
example : tests check_73ae098bb7c2_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第十五条（节选）　具体条件，由市人民政府的有关部门另行规定。
制定编制主体
-/
def check_108575d75441_15 : Rule := ⟨"具体条件，", "市人民政府的有关部门", .prepare, "规定", false, true⟩
theorem rule_108575d75441_15 (e : Evidence) :
    review check_108575d75441_15 e = .missing ↔ gap check_108575d75441_15 e :=
  gap_iff check_108575d75441_15 e
example : tests check_108575d75441_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第二十一条（节选）　营业性文化娱乐场所人员容量的具体标准由市文化行政管理部门规定。
制定编制主体
-/
def check_108575d75441_21 : Rule := ⟨"营业性文化娱乐场所人员容量的具体标准", "市文化行政管理部门", .prepare, "规定", false, false⟩
theorem rule_108575d75441_21 (e : Evidence) :
    review check_108575d75441_21 e = .missing ↔ gap check_108575d75441_21 e :=
  gap_iff check_108575d75441_21 e
example : tests check_108575d75441_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第十三条（节选）　市级文物保护单位由市文物行政管理部门提出建议名录，
制定编制主体
-/
def check_016c7267f7f9_13 : Rule := ⟨"市级文物保护单位", "市文物行政管理部门", .prepare, "提出建议名录", false, false⟩
theorem rule_016c7267f7f9_13 (e : Evidence) :
    review check_016c7267f7f9_13 e = .missing ↔ gap check_016c7267f7f9_13 e :=
  gap_iff check_016c7267f7f9_13 e
example : tests check_016c7267f7f9_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第十二条（节选）　确实无法调剂使用的，由财政部门安排预算资金，
办理管理主体
-/
def check_374ee63cd649_12 : Rule := ⟨"确实无法调剂使用的，", "财政部门", .administer, "安排预算资金", false, false⟩
theorem rule_374ee63cd649_12 (e : Evidence) :
    review check_374ee63cd649_12 e = .missing ↔ gap check_374ee63cd649_12 e :=
  gap_iff check_374ee63cd649_12 e
example : tests check_374ee63cd649_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第二十一条（节选）　专业民防应急救援组织的训练大纲、训练计划由组建部门制定并组织实施。
制定编制主体
-/
def check_aca421d320bd_21 : Rule := ⟨"专业民防应急救援组织的训练大纲、训练计划", "组建部门", .prepare, "制定并组织实施", false, false⟩
theorem rule_aca421d320bd_21 (e : Evidence) :
    review check_aca421d320bd_21 e = .missing ↔ gap check_aca421d320bd_21 e :=
  gap_iff check_aca421d320bd_21 e
example : tests check_aca421d320bd_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第二十九条（节选）　其他人员的民防教育，由乡、镇人民政府和街道办事处组织实施。
组织实施主体
-/
def check_aca421d320bd_29 : Rule := ⟨"其他人员的民防教育，", "乡、镇人民政府和街道办事处", .organize, "组织实施", false, false⟩
theorem rule_aca421d320bd_29 (e : Evidence) :
    review check_aca421d320bd_29 e = .missing ↔ gap check_aca421d320bd_29 e :=
  gap_iff check_aca421d320bd_29 e
example : tests check_aca421d320bd_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第三十一条（节选）　民防志愿者队伍的组建、培训和参加应急救援活动的办法，由市人民政府另行制定。
制定编制主体
-/
def check_aca421d320bd_31 : Rule := ⟨"民防志愿者队伍的组建、培训和参加应急救援活动的办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_aca421d320bd_31 (e : Evidence) :
    review check_aca421d320bd_31 e = .missing ↔ gap check_aca421d320bd_31 e :=
  gap_iff check_aca421d320bd_31 e
example : tests check_aca421d320bd_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第六条（节选）　缓冲区的具体管理要求，由市人民政府另行制定。
制定编制主体
-/
def check_fd9a52212196_6 : Rule := ⟨"缓冲区的具体管理要求，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_fd9a52212196_6 (e : Evidence) :
    review check_fd9a52212196_6 e = .missing ↔ gap check_fd9a52212196_6 e :=
  gap_iff check_fd9a52212196_6 e
example : tests check_fd9a52212196_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第二十五条（节选）　海上集装箱国际转运的具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_8e8be50d9280_25 : Rule := ⟨"海上集装箱国际转运的具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_8e8be50d9280_25 (e : Evidence) :
    review check_8e8be50d9280_25 e = .missing ↔ gap check_8e8be50d9280_25 e :=
  gap_iff check_8e8be50d9280_25 e
example : tests check_8e8be50d9280_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第三十八条（节选）　本市按照法律规定征收河道工程修建维护管理费，具体征收、使用和管理办法由市人民政府另行制定。
制定编制主体
-/
def check_b15b03ef2e8b_38 : Rule := ⟨"本市按照法律规定征收河道工程修建维护管理费，具体征收、使用和管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_b15b03ef2e8b_38 (e : Evidence) :
    review check_b15b03ef2e8b_38 e = .missing ↔ gap check_b15b03ef2e8b_38 e :=
  gap_iff check_b15b03ef2e8b_38 e
example : tests check_b15b03ef2e8b_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第十三条（节选）　乙、丙、丁级测绘资格由市测绘管理部门审批。
决定审批主体
-/
def check_8babb139263a_13 : Rule := ⟨"乙、丙、丁级测绘资格", "市测绘管理部门", .decide, "审批", false, false⟩
theorem rule_8babb139263a_13 (e : Evidence) :
    review check_8babb139263a_13 e = .missing ↔ gap check_8babb139263a_13 e :=
  gap_iff check_8babb139263a_13 e
example : tests check_8babb139263a_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第六十六条（节选）　外单位的专职消防队、志愿消防队参加扑救火灾所损耗的燃料、灭火剂和器材装备，由火灾发生地的人民政府补偿。
办理管理主体
-/
def check_7fa2c991aff9_66 : Rule := ⟨"外单位的专职消防队、志愿消防队参加扑救火灾所损耗的燃料、灭火剂和器材装备，", "火灾发生地的人民政府", .administer, "补偿", false, false⟩
theorem rule_7fa2c991aff9_66 (e : Evidence) :
    review check_7fa2c991aff9_66 e = .missing ↔ gap check_7fa2c991aff9_66 e :=
  gap_iff check_7fa2c991aff9_66 e
example : tests check_7fa2c991aff9_66 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第二十四条（节选）　燃气计量装置和燃气计量装置出口前的燃气管道及其附属设施，由燃气企业负责维护和更新。
办理管理主体
-/
def check_177d5a71248a_24 : Rule := ⟨"燃气计量装置和燃气计量装置出口前的燃气管道及其附属设施，", "燃气企业", .administer, "负责维护和更新", false, false⟩
theorem rule_177d5a71248a_24 (e : Evidence) :
    review check_177d5a71248a_24 e = .missing ↔ gap check_177d5a71248a_24 e :=
  gap_iff check_177d5a71248a_24 e
example : tests check_177d5a71248a_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第五十二条（节选）　生活垃圾跨区域处置环境补偿的具体办法，由市人民政府制定。
制定编制主体
-/
def check_247de5fb2342_52 : Rule := ⟨"生活垃圾跨区域处置环境补偿的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_247de5fb2342_52 (e : Evidence) :
    review check_247de5fb2342_52 e = .missing ↔ gap check_247de5fb2342_52 e :=
  gap_iff check_247de5fb2342_52 e
example : tests check_247de5fb2342_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第二十六条（节选）　具体选聘条件和程序，由知识产权相关管理部门确定并向社会公布。
决定审批主体
-/
def check_e20ebd3c05f8_26 : Rule := ⟨"具体选聘条件和程序，", "知识产权相关管理部门", .decide, "确定并向社会公布", false, false⟩
theorem rule_e20ebd3c05f8_26 (e : Evidence) :
    review check_e20ebd3c05f8_26 e = .missing ↔ gap check_e20ebd3c05f8_26 e :=
  gap_iff check_e20ebd3c05f8_26 e
example : tests check_e20ebd3c05f8_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第五条（节选）　本市建立党委领导下的市、区两级以宣传、党史研究、档案、文化旅游、规划资源、住房和城乡建设、退役军人事务、教育等部门和机构为主要成员单位的红色资源传承弘扬和保护利用联席会议机制，由联席会议负责统筹、指导、协调、推动红色资源传承弘扬和保护利用工作，
办理管理主体
-/
def check_37432314a98e_5 : Rule := ⟨"本市建立党委领导下的市、区两级以宣传、党史研究、档案、文化旅游、规划资源、住房和城乡建设、退役军人事务、教育等部门和机构为主要成员单位的红色资源传承弘扬和保护利用联席会议机制，", "联席会议", .administer, "负责统筹、指导、协调、推动红色资源传承弘扬和保护利用工作", false, false⟩
theorem rule_37432314a98e_5 (e : Evidence) :
    review check_37432314a98e_5 e = .missing ↔ gap check_37432314a98e_5 e :=
  gap_iff check_37432314a98e_5 e
example : tests check_37432314a98e_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第十八条（节选）　对不宜按区行政区域划分生产经营活动情况的统计调查对象，由市人民政府统计机构确认并实行统计管理。
决定审批主体
-/
def check_09241ef1afe9_18 : Rule := ⟨"对不宜按区行政区域划分生产经营活动情况的统计调查对象，", "市人民政府统计机构", .decide, "确认并实行统计管理", false, false⟩
theorem rule_09241ef1afe9_18 (e : Evidence) :
    review check_09241ef1afe9_18 e = .missing ↔ gap check_09241ef1afe9_18 e :=
  gap_iff check_09241ef1afe9_18 e
example : tests check_09241ef1afe9_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第二十三条（节选）　建设工程范围内保留的树木，在建设期间由建设单位负责养护。
办理管理主体
-/
def check_56ed3d6c96c9_23 : Rule := ⟨"建设工程范围内保留的树木，在建设期间", "建设单位", .administer, "负责养护", false, false⟩
theorem rule_56ed3d6c96c9_23 (e : Evidence) :
    review check_56ed3d6c96c9_23 e = .missing ↔ gap check_56ed3d6c96c9_23 e :=
  gap_iff check_56ed3d6c96c9_23 e
example : tests check_56ed3d6c96c9_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第九条（节选）　罢免区和乡镇人民代表大会代表，由区人民代表大会常务委员会主任会议组织进行。
组织实施主体
-/
def check_a0cea540447a_9 : Rule := ⟨"罢免区和乡镇人民代表大会代表，", "区人民代表大会常务委员会主任会议", .organize, "组织进行", false, false⟩
theorem rule_a0cea540447a_9 (e : Evidence) :
    review check_a0cea540447a_9 e = .missing ↔ gap check_a0cea540447a_9 e :=
  gap_iff check_a0cea540447a_9 e
example : tests check_a0cea540447a_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第十三条（节选）　罢免市人民代表大会代表的决议，由区人民代表大会常务委员会报市人民代表大会常务委员会备案，
办理管理主体
-/
def check_a0cea540447a_13 : Rule := ⟨"罢免市人民代表大会代表的决议，", "区人民代表大会常务委员会报市人民代表大会常务委员会", .administer, "备案", false, false⟩
theorem rule_a0cea540447a_13 (e : Evidence) :
    review check_a0cea540447a_13 e = .missing ↔ gap check_a0cea540447a_13 e :=
  gap_iff check_a0cea540447a_13 e
example : tests check_a0cea540447a_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第十五条（节选）　补选区人民代表大会代表，由区人民代表大会常务委员会主任会议组织进行；
组织实施主体
-/
def check_a0cea540447a_15 : Rule := ⟨"补选区人民代表大会代表，", "区人民代表大会常务委员会主任会议", .organize, "组织进行", false, false⟩
theorem rule_a0cea540447a_15 (e : Evidence) :
    review check_a0cea540447a_15 e = .missing ↔ gap check_a0cea540447a_15 e :=
  gap_iff check_a0cea540447a_15 e
example : tests check_a0cea540447a_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第十三条（节选）　本市职业学校教育主要由中等和高等职业学校实施。
组织实施主体
-/
def check_e2b9ecad8a81_13 : Rule := ⟨"本市职业学校教育主要", "中等和高等职业学校", .organize, "实施", false, false⟩
theorem rule_e2b9ecad8a81_13 (e : Evidence) :
    review check_e2b9ecad8a81_13 e = .missing ↔ gap check_e2b9ecad8a81_13 e :=
  gap_iff check_e2b9ecad8a81_13 e
example : tests check_e2b9ecad8a81_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第十六条（节选）　高等职业学校的设立，由市人民政府审批。
决定审批主体
-/
def check_e2b9ecad8a81_16 : Rule := ⟨"高等职业学校的设立，", "市人民政府", .decide, "审批", false, false⟩
theorem rule_e2b9ecad8a81_16 (e : Evidence) :
    review check_e2b9ecad8a81_16 e = .missing ↔ gap check_e2b9ecad8a81_16 e :=
  gap_iff check_e2b9ecad8a81_16 e
example : tests check_e2b9ecad8a81_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第六十条（节选）　职业学校的教师资格标准和专业技术职称（职务）评聘办法，由市教育行政部门、市人力资源社会保障部门制定。
制定编制主体
-/
def check_e2b9ecad8a81_60 : Rule := ⟨"职业学校的教师资格标准和专业技术职称（职务）评聘办法，", "市教育行政部门、市人力资源社会保障部门", .prepare, "制定", false, false⟩
theorem rule_e2b9ecad8a81_60 (e : Evidence) :
    review check_e2b9ecad8a81_60 e = .missing ↔ gap check_e2b9ecad8a81_60 e :=
  gap_iff check_e2b9ecad8a81_60 e
example : tests check_e2b9ecad8a81_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第二十五条（节选）　超标费的具体收费标准和征收、使用办法由市人民政府另行制定。
制定编制主体
-/
def check_7e65e32e17f3_25 : Rule := ⟨"超标费的具体收费标准和征收、使用办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_7e65e32e17f3_25 (e : Evidence) :
    review check_7e65e32e17f3_25 e = .missing ↔ gap check_7e65e32e17f3_25 e :=
  gap_iff check_7e65e32e17f3_25 e
example : tests check_7e65e32e17f3_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第三十五条（节选）　劳动者终止或解除劳动合同后发现患有职业病的，其职业病的医疗费用由造成该职业病的单位负责，
办理管理主体
-/
def check_7e65e32e17f3_35 : Rule := ⟨"劳动者终止或解除劳动合同后发现患有职业病的，其职业病的医疗费用", "造成该职业病的单位", .administer, "负责", false, false⟩
theorem rule_7e65e32e17f3_35 (e : Evidence) :
    review check_7e65e32e17f3_35 e = .missing ↔ gap check_7e65e32e17f3_35 e :=
  gap_iff check_7e65e32e17f3_35 e
example : tests check_7e65e32e17f3_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第十八条（节选）　本市实行固定资产投资项目节能审查制度，对项目用能和碳排放情况开展综合评价，具体实施办法由本市节能主管部门另行制定。
制定编制主体
-/
def check_0ed908e1adff_18 : Rule := ⟨"本市实行固定资产投资项目节能审查制度，对项目用能和碳排放情况开展综合评价，具体实施办法", "本市节能主管部门", .prepare, "制定", false, true⟩
theorem rule_0ed908e1adff_18 (e : Evidence) :
    review check_0ed908e1adff_18 e = .missing ↔ gap check_0ed908e1adff_18 e :=
  gap_iff check_0ed908e1adff_18 e
example : tests check_0ed908e1adff_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第十一条（节选）　具有全市代表性的行业协会、行业性商会以及异地商会，由市民政部门负责登记。
办理管理主体
-/
def check_3795c534d58a_11 : Rule := ⟨"具有全市代表性的行业协会、行业性商会以及异地商会，", "市民政部门", .administer, "负责登记", false, false⟩
theorem rule_3795c534d58a_11 (e : Evidence) :
    review check_3795c534d58a_11 e = .missing ↔ gap check_3795c534d58a_11 e :=
  gap_iff check_3795c534d58a_11 e
example : tests check_3795c534d58a_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第十条（节选）　街道办事处依法开展行政执法，具体工作由街道办事处所属的综合行政执法机构承担。
办理管理主体
-/
def check_bc3d8a37042e_10 : Rule := ⟨"街道办事处依法开展行政执法，具体工作", "街道办事处所属的综合行政执法机构", .administer, "承担", false, false⟩
theorem rule_bc3d8a37042e_10 (e : Evidence) :
    review check_bc3d8a37042e_10 e = .missing ↔ gap check_bc3d8a37042e_10 e :=
  gap_iff check_bc3d8a37042e_10 e
example : tests check_bc3d8a37042e_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第二十五条（节选）　开展计量器具强制检定业务的机构，由市计量行政部门统一组织设置。
组织实施主体
-/
def check_65e3201e740e_25 : Rule := ⟨"开展计量器具强制检定业务的机构，", "市计量行政部门", .organize, "统一组织设置", false, false⟩
theorem rule_65e3201e740e_25 (e : Evidence) :
    review check_65e3201e740e_25 e = .missing ↔ gap check_65e3201e740e_25 e :=
  gap_iff check_65e3201e740e_25 e
example : tests check_65e3201e740e_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第十一条（节选）　本市积极推进建立道路运输公共信息网络系统，具体实施办法由市人民政府制定。
制定编制主体
-/
def check_2306ce51d710_11 : Rule := ⟨"本市积极推进建立道路运输公共信息网络系统，具体实施办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_2306ce51d710_11 (e : Evidence) :
    review check_2306ce51d710_11 e = .missing ↔ gap check_2306ce51d710_11 e :=
  gap_iff check_2306ce51d710_11 e
example : tests check_2306ce51d710_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第十二条（节选）　地方重点保护野生动物名录由市野生动物保护主管部门拟订，
制定编制主体
-/
def check_60f84f94d5f0_12 : Rule := ⟨"地方重点保护野生动物名录", "市野生动物保护主管部门", .prepare, "拟订", false, false⟩
theorem rule_60f84f94d5f0_12 (e : Evidence) :
    review check_60f84f94d5f0_12 e = .missing ↔ gap check_60f84f94d5f0_12 e :=
  gap_iff check_60f84f94d5f0_12 e
example : tests check_60f84f94d5f0_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第七条（节选）　具体措施由市人民政府制定。
制定编制主体
-/
def check_6ce655c35f24_7 : Rule := ⟨"具体措施", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_6ce655c35f24_7 (e : Evidence) :
    review check_6ce655c35f24_7 e = .missing ↔ gap check_6ce655c35f24_7 e :=
  gap_iff check_6ce655c35f24_7 e
example : tests check_6ce655c35f24_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第四十五条（节选）　小型餐饮服务提供者办理临时备案的具体要求、标准及相应的退出机制，由市人民政府另行制定。
制定编制主体
-/
def check_aabc3adf7d85_45 : Rule := ⟨"小型餐饮服务提供者办理临时备案的具体要求、标准及相应的退出机制，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_aabc3adf7d85_45 (e : Evidence) :
    review check_aabc3adf7d85_45 e = .missing ↔ gap check_aabc3adf7d85_45 e :=
  gap_iff check_aabc3adf7d85_45 e
example : tests check_aabc3adf7d85_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第八十一条（节选）　评定的具体办法由市市场监督管理部门制定。
制定编制主体
-/
def check_aabc3adf7d85_81 : Rule := ⟨"评定的具体办法", "市市场监督管理部门", .prepare, "制定", false, false⟩
theorem rule_aabc3adf7d85_81 (e : Evidence) :
    review check_aabc3adf7d85_81 e = .missing ↔ gap check_aabc3adf7d85_81 e :=
  gap_iff check_aabc3adf7d85_81 e
example : tests check_aabc3adf7d85_81 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第三十九条（节选）　具体办法由市物价、财政、教育等部门另行规定。
制定编制主体
-/
def check_5afeaa5b644d_39 : Rule := ⟨"具体办法", "市物价、财政、教育等部门", .prepare, "规定", false, true⟩
theorem rule_5afeaa5b644d_39 (e : Evidence) :
    review check_5afeaa5b644d_39 e = .missing ↔ gap check_5afeaa5b644d_39 e :=
  gap_iff check_5afeaa5b644d_39 e
example : tests check_5afeaa5b644d_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第四十一条（节选）　高等教育投入评估咨询委员会的人员组成、职权以及议事规则等具体事项，由市教育、财政等部门另行规定。
制定编制主体
-/
def check_5afeaa5b644d_41 : Rule := ⟨"高等教育投入评估咨询委员会的人员组成、职权以及议事规则等具体事项，", "市教育、财政等部门", .prepare, "规定", false, true⟩
theorem rule_5afeaa5b644d_41 (e : Evidence) :
    review check_5afeaa5b644d_41 e = .missing ↔ gap check_5afeaa5b644d_41 e :=
  gap_iff check_5afeaa5b644d_41 e
example : tests check_5afeaa5b644d_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第二条（节选）　滨水公共空间的具体范围，由市住房城乡建设管理部门根据规划组织确定，
决定审批主体
-/
def check_4eb9d9312d05_2 : Rule := ⟨"滨水公共空间的具体范围，", "市住房城乡建设管理部门根据规划组织", .decide, "确定", false, false⟩
theorem rule_4eb9d9312d05_2 (e : Evidence) :
    review check_4eb9d9312d05_2 e = .missing ↔ gap check_4eb9d9312d05_2 e :=
  gap_iff check_4eb9d9312d05_2 e
example : tests check_4eb9d9312d05_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
