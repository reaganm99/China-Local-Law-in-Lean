import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第二十六条（节选）　分级监管办法由省交通运输主管部门规定。
制定编制主体
-/
def check_a0174035763a_26 : Rule := ⟨"分级监管办法", "省交通运输主管部门", .prepare, "规定", false, false⟩
theorem rule_a0174035763a_26 (e : Evidence) :
    review check_a0174035763a_26 e = .missing ↔ gap check_a0174035763a_26 e :=
  gap_iff check_a0174035763a_26 e
example : tests check_a0174035763a_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第四十条（节选）　具体办法由省交通运输主管部门规定。
制定编制主体
-/
def check_a0174035763a_40 : Rule := ⟨"具体办法", "省交通运输主管部门", .prepare, "规定", false, false⟩
theorem rule_a0174035763a_40 (e : Evidence) :
    review check_a0174035763a_40 e = .missing ↔ gap check_a0174035763a_40 e :=
  gap_iff check_a0174035763a_40 e
example : tests check_a0174035763a_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第十四条（节选）　代表在闭会期间提出的建议、批评和意见，由省人民代表大会常务委员会代表工作机构受理。
办理管理主体
-/
def check_79caa0aa885c_14 : Rule := ⟨"代表在闭会期间提出的建议、批评和意见，", "省人民代表大会常务委员会代表工作机构", .administer, "受理", false, false⟩
theorem rule_79caa0aa885c_14 (e : Evidence) :
    review check_79caa0aa885c_14 e = .missing ↔ gap check_79caa0aa885c_14 e :=
  gap_iff check_79caa0aa885c_14 e
example : tests check_79caa0aa885c_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第十三条（节选）　集中任命时，作拟任职发言的人选由主任会议决定。
决定审批主体
-/
def check_17a953c60732_13 : Rule := ⟨"集中任命时，作拟任职发言的人选", "主任会议", .decide, "决定", false, false⟩
theorem rule_17a953c60732_13 (e : Evidence) :
    review check_17a953c60732_13 e = .missing ↔ gap check_17a953c60732_13 e :=
  gap_iff check_17a953c60732_13 e
example : tests check_17a953c60732_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第十九条（节选）　在省人民代表大会闭会期间，由省人大常委会决定撤销个别副省长的职务；
决定审批主体
-/
def check_17a953c60732_19 : Rule := ⟨"在省人民代表大会闭会期间，", "省人大常委会", .decide, "决定撤销个别副省长的职务", false, false⟩
theorem rule_17a953c60732_19 (e : Evidence) :
    review check_17a953c60732_19 e = .missing ↔ gap check_17a953c60732_19 e :=
  gap_iff check_17a953c60732_19 e
example : tests check_17a953c60732_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第六条（节选）　常务委员会开会日期由主任会议决定；
决定审批主体
-/
def check_47248d851c8c_6 : Rule := ⟨"常务委员会开会日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_47248d851c8c_6 (e : Evidence) :
    review check_47248d851c8c_6 e = .missing ↔ gap check_47248d851c8c_6 e :=
  gap_iff check_47248d851c8c_6 e
example : tests check_47248d851c8c_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二十四条（节选）　列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，由主任会议决定交有关的专门委员会审议、提出报告；
决定审批主体
-/
def check_47248d851c8c_24 : Rule := ⟨"列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，", "主任会议", .decide, "决定交有关的专门委员会审议、提出报告", false, false⟩
theorem rule_47248d851c8c_24 (e : Evidence) :
    review check_47248d851c8c_24 e = .missing ↔ gap check_47248d851c8c_24 e :=
  gap_iff check_47248d851c8c_24 e
example : tests check_47248d851c8c_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第四十三条（节选）　议案和有关报告经审议，需要交付表决的，由主任会议决定交付常务委员会全体会议表决。
决定审批主体
-/
def check_47248d851c8c_43 : Rule := ⟨"议案和有关报告经审议，需要交付表决的，", "主任会议", .decide, "决定交付常务委员会全体会议表决", false, false⟩
theorem rule_47248d851c8c_43 (e : Evidence) :
    review check_47248d851c8c_43 e = .missing ↔ gap check_47248d851c8c_43 e :=
  gap_iff check_47248d851c8c_43 e
example : tests check_47248d851c8c_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第四条（节选）　会议召开的日期、地点，由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_c378060d1ceb_4 : Rule := ⟨"会议召开的日期、地点，", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_c378060d1ceb_4 (e : Evidence) :
    review check_c378060d1ceb_4 e = .missing ↔ gap check_c378060d1ceb_4 e :=
  gap_iff check_c378060d1ceb_4 e
example : tests check_c378060d1ceb_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第十条（节选）　在每届省人民代表大会第一次会议前，由上届省人民代表大会常务委员会提出本次省人民代表大会会议的计划预算审查委员会组成人员名单草案，
制定编制主体
-/
def check_c378060d1ceb_10 : Rule := ⟨"在每届省人民代表大会第一次会议前，", "上届省人民代表大会常务委员会", .prepare, "提出本次省人民代表大会会议的计划预算审查委员会组成人员名单草案", false, false⟩
theorem rule_c378060d1ceb_10 (e : Evidence) :
    review check_c378060d1ceb_10 e = .missing ↔ gap check_c378060d1ceb_10 e :=
  gap_iff check_c378060d1ceb_10 e
example : tests check_c378060d1ceb_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第十五条（节选）　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_c378060d1ceb_15 : Rule := ⟨"代表团审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_c378060d1ceb_15 (e : Evidence) :
    review check_c378060d1ceb_15 e = .missing ↔ gap check_c378060d1ceb_15 e :=
  gap_iff check_c378060d1ceb_15 e
example : tests check_c378060d1ceb_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第二十一条（节选）　旁听办法由省人民代表大会常务委员会办事机构另行规定。
制定编制主体
-/
def check_c378060d1ceb_21 : Rule := ⟨"旁听办法", "省人民代表大会常务委员会办事机构", .prepare, "规定", false, true⟩
theorem rule_c378060d1ceb_21 (e : Evidence) :
    review check_c378060d1ceb_21 e = .missing ↔ gap check_c378060d1ceb_21 e :=
  gap_iff check_c378060d1ceb_21 e
example : tests check_c378060d1ceb_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第二十二条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由主席团会议决定。
决定审批主体
-/
def check_c378060d1ceb_22 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "主席团会议", .decide, "决定", false, false⟩
theorem rule_c378060d1ceb_22 (e : Evidence) :
    review check_c378060d1ceb_22 e = .missing ↔ gap check_c378060d1ceb_22 e :=
  gap_iff check_c378060d1ceb_22 e
example : tests check_c378060d1ceb_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三十条（节选）　经主席团决定不列入会议议程的议案，由主席团交付省人民代表大会有关的专门委员会审议，
决定审批主体
-/
def check_c378060d1ceb_30 : Rule := ⟨"经主席团决定不列入会议议程的议案，", "主席团交付省人民代表大会有关的专门委员会", .decide, "审议", false, false⟩
theorem rule_c378060d1ceb_30 (e : Evidence) :
    review check_c378060d1ceb_30 e = .missing ↔ gap check_c378060d1ceb_30 e :=
  gap_iff check_c378060d1ceb_30 e
example : tests check_c378060d1ceb_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第七十二条（节选）　省人民代表大会通过的地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_c378060d1ceb_72 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_c378060d1ceb_72 (e : Evidence) :
    review check_c378060d1ceb_72 e = .missing ↔ gap check_c378060d1ceb_72 e :=
  gap_iff check_c378060d1ceb_72 e
example : tests check_c378060d1ceb_72 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三十条（节选）　区域、行业平等协商企业方代表由区域、行业的企业组织推举产生；
组织实施主体
-/
def check_4bce3ffa604a_30 : Rule := ⟨"区域、行业平等协商企业方代表", "区域、行业的企业", .organize, "组织推举产生", false, false⟩
theorem rule_4bce3ffa604a_30 (e : Evidence) :
    review check_4bce3ffa604a_30 e = .missing ↔ gap check_4bce3ffa604a_30 e :=
  gap_iff check_4bce3ffa604a_30 e
example : tests check_4bce3ffa604a_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第三十二条（节选）　公共法律服务热线平台由设区的市司法行政部门负责建设，
办理管理主体
-/
def check_27f7e175cdb4_32 : Rule := ⟨"公共法律服务热线平台", "设区的市司法行政部门", .administer, "负责建设", false, false⟩
theorem rule_27f7e175cdb4_32 (e : Evidence) :
    review check_27f7e175cdb4_32 e = .missing ↔ gap check_27f7e175cdb4_32 e :=
  gap_iff check_27f7e175cdb4_32 e
example : tests check_27f7e175cdb4_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第十一条（节选）　烈士遗属、因公牺牲军人遗属和病故军人遗属相应证件的式样由省退役军人事务主管部门规定。
制定编制主体
-/
def check_bf0e4d708f81_11 : Rule := ⟨"烈士遗属、因公牺牲军人遗属和病故军人遗属相应证件的式样", "省退役军人事务主管部门", .prepare, "规定", false, false⟩
theorem rule_bf0e4d708f81_11 (e : Evidence) :
    review check_bf0e4d708f81_11 e = .missing ↔ gap check_bf0e4d708f81_11 e :=
  gap_iff check_bf0e4d708f81_11 e
example : tests check_bf0e4d708f81_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第二十九条（节选）　村集体经济组织完成股份合作制改造后，由县（市、区）人民政府颁发村股份经济合作社证明书。
办理管理主体
-/
def check_5d5bd3105c82_29 : Rule := ⟨"村集体经济组织完成股份合作制改造后，", "县（市、区）人民政府", .administer, "颁发村股份经济合作社证明书", false, false⟩
theorem rule_5d5bd3105c82_29 (e : Evidence) :
    review check_5d5bd3105c82_29 e = .missing ↔ gap check_5d5bd3105c82_29 e :=
  gap_iff check_5d5bd3105c82_29 e
example : tests check_5d5bd3105c82_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第三十四条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_6dd90267e2bc_34 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_6dd90267e2bc_34 (e : Evidence) :
    review check_6dd90267e2bc_34 e = .missing ↔ gap check_6dd90267e2bc_34 e :=
  gap_iff check_6dd90267e2bc_34 e
example : tests check_6dd90267e2bc_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第二十二条（节选）　人均筹资额的具体标准，由统筹地区人民政府规定。
制定编制主体
-/
def check_52971fd3a364_22 : Rule := ⟨"人均筹资额的具体标准，", "统筹地区人民政府", .prepare, "规定", false, false⟩
theorem rule_52971fd3a364_22 (e : Evidence) :
    review check_52971fd3a364_22 e = .missing ↔ gap check_52971fd3a364_22 e :=
  gap_iff check_52971fd3a364_22 e
example : tests check_52971fd3a364_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第二十四条（节选）　转换接续的具体办法由省医疗保障主管部门规定。
制定编制主体
-/
def check_52971fd3a364_24 : Rule := ⟨"转换接续的具体办法", "省医疗保障主管部门", .prepare, "规定", false, false⟩
theorem rule_52971fd3a364_24 (e : Evidence) :
    review check_52971fd3a364_24 e = .missing ↔ gap check_52971fd3a364_24 e :=
  gap_iff check_52971fd3a364_24 e
example : tests check_52971fd3a364_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第二十二条（节选）　国家机关工作人员在捐赠管理工作中滥用职权、玩忽职守、徇私舞弊的，由有关部门依法处理。
办理管理主体
-/
def check_2e8ccd247d08_22 : Rule := ⟨"国家机关工作人员在捐赠管理工作中滥用职权、玩忽职守、徇私舞弊的，", "有关部门", .administer, "处理", true, false⟩
theorem rule_2e8ccd247d08_22 (e : Evidence) :
    review check_2e8ccd247d08_22 e = .missing ↔ gap check_2e8ccd247d08_22 e :=
  gap_iff check_2e8ccd247d08_22 e
example : tests check_2e8ccd247d08_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第七条（节选）　保护区总体规划由保护区管理机构组织编制，
组织实施主体
-/
def check_c28bcea0a3d9_7 : Rule := ⟨"保护区总体规划", "保护区管理机构", .organize, "组织编制", false, false⟩
theorem rule_c28bcea0a3d9_7 (e : Evidence) :
    review check_c28bcea0a3d9_7 e = .missing ↔ gap check_c28bcea0a3d9_7 e :=
  gap_iff check_c28bcea0a3d9_7 e
example : tests check_c28bcea0a3d9_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第十九条（节选）　保护区保护、建设、管理所需经费，由海洋行政主管部门和保护区所在地县级以上人民政府安排。
办理管理主体
-/
def check_c28bcea0a3d9_19 : Rule := ⟨"保护区保护、建设、管理所需经费，", "海洋行政主管部门和保护区所在地县级以上人民政府", .administer, "安排", false, false⟩
theorem rule_c28bcea0a3d9_19 (e : Evidence) :
    review check_c28bcea0a3d9_19 e = .missing ↔ gap check_c28bcea0a3d9_19 e :=
  gap_iff check_c28bcea0a3d9_19 e
example : tests check_c28bcea0a3d9_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第十六条（节选）　县级人民代表大会代表的具体名额，由省人民代表大会常务委员会依法确定，
决定审批主体
-/
def check_9ec180083ac7_16 : Rule := ⟨"县级人民代表大会代表的具体名额，", "省人民代表大会常务委员会", .decide, "确定", true, false⟩
theorem rule_9ec180083ac7_16 (e : Evidence) :
    review check_9ec180083ac7_16 e = .missing ↔ gap check_9ec180083ac7_16 e :=
  gap_iff check_9ec180083ac7_16 e
example : tests check_9ec180083ac7_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第三十六条（节选）　在预选前，由选举委员会发布预选公告，
公告发布主体
-/
def check_9ec180083ac7_36 : Rule := ⟨"在预选前，", "选举委员会", .publish, "发布预选公告", false, false⟩
theorem rule_9ec180083ac7_36 (e : Evidence) :
    review check_9ec180083ac7_36 e = .missing ↔ gap check_9ec180083ac7_36 e :=
  gap_iff check_9ec180083ac7_36 e
example : tests check_9ec180083ac7_36 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第七条（节选）　规划的具体编制规范由省发展改革主管部门制定。
制定编制主体
-/
def check_df5b44209454_7 : Rule := ⟨"规划的具体编制规范", "省发展改革主管部门", .prepare, "制定", false, false⟩
theorem rule_df5b44209454_7 (e : Evidence) :
    review check_df5b44209454_7 e = .missing ↔ gap check_df5b44209454_7 e :=
  gap_iff check_df5b44209454_7 e
example : tests check_df5b44209454_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第三十三条（节选）　规划实施中遇到的重大问题，由本级人民政府协调解决；
组织实施主体
-/
def check_df5b44209454_33 : Rule := ⟨"规划实施中遇到的重大问题，", "本级人民政府", .organize, "协调解决", false, false⟩
theorem rule_df5b44209454_33 (e : Evidence) :
    review check_df5b44209454_33 e = .missing ↔ gap check_df5b44209454_33 e :=
  gap_iff check_df5b44209454_33 e
example : tests check_df5b44209454_33 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第十八条（节选）　国土空间详细规划由设区的市、县（市）自然资源主管部门组织编制，
组织实施主体
-/
def check_60cad60d0f0b_18 : Rule := ⟨"国土空间详细规划", "设区的市、县（市）自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_60cad60d0f0b_18 (e : Evidence) :
    review check_60cad60d0f0b_18 e = .missing ↔ gap check_60cad60d0f0b_18 e :=
  gap_iff check_60cad60d0f0b_18 e
example : tests check_60cad60d0f0b_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第五十一条（节选）　对符合国土空间详细规划和规划条件的，由设区的市、县（市）自然资源主管部门核发建设工程规划许可证，
办理管理主体
-/
def check_60cad60d0f0b_51 : Rule := ⟨"对符合国土空间详细规划和规划条件的，", "设区的市、县（市）自然资源主管部门", .administer, "核发建设工程规划许可证", false, false⟩
theorem rule_60cad60d0f0b_51 (e : Evidence) :
    review check_60cad60d0f0b_51 e = .missing ↔ gap check_60cad60d0f0b_51 e :=
  gap_iff check_60cad60d0f0b_51 e
example : tests check_60cad60d0f0b_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第二十二条（节选）　最低补偿建筑面积和低收入住房困难家庭的具体标准由设区的市、县（市、区）人民政府规定；
制定编制主体
-/
def check_384a6841e707_22 : Rule := ⟨"最低补偿建筑面积和低收入住房困难家庭的具体标准", "设区的市、县（市、区）人民政府", .prepare, "规定", false, false⟩
theorem rule_384a6841e707_22 (e : Evidence) :
    review check_384a6841e707_22 e = .missing ↔ gap check_384a6841e707_22 e :=
  gap_iff check_384a6841e707_22 e
example : tests check_384a6841e707_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第二十二条（节选）　土地整治项目由县（市、区）国土资源主管部门组织有关部门和专家进行验收。
组织实施主体
-/
def check_0c33a0f57465_22 : Rule := ⟨"土地整治项目", "县（市、区）国土资源主管部门", .organize, "组织有关部门和专家进行验收", false, false⟩
theorem rule_0c33a0f57465_22 (e : Evidence) :
    review check_0c33a0f57465_22 e = .missing ↔ gap check_0c33a0f57465_22 e :=
  gap_iff check_0c33a0f57465_22 e
example : tests check_0c33a0f57465_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第十二条（节选）　城镇开发边界内的详细规划，由设区的市、县（市）自然资源主管部门组织编制，
组织实施主体
-/
def check_e17812b3f9ad_12 : Rule := ⟨"城镇开发边界内的详细规划，", "设区的市、县（市）自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_e17812b3f9ad_12 (e : Evidence) :
    review check_e17812b3f9ad_12 e = .missing ↔ gap check_e17812b3f9ad_12 e :=
  gap_iff check_e17812b3f9ad_12 e
example : tests check_e17812b3f9ad_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第二十五条（节选）　具体办法由设区的市、县（市、区）人民政府制定。
制定编制主体
-/
def check_e17812b3f9ad_25 : Rule := ⟨"具体办法", "设区的市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_e17812b3f9ad_25 (e : Evidence) :
    review check_e17812b3f9ad_25 e = .missing ↔ gap check_e17812b3f9ad_25 e :=
  gap_iff check_e17812b3f9ad_25 e
example : tests check_e17812b3f9ad_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第十一条（节选）　省人民代表大会常务委员会的立法规划和立法计划，由省人民代表大会常务委员会法制工作委员会负责编制，
办理管理主体
-/
def check_c36d7bfedabb_11 : Rule := ⟨"省人民代表大会常务委员会的立法规划和立法计划，", "省人民代表大会常务委员会法制工作委员会", .administer, "负责编制", false, false⟩
theorem rule_c36d7bfedabb_11 (e : Evidence) :
    review check_c36d7bfedabb_11 e = .missing ↔ gap check_c36d7bfedabb_11 e :=
  gap_iff check_c36d7bfedabb_11 e
example : tests check_c36d7bfedabb_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第四十九条（节选）　常务委员会通过的地方性法规，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_c36d7bfedabb_49 : Rule := ⟨"常务委员会通过的地方性法规，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_c36d7bfedabb_49 (e : Evidence) :
    review check_c36d7bfedabb_49 e = .missing ↔ gap check_c36d7bfedabb_49 e :=
  gap_iff check_c36d7bfedabb_49 e
example : tests check_c36d7bfedabb_49 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第六十九条（节选）　报请批准的地方性法规，由省人民代表大会常务委员会主任会议决定提请常务委员会会议审查批准。
决定审批主体
-/
def check_c36d7bfedabb_69 : Rule := ⟨"报请批准的地方性法规，", "省人民代表大会常务委员会主任会议", .decide, "决定提请常务委员会会议审查批准", false, false⟩
theorem rule_c36d7bfedabb_69 (e : Evidence) :
    review check_c36d7bfedabb_69 e = .missing ↔ gap check_c36d7bfedabb_69 e :=
  gap_iff check_c36d7bfedabb_69 e
example : tests check_c36d7bfedabb_69 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第七十八条（节选）　经省人民代表大会常务委员会批准的地方性法规，由设区的市人民代表大会常务委员会发布公告予以公布。
公告发布主体
-/
def check_c36d7bfedabb_78 : Rule := ⟨"经省人民代表大会常务委员会批准的地方性法规，", "设区的市人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_c36d7bfedabb_78 (e : Evidence) :
    review check_c36d7bfedabb_78 e = .missing ↔ gap check_c36d7bfedabb_78 e :=
  gap_iff check_c36d7bfedabb_78 e
example : tests check_c36d7bfedabb_78 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八十九条（节选）　省人民代表大会法制委员会研究拟订省地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_c36d7bfedabb_89 : Rule := ⟨"省人民代表大会法制委员会研究拟订省地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_c36d7bfedabb_89 (e : Evidence) :
    review check_c36d7bfedabb_89 e = .missing ↔ gap check_c36d7bfedabb_89 e :=
  gap_iff check_c36d7bfedabb_89 e
example : tests check_c36d7bfedabb_89 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第二十三条（节选）　实行自我管理的住宅小区，由业主委员会负责；
办理管理主体
-/
def check_6d2c6d399ac6_23 : Rule := ⟨"实行自我管理的住宅小区，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_6d2c6d399ac6_23 (e : Evidence) :
    review check_6d2c6d399ac6_23 e = .missing ↔ gap check_6d2c6d399ac6_23 e :=
  gap_iff check_6d2c6d399ac6_23 e
example : tests check_6d2c6d399ac6_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第二十四条（节选）　跨行政区域的，由共同的上一级人民政府市容环境卫生主管部门确定，
决定审批主体
-/
def check_6d2c6d399ac6_24 : Rule := ⟨"跨行政区域的，", "共同的上一级人民政府市容环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_6d2c6d399ac6_24 (e : Evidence) :
    review check_6d2c6d399ac6_24 e = .missing ↔ gap check_6d2c6d399ac6_24 e :=
  gap_iff check_6d2c6d399ac6_24 e
example : tests check_6d2c6d399ac6_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第九条（节选）　城市和县人民政府所在地镇的总体城市设计和详细城市设计，由城市、县人民政府自然资源主管部门组织编制。
组织实施主体
-/
def check_13650b78b3d6_9 : Rule := ⟨"城市和县人民政府所在地镇的总体城市设计和详细城市设计，", "城市、县人民政府自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_13650b78b3d6_9 (e : Evidence) :
    review check_13650b78b3d6_9 e = .missing ↔ gap check_13650b78b3d6_9 e :=
  gap_iff check_13650b78b3d6_9 e
example : tests check_13650b78b3d6_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第十六条（节选）　重点大气污染物排污权有偿使用和交易制度以及政府回购的具体办法，由省人民政府规定。
制定编制主体
-/
def check_54f0da2e9810_16 : Rule := ⟨"重点大气污染物排污权有偿使用和交易制度以及政府回购的具体办法，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_54f0da2e9810_16 (e : Evidence) :
    review check_54f0da2e9810_16 e = .missing ↔ gap check_54f0da2e9810_16 e :=
  gap_iff check_54f0da2e9810_16 e
example : tests check_54f0da2e9810_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第四条（节选）　综合协调的具体工作由文物行政部门承担。
办理管理主体
-/
def check_eba578d8fae2_4 : Rule := ⟨"综合协调的具体工作", "文物行政部门", .administer, "承担", false, false⟩
theorem rule_eba578d8fae2_4 (e : Evidence) :
    review check_eba578d8fae2_4 e = .missing ↔ gap check_eba578d8fae2_4 e :=
  gap_iff check_eba578d8fae2_4 e
example : tests check_eba578d8fae2_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第八条（节选）　省级失业保险调剂金筹集、管理和使用的具体办法，由省人民政府规定。
制定编制主体
-/
def check_42b2993ab379_8 : Rule := ⟨"省级失业保险调剂金筹集、管理和使用的具体办法，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_42b2993ab379_8 (e : Evidence) :
    review check_42b2993ab379_8 e = .missing ↔ gap check_42b2993ab379_8 e :=
  gap_iff check_42b2993ab379_8 e
example : tests check_42b2993ab379_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第二十六条（节选）　具体补贴办法由统筹地区人民政府规定。
制定编制主体
-/
def check_42b2993ab379_26 : Rule := ⟨"具体补贴办法", "统筹地区人民政府", .prepare, "规定", false, false⟩
theorem rule_42b2993ab379_26 (e : Evidence) :
    review check_42b2993ab379_26 e = .missing ↔ gap check_42b2993ab379_26 e :=
  gap_iff check_42b2993ab379_26 e
example : tests check_42b2993ab379_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第十六条（节选）　扩建、异地重建寺观教堂，由宗教活动场所向拟扩建、异地重建场所所在地的县（市、区）宗教事务部门提出申请，
制定编制主体
-/
def check_438661073c0e_16 : Rule := ⟨"扩建、异地重建寺观教堂，", "宗教活动场所向拟扩建、异地重建场所所在地的县（市、区）宗教事务部门", .prepare, "提出申请", false, false⟩
theorem rule_438661073c0e_16 (e : Evidence) :
    review check_438661073c0e_16 e = .missing ↔ gap check_438661073c0e_16 e :=
  gap_iff check_438661073c0e_16 e
example : tests check_438661073c0e_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第二十一条（节选）　国家没有规定的，由省级农业技术推广部门制定。
制定编制主体
-/
def check_f05d2daff2d5_21 : Rule := ⟨"国家没有规定的，", "省级农业技术推广部门", .prepare, "制定", false, false⟩
theorem rule_f05d2daff2d5_21 (e : Evidence) :
    review check_f05d2daff2d5_21 e = .missing ↔ gap check_f05d2daff2d5_21 e :=
  gap_iff check_f05d2daff2d5_21 e
example : tests check_f05d2daff2d5_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第二十八条（节选）　具体办法由省人民政府规定。
制定编制主体
-/
def check_f05d2daff2d5_28 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_f05d2daff2d5_28 (e : Evidence) :
    review check_f05d2daff2d5_28 e = .missing ↔ gap check_f05d2daff2d5_28 e :=
  gap_iff check_f05d2daff2d5_28 e
example : tests check_f05d2daff2d5_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第三条（节选）　归侨、侨眷身份需要确认的，由县级以上人民政府侨务主管部门确认。
决定审批主体
-/
def check_964c4b0f9b44_3 : Rule := ⟨"归侨、侨眷身份需要确认的，", "县级以上人民政府侨务主管部门", .decide, "确认", false, false⟩
theorem rule_964c4b0f9b44_3 (e : Evidence) :
    review check_964c4b0f9b44_3 e = .missing ↔ gap check_964c4b0f9b44_3 e :=
  gap_iff check_964c4b0f9b44_3 e
example : tests check_964c4b0f9b44_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第十七条（节选）　具体办法由省人民政府有关主管部门制定。
制定编制主体
-/
def check_964c4b0f9b44_17 : Rule := ⟨"具体办法", "省人民政府有关主管部门", .prepare, "制定", false, false⟩
theorem rule_964c4b0f9b44_17 (e : Evidence) :
    review check_964c4b0f9b44_17 e = .missing ↔ gap check_964c4b0f9b44_17 e :=
  gap_iff check_964c4b0f9b44_17 e
example : tests check_964c4b0f9b44_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第十一条（节选）　具体适用范围和实施办法，由县（市、区）人民政府规定。
制定编制主体
-/
def check_8862429a8bcc_11 : Rule := ⟨"具体适用范围和实施办法，", "县（市、区）人民政府", .prepare, "规定", false, false⟩
theorem rule_8862429a8bcc_11 (e : Evidence) :
    review check_8862429a8bcc_11 e = .missing ↔ gap check_8862429a8bcc_11 e :=
  gap_iff check_8862429a8bcc_11 e
example : tests check_8862429a8bcc_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第四十六条（节选）　本办法由各级人民政府组织实施，
组织实施主体
-/
def check_d911870738d1_46 : Rule := ⟨"本办法", "各级人民政府", .organize, "组织实施", false, false⟩
theorem rule_d911870738d1_46 (e : Evidence) :
    review check_d911870738d1_46 e = .missing ↔ gap check_d911870738d1_46 e :=
  gap_iff check_d911870738d1_46 e
example : tests check_d911870738d1_46 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第二十七条（节选）　具体办法由省人民政府规定。
制定编制主体
-/
def check_a606f180ae58_27 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_a606f180ae58_27 (e : Evidence) :
    review check_a606f180ae58_27 e = .missing ↔ gap check_a606f180ae58_27 e :=
  gap_iff check_a606f180ae58_27 e
example : tests check_a606f180ae58_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第三十二条（节选）　工会劳动法律监督员证、工会劳动法律监督意见书和工会劳动法律监督建议书的样式，由省总工会规定。
制定编制主体
-/
def check_27b8b8410cb3_32 : Rule := ⟨"工会劳动法律监督员证、工会劳动法律监督意见书和工会劳动法律监督建议书的样式，", "省总工会", .prepare, "规定", false, false⟩
theorem rule_27b8b8410cb3_32 (e : Evidence) :
    review check_27b8b8410cb3_32 e = .missing ↔ gap check_27b8b8410cb3_32 e :=
  gap_iff check_27b8b8410cb3_32 e
example : tests check_27b8b8410cb3_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第八条（节选）　省级调剂金的提取比例和使用、管理办法，由省人民政府规定。
制定编制主体
-/
def check_01e6c2befb13_8 : Rule := ⟨"省级调剂金的提取比例和使用、管理办法，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_01e6c2befb13_8 (e : Evidence) :
    review check_01e6c2befb13_8 e = .missing ↔ gap check_01e6c2befb13_8 e :=
  gap_iff check_01e6c2befb13_8 e
example : tests check_01e6c2befb13_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第二十五条（节选）　生活不能自理的工伤职工在停工留薪期内需要护理的，由用人单位负责；
办理管理主体
-/
def check_01e6c2befb13_25 : Rule := ⟨"生活不能自理的工伤职工在停工留薪期内需要护理的，", "用人单位", .administer, "负责", false, false⟩
theorem rule_01e6c2befb13_25 (e : Evidence) :
    review check_01e6c2befb13_25 e = .missing ↔ gap check_01e6c2befb13_25 e :=
  gap_iff check_01e6c2befb13_25 e
example : tests check_01e6c2befb13_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第三十条（节选）　行政区域性有线广播电视传输网络由各级广播电视主管部门负责建设。
办理管理主体
-/
def check_572cf33c114c_30 : Rule := ⟨"行政区域性有线广播电视传输网络", "各级广播电视主管部门", .administer, "负责建设", false, false⟩
theorem rule_572cf33c114c_30 (e : Evidence) :
    review check_572cf33c114c_30 e = .missing ↔ gap check_572cf33c114c_30 e :=
  gap_iff check_572cf33c114c_30 e
example : tests check_572cf33c114c_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第八条（节选）　省级开发区的设立，由设区的市人民政府向省人民政府提出申请，
制定编制主体
-/
def check_5c1378a6bab0_8 : Rule := ⟨"省级开发区的设立，", "设区的市人民政府向省人民政府", .prepare, "提出申请", false, false⟩
theorem rule_5c1378a6bab0_8 (e : Evidence) :
    review check_5c1378a6bab0_8 e = .missing ↔ gap check_5c1378a6bab0_8 e :=
  gap_iff check_5c1378a6bab0_8 e
example : tests check_5c1378a6bab0_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第十七条（节选）　应征公民的体格检查工作，由县（市、区）人民政府征兵办公室统一组织，
组织实施主体
-/
def check_639556777e20_17 : Rule := ⟨"应征公民的体格检查工作，", "县（市、区）人民政府征兵办公室", .organize, "统一组织", false, false⟩
theorem rule_639556777e20_17 (e : Evidence) :
    review check_639556777e20_17 e = .missing ↔ gap check_639556777e20_17 e :=
  gap_iff check_639556777e20_17 e
example : tests check_639556777e20_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第二十七条（节选）　被批准服现役的应征公民，由县（市、区）人民政府征兵办公室办理入伍手续，
办理管理主体
-/
def check_639556777e20_27 : Rule := ⟨"被批准服现役的应征公民，", "县（市、区）人民政府征兵办公室", .administer, "办理入伍手续", false, false⟩
theorem rule_639556777e20_27 (e : Evidence) :
    review check_639556777e20_27 e = .missing ↔ gap check_639556777e20_27 e :=
  gap_iff check_639556777e20_27 e
example : tests check_639556777e20_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第三十六条（节选）　具体标准和发放办法，由省人民政府规定。
制定编制主体
-/
def check_639556777e20_36 : Rule := ⟨"具体标准和发放办法，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_639556777e20_36 (e : Evidence) :
    review check_639556777e20_36 e = .missing ↔ gap check_639556777e20_36 e :=
  gap_iff check_639556777e20_36 e
example : tests check_639556777e20_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第二十五条（节选）　对难以确认的选票，是否有效由监票人提交村民选举委员会决定。
决定审批主体
-/
def check_0a37f9b61e1a_25 : Rule := ⟨"对难以确认的选票，是否有效", "监票人提交村民选举委员会", .decide, "决定", false, false⟩
theorem rule_0a37f9b61e1a_25 (e : Evidence) :
    review check_0a37f9b61e1a_25 e = .missing ↔ gap check_0a37f9b61e1a_25 e :=
  gap_iff check_0a37f9b61e1a_25 e
example : tests check_0a37f9b61e1a_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第十五条（节选）　具体登记注册办法，由省人民政府市场监督管理部门商同省人民政府农业农村主管部门参照农民专业合作社登记办法制定。
办理管理主体
-/
def check_edb23f184acc_15 : Rule := ⟨"具体登记注册办法，", "省人民政府市场监督管理部门商同省人民政府农业农村主管部门参照农民专业合作社", .administer, "登记办法制定", false, false⟩
theorem rule_edb23f184acc_15 (e : Evidence) :
    review check_edb23f184acc_15 e = .missing ↔ gap check_edb23f184acc_15 e :=
  gap_iff check_edb23f184acc_15 e
example : tests check_edb23f184acc_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第四十三条（节选）　村经济合作社示范章程，由省人民政府农业农村主管部门商同省人民政府市场监督管理部门制定。
制定编制主体
-/
def check_edb23f184acc_43 : Rule := ⟨"村经济合作社示范章程，", "省人民政府农业农村主管部门商同省人民政府市场监督管理部门", .prepare, "制定", false, false⟩
theorem rule_edb23f184acc_43 (e : Evidence) :
    review check_edb23f184acc_43 e = .missing ↔ gap check_edb23f184acc_43 e :=
  gap_iff check_edb23f184acc_43 e
example : tests check_edb23f184acc_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第三十条（节选）　跨区域、跨单位扑救的，扑救费用由火灾发生地人民政府支付；
办理管理主体
-/
def check_d5c92af4539d_30 : Rule := ⟨"跨区域、跨单位扑救的，扑救费用", "火灾发生地人民政府", .administer, "支付", false, false⟩
theorem rule_d5c92af4539d_30 (e : Evidence) :
    review check_d5c92af4539d_30 e = .missing ↔ gap check_d5c92af4539d_30 e :=
  gap_iff check_d5c92af4539d_30 e
example : tests check_d5c92af4539d_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第五条（节选）　林区县的划定，由省林业行政主管部门提出意见，
制定编制主体
-/
def check_1c112990b7c6_5 : Rule := ⟨"林区县的划定，", "省林业行政主管部门", .prepare, "提出意见", false, false⟩
theorem rule_1c112990b7c6_5 (e : Evidence) :
    review check_1c112990b7c6_5 e = .missing ↔ gap check_1c112990b7c6_5 e :=
  gap_iff check_1c112990b7c6_5 e
example : tests check_1c112990b7c6_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第十六条（节选）　参加自学考试、远程教育和成人高等教育并完成大专以上学业，取得文凭的，由户籍所在地县（市、区）人民政府给予奖励。
办理管理主体
-/
def check_b8ea50ba8504_16 : Rule := ⟨"参加自学考试、远程教育和成人高等教育并完成大专以上学业，取得文凭的，", "户籍所在地县（市、区）人民政府", .administer, "给予奖励", false, false⟩
theorem rule_b8ea50ba8504_16 (e : Evidence) :
    review check_b8ea50ba8504_16 e = .missing ↔ gap check_b8ea50ba8504_16 e :=
  gap_iff check_b8ea50ba8504_16 e
example : tests check_b8ea50ba8504_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第九条（节选）　公共航空运输机场非民航专业工程质量和安全生产的监督管理，由县级以上人民政府交通运输、住房城乡建设等部门依法实施。
组织实施主体
-/
def check_a1ecc1898a52_9 : Rule := ⟨"公共航空运输机场非民航专业工程质量和安全生产的监督管理，", "县级以上人民政府交通运输、住房城乡建设等部门", .organize, "实施", true, false⟩
theorem rule_a1ecc1898a52_9 (e : Evidence) :
    review check_a1ecc1898a52_9 e = .missing ↔ gap check_a1ecc1898a52_9 e :=
  gap_iff check_a1ecc1898a52_9 e
example : tests check_a1ecc1898a52_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第二十一条（节选）　民用机场净空保护区域跨省域的，由省交通运输主管部门组织协调。
组织实施主体
-/
def check_a1ecc1898a52_21 : Rule := ⟨"民用机场净空保护区域跨省域的，", "省交通运输主管部门", .organize, "组织协调", false, false⟩
theorem rule_a1ecc1898a52_21 (e : Evidence) :
    review check_a1ecc1898a52_21 e = .missing ↔ gap check_a1ecc1898a52_21 e :=
  gap_iff check_a1ecc1898a52_21 e
example : tests check_a1ecc1898a52_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第二十一条（节选）　承担公益性任务的水利工程所需的运行、管理、维修和养护经费，按照水利工程隶属关系，由同级财政承担。
办理管理主体
-/
def check_5235ea733c1f_21 : Rule := ⟨"承担公益性任务的水利工程所需的运行、管理、维修和养护经费，按照水利工程隶属关系，", "同级财政", .administer, "承担", false, false⟩
theorem rule_5235ea733c1f_21 (e : Evidence) :
    review check_5235ea733c1f_21 e = .missing ↔ gap check_5235ea733c1f_21 e :=
  gap_iff check_5235ea733c1f_21 e
example : tests check_5235ea733c1f_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第六条（节选）　跨两个以上县级行政区域的江河流域的综合规划，由共同的上一级人民政府组织编制。
组织实施主体
-/
def check_9a4be0f5e2d3_6 : Rule := ⟨"跨两个以上县级行政区域的江河流域的综合规划，", "共同的上一级人民政府", .organize, "组织编制", false, false⟩
theorem rule_9a4be0f5e2d3_6 (e : Evidence) :
    review check_9a4be0f5e2d3_6 e = .missing ↔ gap check_9a4be0f5e2d3_6 e :=
  gap_iff check_9a4be0f5e2d3_6 e
example : tests check_9a4be0f5e2d3_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第二十五条（节选）　二道防线方案编制的技术要求由省水行政主管部门制定。
制定编制主体
-/
def check_6ee22d207577_25 : Rule := ⟨"二道防线方案编制的技术要求", "省水行政主管部门", .prepare, "制定", false, false⟩
theorem rule_6ee22d207577_25 (e : Evidence) :
    review check_6ee22d207577_25 e = .missing ↔ gap check_6ee22d207577_25 e :=
  gap_iff check_6ee22d207577_25 e
example : tests check_6ee22d207577_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第二十条（节选）　具体办法由省渔业行政主管部门制定，
制定编制主体
-/
def check_1ff1733f35b3_20 : Rule := ⟨"具体办法", "省渔业行政主管部门", .prepare, "制定", false, false⟩
theorem rule_1ff1733f35b3_20 (e : Evidence) :
    review check_1ff1733f35b3_20 e = .missing ↔ gap check_1ff1733f35b3_20 e :=
  gap_iff check_1ff1733f35b3_20 e
example : tests check_1ff1733f35b3_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第七条（节选）　重点港区由省人民政府确定。
决定审批主体
-/
def check_8c2858cb0fb8_7 : Rule := ⟨"重点港区", "省人民政府", .decide, "确定", false, false⟩
theorem rule_8c2858cb0fb8_7 (e : Evidence) :
    review check_8c2858cb0fb8_7 e = .missing ↔ gap check_8c2858cb0fb8_7 e :=
  gap_iff check_8c2858cb0fb8_7 e
example : tests check_8c2858cb0fb8_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第四十三条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_5c9164b4ade8_43 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5c9164b4ade8_43 (e : Evidence) :
    review check_5c9164b4ade8_43 e = .missing ↔ gap check_5c9164b4ade8_43 e :=
  gap_iff check_5c9164b4ade8_43 e
example : tests check_5c9164b4ade8_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第四十九条（节选）　专项维修资金收取、使用、管理的办法由省人民政府制定。
制定编制主体
-/
def check_5c9164b4ade8_49 : Rule := ⟨"专项维修资金收取、使用、管理的办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5c9164b4ade8_49 (e : Evidence) :
    review check_5c9164b4ade8_49 e = .missing ↔ gap check_5c9164b4ade8_49 e :=
  gap_iff check_5c9164b4ade8_49 e
example : tests check_5c9164b4ade8_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第三十条（节选）　实行自我管理的住宅小区，由业主委员会负责；
办理管理主体
-/
def check_8356279fe0f8_30 : Rule := ⟨"实行自我管理的住宅小区，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_8356279fe0f8_30 (e : Evidence) :
    review check_8356279fe0f8_30 e = .missing ↔ gap check_8356279fe0f8_30 e :=
  gap_iff check_8356279fe0f8_30 e
example : tests check_8356279fe0f8_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第三十二条（节选）　城镇生活垃圾，由城市市容和环境卫生主管部门负责组织收集、运输。
办理管理主体
-/
def check_8356279fe0f8_32 : Rule := ⟨"城镇生活垃圾，", "城市市容和环境卫生主管部门", .administer, "负责组织收集、运输", false, false⟩
theorem rule_8356279fe0f8_32 (e : Evidence) :
    review check_8356279fe0f8_32 e = .missing ↔ gap check_8356279fe0f8_32 e :=
  gap_iff check_8356279fe0f8_32 e
example : tests check_8356279fe0f8_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第十七条（节选）　地方储备粮的品种结构和收储、轮换计划由本级人民政府批准。
决定审批主体
-/
def check_eb63b04da706_17 : Rule := ⟨"地方储备粮的品种结构和收储、轮换计划", "本级人民政府", .decide, "批准", false, false⟩
theorem rule_eb63b04da706_17 (e : Evidence) :
    review check_eb63b04da706_17 e = .missing ↔ gap check_eb63b04da706_17 e :=
  gap_iff check_eb63b04da706_17 e
example : tests check_eb63b04da706_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第四十二条（节选）　启动县级以上粮食安全应急预案，由本级粮食行政主管部门提出建议，
制定编制主体
-/
def check_eb63b04da706_42 : Rule := ⟨"启动县级以上粮食安全应急预案，", "本级粮食行政主管部门", .prepare, "提出建议", false, false⟩
theorem rule_eb63b04da706_42 (e : Evidence) :
    review check_eb63b04da706_42 e = .missing ↔ gap check_eb63b04da706_42 e :=
  gap_iff check_eb63b04da706_42 e
example : tests check_eb63b04da706_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第九条（节选）　全省上一年度在岗职工月平均工资，由省统计部门核定，
决定审批主体
-/
def check_e81b1a594a42_9 : Rule := ⟨"全省上一年度在岗职工月平均工资，", "省统计部门", .decide, "核定", false, false⟩
theorem rule_e81b1a594a42_9 (e : Evidence) :
    review check_e81b1a594a42_9 e = .missing ↔ gap check_e81b1a594a42_9 e :=
  gap_iff check_e81b1a594a42_9 e
example : tests check_e81b1a594a42_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第十八条（节选）　视同缴费年限基本养老保险费的具体标准由省人民政府规定。
制定编制主体
-/
def check_e81b1a594a42_18 : Rule := ⟨"视同缴费年限基本养老保险费的具体标准", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_e81b1a594a42_18 (e : Evidence) :
    review check_e81b1a594a42_18 e = .missing ↔ gap check_e81b1a594a42_18 e :=
  gap_iff check_e81b1a594a42_18 e
example : tests check_e81b1a594a42_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第八条（节选）　航道规划和航道名录由航道规划编制机关向社会公布。
公告发布主体
-/
def check_ca370df2a79b_8 : Rule := ⟨"航道规划和航道名录", "航道规划编制机关", .publish, "向社会公布", false, false⟩
theorem rule_ca370df2a79b_8 (e : Evidence) :
    review check_ca370df2a79b_8 e = .missing ↔ gap check_ca370df2a79b_8 e :=
  gap_iff check_ca370df2a79b_8 e
example : tests check_ca370df2a79b_8 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第十一条（节选）　对见义勇为人员进行嘉奖、记三等功，由县（市、区）人民政府批准；
决定审批主体
-/
def check_a218555e218d_11 : Rule := ⟨"对见义勇为人员进行嘉奖、记三等功，", "县（市、区）人民政府", .decide, "批准", false, false⟩
theorem rule_a218555e218d_11 (e : Evidence) :
    review check_a218555e218d_11 e = .missing ↔ gap check_a218555e218d_11 e :=
  gap_iff check_a218555e218d_11 e
example : tests check_a218555e218d_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第十条（节选）　城镇违法建筑依照国土空间规划法律、法规的规定，属于尚可采取改正措施消除对规划实施的影响的，由自然资源主管部门责令限期改正，
责令改正主体
-/
def check_da4b94333363_10 : Rule := ⟨"城镇违法建筑依照国土空间规划法律、法规的规定，属于尚可采取改正措施消除对规划实施的影响的，", "自然资源主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_da4b94333363_10 (e : Evidence) :
    review check_da4b94333363_10 e = .missing ↔ gap check_da4b94333363_10 e :=
  gap_iff check_da4b94333363_10 e
example : tests check_da4b94333363_10 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第十八条（节选）　钱塘江江山港和常山港汇合处以下干流和浦阳江、新安江、乌溪江的径流调蓄计划和水量分配方案，由省水行政主管部门编制，
制定编制主体
-/
def check_8361e885f9b8_18 : Rule := ⟨"钱塘江江山港和常山港汇合处以下干流和浦阳江、新安江、乌溪江的径流调蓄计划和水量分配方案，", "省水行政主管部门", .prepare, "编制", false, false⟩
theorem rule_8361e885f9b8_18 (e : Evidence) :
    review check_8361e885f9b8_18 e = .missing ↔ gap check_8361e885f9b8_18 e :=
  gap_iff check_8361e885f9b8_18 e
example : tests check_8361e885f9b8_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第八条（节选）　已经建立工会的用人单位，劳动者一方要求集体协商的，由工会代表劳动者一方向用人单位提出集体协商要求；
制定编制主体
-/
def check_b368bf21137f_8 : Rule := ⟨"已经建立工会的用人单位，劳动者一方要求集体协商的，", "工会代表劳动者一方向用人单位", .prepare, "提出集体协商要求", false, false⟩
theorem rule_b368bf21137f_8 (e : Evidence) :
    review check_b368bf21137f_8 e = .missing ↔ gap check_b368bf21137f_8 e :=
  gap_iff check_b368bf21137f_8 e
example : tests check_b368bf21137f_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第二十八条（节选）　非物质文化遗产生态保护区的设立条件、程序和保护办法，由省人民政府另行制定。
制定编制主体
-/
def check_27d97e437ab1_28 : Rule := ⟨"非物质文化遗产生态保护区的设立条件、程序和保护办法，", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_27d97e437ab1_28 (e : Evidence) :
    review check_27d97e437ab1_28 e = .missing ↔ gap check_27d97e437ab1_28 e :=
  gap_iff check_27d97e437ab1_28 e
example : tests check_27d97e437ab1_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第十七条（节选）　详细规划由省人民政府建设主管部门报国务院建设主管部门批准。
决定审批主体
-/
def check_5e3d94522811_17 : Rule := ⟨"详细规划", "省人民政府建设主管部门报国务院建设主管部门", .decide, "批准", false, false⟩
theorem rule_5e3d94522811_17 (e : Evidence) :
    review check_5e3d94522811_17 e = .missing ↔ gap check_5e3d94522811_17 e :=
  gap_iff check_5e3d94522811_17 e
example : tests check_5e3d94522811_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第四十七条（节选）　进入风景名胜区的门票由风景名胜区管理机构负责出售，
办理管理主体
-/
def check_5e3d94522811_47 : Rule := ⟨"进入风景名胜区的门票", "风景名胜区管理机构", .administer, "负责出售", false, false⟩
theorem rule_5e3d94522811_47 (e : Evidence) :
    review check_5e3d94522811_47 e = .missing ↔ gap check_5e3d94522811_47 e :=
  gap_iff check_5e3d94522811_47 e
example : tests check_5e3d94522811_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第十九条（节选）　饮用水水源保护区的划定，由设区的市、县（市）人民政府提出方案，
制定编制主体
-/
def check_438db5583ffe_19 : Rule := ⟨"饮用水水源保护区的划定，", "设区的市、县（市）人民政府", .prepare, "提出方案", false, false⟩
theorem rule_438db5583ffe_19 (e : Evidence) :
    review check_438db5583ffe_19 e = .missing ↔ gap check_438db5583ffe_19 e :=
  gap_iff check_438db5583ffe_19 e
example : tests check_438db5583ffe_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
