import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第十一条（节选）　校舍的拆迁、新建、改建、扩建和翻建，须经市、县（市）教育行政部门同意，由有关部门批准。
决定审批主体
-/
def check_ee55bc2ed5d7_11 : Rule := ⟨"校舍的拆迁、新建、改建、扩建和翻建，须经市、县（市）教育行政部门同意，", "有关部门", .decide, "批准", false, false⟩
theorem rule_ee55bc2ed5d7_11 (e : Evidence) :
    review check_ee55bc2ed5d7_11 e = .missing ↔ gap check_ee55bc2ed5d7_11 e :=
  gap_iff check_ee55bc2ed5d7_11 e
example : tests check_ee55bc2ed5d7_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第三条（节选）　专门委员会的设立、合并、撤销及名称变更，由吉林市人民代表大会决定。
决定审批主体
-/
def check_64dc60b689b6_3 : Rule := ⟨"专门委员会的设立、合并、撤销及名称变更，", "吉林市人民代表大会", .decide, "决定", false, false⟩
theorem rule_64dc60b689b6_3 (e : Evidence) :
    review check_64dc60b689b6_3 e = .missing ↔ gap check_64dc60b689b6_3 e :=
  gap_iff check_64dc60b689b6_3 e
example : tests check_64dc60b689b6_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第六条（节选）　各专门委员会组成人员的名额，根据各专门委员会的工作范围和工作任务，由市人民代表大会确定。
决定审批主体
-/
def check_64dc60b689b6_6 : Rule := ⟨"各专门委员会组成人员的名额，根据各专门委员会的工作范围和工作任务，", "市人民代表大会", .decide, "确定", false, false⟩
theorem rule_64dc60b689b6_6 (e : Evidence) :
    review check_64dc60b689b6_6 e = .missing ↔ gap check_64dc60b689b6_6 e :=
  gap_iff check_64dc60b689b6_6 e
example : tests check_64dc60b689b6_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二十五条（节选）　市人民代表大会对各项工作报告的审议，由各代表团组织进行。
组织实施主体
-/
def check_f5f90def05f0_25 : Rule := ⟨"市人民代表大会对各项工作报告的审议，", "各代表团", .organize, "组织进行", false, false⟩
theorem rule_f5f90def05f0_25 (e : Evidence) :
    review check_f5f90def05f0_25 e = .missing ↔ gap check_f5f90def05f0_25 e :=
  gap_iff check_f5f90def05f0_25 e
example : tests check_f5f90def05f0_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第十条（节选）　公用人防工程设施，由本级人防主管部门组织修建。
组织实施主体
-/
def check_905357760079_10 : Rule := ⟨"公用人防工程设施，", "本级人防主管部门", .organize, "组织修建", false, false⟩
theorem rule_905357760079_10 (e : Evidence) :
    review check_905357760079_10 e = .missing ↔ gap check_905357760079_10 e :=
  gap_iff check_905357760079_10 e
example : tests check_905357760079_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第十六条（节选）　公用人防工程设施，由各级人防主管部门负责管理和维护，
办理管理主体
-/
def check_905357760079_16 : Rule := ⟨"公用人防工程设施，", "各级人防主管部门", .administer, "负责管理和维护", false, false⟩
theorem rule_905357760079_16 (e : Evidence) :
    review check_905357760079_16 e = .missing ↔ gap check_905357760079_16 e :=
  gap_iff check_905357760079_16 e
example : tests check_905357760079_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第二十六条（节选）　公用人防工程设施的开发利用由人防管理部门负责；
办理管理主体
-/
def check_905357760079_26 : Rule := ⟨"公用人防工程设施的开发利用", "人防管理部门", .administer, "负责", false, false⟩
theorem rule_905357760079_26 (e : Evidence) :
    review check_905357760079_26 e = .missing ↔ gap check_905357760079_26 e :=
  gap_iff check_905357760079_26 e
example : tests check_905357760079_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第十条（节选）　区人民政府实施房屋征收的，由市规划和自然资源主管部门责成其派出机构提出认定处理意见。
制定编制主体
-/
def check_8504fb5c92d5_10 : Rule := ⟨"区人民政府实施房屋征收的，", "市规划和自然资源主管部门责成其派出机构", .prepare, "提出认定处理意见", false, false⟩
theorem rule_8504fb5c92d5_10 (e : Evidence) :
    review check_8504fb5c92d5_10 e = .missing ↔ gap check_8504fb5c92d5_10 e :=
  gap_iff check_8504fb5c92d5_10 e
example : tests check_8504fb5c92d5_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第十二条（节选）　经市人民代表大会批准的国民经济和社会发展计划由市人民政府组织实施，
组织实施主体
-/
def check_23b58d4111ba_12 : Rule := ⟨"经市人民代表大会批准的国民经济和社会发展计划", "市人民政府", .organize, "组织实施", false, false⟩
theorem rule_23b58d4111ba_12 (e : Evidence) :
    review check_23b58d4111ba_12 e = .missing ↔ gap check_23b58d4111ba_12 e :=
  gap_iff check_23b58d4111ba_12 e
example : tests check_23b58d4111ba_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会表决通过的法规案，由常务委员会一个月内呈报省人民代表大会常务委员会批准。
决定审批主体
-/
def check_e18200e5f990_46 : Rule := ⟨"市人民代表大会及其常务委员会表决通过的法规案，", "常务委员会一个月内呈报省人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_e18200e5f990_46 (e : Evidence) :
    review check_e18200e5f990_46 e = .missing ↔ gap check_e18200e5f990_46 e :=
  gap_iff check_e18200e5f990_46 e
example : tests check_e18200e5f990_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第二十九条（节选）　责任划分不清且存在分歧的，经供热企业或热用户提出申请，由市供热主管部门负责组织有关机构或专业技术人员认定。
办理管理主体
-/
def check_2e87e7ba3a0c_29 : Rule := ⟨"责任划分不清且存在分歧的，经供热企业或热用户提出申请，", "市供热主管部门", .administer, "负责组织有关机构或专业技术人员认定", false, false⟩
theorem rule_2e87e7ba3a0c_29 (e : Evidence) :
    review check_2e87e7ba3a0c_29 e = .missing ↔ gap check_2e87e7ba3a0c_29 e :=
  gap_iff check_2e87e7ba3a0c_29 e
example : tests check_2e87e7ba3a0c_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第十八条（节选）　犬只经营、运输和饲养犬只的相关收费标准由市人民政府另行规定。
制定编制主体
-/
def check_c3481f729050_18 : Rule := ⟨"犬只经营、运输和饲养犬只的相关收费标准", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_c3481f729050_18 (e : Evidence) :
    review check_c3481f729050_18 e = .missing ↔ gap check_c3481f729050_18 e :=
  gap_iff check_c3481f729050_18 e
example : tests check_c3481f729050_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第五条（节选）　城市园林绿化规划由城市规划行政主管部门和城市园林绿化行政主管部门共同组织实施。
组织实施主体
-/
def check_64316005f936_5 : Rule := ⟨"城市园林绿化规划", "城市规划行政主管部门和城市园林绿化行政主管部门共同组织", .organize, "实施", false, false⟩
theorem rule_64316005f936_5 (e : Evidence) :
    review check_64316005f936_5 e = .missing ↔ gap check_64316005f936_5 e :=
  gap_iff check_64316005f936_5 e
example : tests check_64316005f936_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第二十九条（节选）　客运车辆租赁服务的具体管理办法，由市人民政府制定。
制定编制主体
-/
def check_0c7313950453_29 : Rule := ⟨"客运车辆租赁服务的具体管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_0c7313950453_29 (e : Evidence) :
    review check_0c7313950453_29 e = .missing ↔ gap check_0c7313950453_29 e :=
  gap_iff check_0c7313950453_29 e
example : tests check_0c7313950453_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第二十二条（节选）　提前收回土地使用权的具体办法和补偿标准，由市人民政府制定。
制定编制主体
-/
def check_a7efacf4f037_22 : Rule := ⟨"提前收回土地使用权的具体办法和补偿标准，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_a7efacf4f037_22 (e : Evidence) :
    review check_a7efacf4f037_22 e = .missing ↔ gap check_a7efacf4f037_22 e :=
  gap_iff check_a7efacf4f037_22 e
example : tests check_a7efacf4f037_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第九条（节选）　市级工业遗产具体评价指标由市人民政府工业和信息化主管部门制定。
制定编制主体
-/
def check_a215fae0fbd1_9 : Rule := ⟨"市级工业遗产具体评价指标", "市人民政府工业和信息化主管部门", .prepare, "制定", false, false⟩
theorem rule_a215fae0fbd1_9 (e : Evidence) :
    review check_a215fae0fbd1_9 e = .missing ↔ gap check_a215fae0fbd1_9 e :=
  gap_iff check_a215fae0fbd1_9 e
example : tests check_a215fae0fbd1_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第十六条（节选）　市级工业遗产标识由市人民政府工业和信息化主管部门发布。
公告发布主体
-/
def check_a215fae0fbd1_16 : Rule := ⟨"市级工业遗产标识", "市人民政府工业和信息化主管部门", .publish, "发布", false, false⟩
theorem rule_a215fae0fbd1_16 (e : Evidence) :
    review check_a215fae0fbd1_16 e = .missing ↔ gap check_a215fae0fbd1_16 e :=
  gap_iff check_a215fae0fbd1_16 e
example : tests check_a215fae0fbd1_16 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第六十四条（节选）　城市桥涵、排水、功能照明等市政设施的安全保护区域由市人民政府制定。
制定编制主体
-/
def check_0ecadfda04d0_64 : Rule := ⟨"城市桥涵、排水、功能照明等市政设施的安全保护区域", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_0ecadfda04d0_64 (e : Evidence) :
    review check_0ecadfda04d0_64 e = .missing ↔ gap check_0ecadfda04d0_64 e :=
  gap_iff check_0ecadfda04d0_64 e
example : tests check_0ecadfda04d0_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第六条（节选）　森林生态效益补偿基金管理使用办法由市人民政府另行制定。
制定编制主体
-/
def check_ccb04b3dc651_6 : Rule := ⟨"森林生态效益补偿基金管理使用办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_ccb04b3dc651_6 (e : Evidence) :
    review check_ccb04b3dc651_6 e = .missing ↔ gap check_ccb04b3dc651_6 e :=
  gap_iff check_ccb04b3dc651_6 e
example : tests check_ccb04b3dc651_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第十七条（节选）　公益林由市、县级人民政府组织保护和管理；
组织实施主体
-/
def check_ccb04b3dc651_17 : Rule := ⟨"公益林", "市、县级人民政府", .organize, "组织保护和管理", false, false⟩
theorem rule_ccb04b3dc651_17 (e : Evidence) :
    review check_ccb04b3dc651_17 e = .missing ↔ gap check_ccb04b3dc651_17 e :=
  gap_iff check_ccb04b3dc651_17 e
example : tests check_ccb04b3dc651_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第二十条（节选）　公办学校教师在从事学历教育的民办学校工作期间工龄连续计算，工资由民办学校发放。
办理管理主体
-/
def check_a3f4c0a03ef0_20 : Rule := ⟨"公办学校教师在从事学历教育的民办学校工作期间工龄连续计算，工资", "民办学校", .administer, "发放", false, false⟩
theorem rule_a3f4c0a03ef0_20 (e : Evidence) :
    review check_a3f4c0a03ef0_20 e = .missing ↔ gap check_a3f4c0a03ef0_20 e :=
  gap_iff check_a3f4c0a03ef0_20 e
example : tests check_a3f4c0a03ef0_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第二十四条（节选）　无能力治理的，由水行政主管部门负责治理。
办理管理主体
-/
def check_68580fe61262_24 : Rule := ⟨"无能力治理的，", "水行政主管部门", .administer, "负责治理", false, false⟩
theorem rule_68580fe61262_24 (e : Evidence) :
    review check_68580fe61262_24 e = .missing ↔ gap check_68580fe61262_24 e :=
  gap_iff check_68580fe61262_24 e
example : tests check_68580fe61262_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第十六条（节选）　本规定由吉林市人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_6625d9a90b9b_16 : Rule := ⟨"本规定", "吉林市人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_6625d9a90b9b_16 (e : Evidence) :
    review check_6625d9a90b9b_16 e = .missing ↔ gap check_6625d9a90b9b_16 e :=
  gap_iff check_6625d9a90b9b_16 e
example : tests check_6625d9a90b9b_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第十五条（节选）　新建物业的业主召开首次业主大会会议所需费用由开发建设单位承担。
办理管理主体
-/
def check_eb7a7c354e0f_15 : Rule := ⟨"新建物业的业主召开首次业主大会会议所需费用", "开发建设单位", .administer, "承担", false, false⟩
theorem rule_eb7a7c354e0f_15 (e : Evidence) :
    review check_eb7a7c354e0f_15 e = .missing ↔ gap check_eb7a7c354e0f_15 e :=
  gap_iff check_eb7a7c354e0f_15 e
example : tests check_eb7a7c354e0f_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第六十四条（节选）　保修期内，业主物业的维修养护由开发建设单位负责。
办理管理主体
-/
def check_eb7a7c354e0f_64 : Rule := ⟨"保修期内，业主物业的维修养护", "开发建设单位", .administer, "负责", false, false⟩
theorem rule_eb7a7c354e0f_64 (e : Evidence) :
    review check_eb7a7c354e0f_64 e = .missing ↔ gap check_eb7a7c354e0f_64 e :=
  gap_iff check_eb7a7c354e0f_64 e
example : tests check_eb7a7c354e0f_64 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第六十六条（节选）　业主户外的供水设施由供水单位管理维护；
办理管理主体
-/
def check_eb7a7c354e0f_66 : Rule := ⟨"业主户外的供水设施", "供水单位", .administer, "管理维护", false, false⟩
theorem rule_eb7a7c354e0f_66 (e : Evidence) :
    review check_eb7a7c354e0f_66 e = .missing ↔ gap check_eb7a7c354e0f_66 e :=
  gap_iff check_eb7a7c354e0f_66 e
example : tests check_eb7a7c354e0f_66 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第五条（节选）　绿化委员会的日常工作由绿化委员会办公室负责。
办理管理主体
-/
def check_97a3e3e7b107_5 : Rule := ⟨"绿化委员会的日常工作", "绿化委员会办公室", .administer, "负责", false, false⟩
theorem rule_97a3e3e7b107_5 (e : Evidence) :
    review check_97a3e3e7b107_5 e = .missing ↔ gap check_97a3e3e7b107_5 e :=
  gap_iff check_97a3e3e7b107_5 e
example : tests check_97a3e3e7b107_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第十三条（节选）　各级人民政府应建立行政领导任期绿化目标责任制、年度绿化任务完成情况考核制等制度，由各级绿化委员会组织考核，
组织实施主体
-/
def check_97a3e3e7b107_13 : Rule := ⟨"各级人民政府应建立行政领导任期绿化目标责任制、年度绿化任务完成情况考核制等制度，", "各级绿化委员会", .organize, "组织考核", false, false⟩
theorem rule_97a3e3e7b107_13 (e : Evidence) :
    review check_97a3e3e7b107_13 e = .missing ↔ gap check_97a3e3e7b107_13 e :=
  gap_iff check_97a3e3e7b107_13 e
example : tests check_97a3e3e7b107_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第十条（节选）　松花江、辉发河、饮马河、拉林河、卡岔河重点堤防工程应根据国家有关规定和实际情况，由相应的管理机构负责工程的管理和维护。
办理管理主体
-/
def check_79a6d7b4b86b_10 : Rule := ⟨"松花江、辉发河、饮马河、拉林河、卡岔河重点堤防工程应根据国家有关规定和实际情况，", "相应的管理机构", .administer, "负责工程的管理和维护", false, false⟩
theorem rule_79a6d7b4b86b_10 (e : Evidence) :
    review check_79a6d7b4b86b_10 e = .missing ↔ gap check_79a6d7b4b86b_10 e :=
  gap_iff check_79a6d7b4b86b_10 e
example : tests check_79a6d7b4b86b_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第十七条（节选）　对河道范围内阻碍行洪的障碍物，按照谁设障、谁清除的原则，由水行政主管部门提出清障计划和实施方案，
制定编制主体
-/
def check_79a6d7b4b86b_17 : Rule := ⟨"对河道范围内阻碍行洪的障碍物，按照谁设障、谁清除的原则，", "水行政主管部门", .prepare, "提出清障计划和实施方案", false, false⟩
theorem rule_79a6d7b4b86b_17 (e : Evidence) :
    review check_79a6d7b4b86b_17 e = .missing ↔ gap check_79a6d7b4b86b_17 e :=
  gap_iff check_79a6d7b4b86b_17 e
example : tests check_79a6d7b4b86b_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第五条（节选）　市人民政府对餐厨垃圾的收运和无害化处置予以适当补贴，具体办法由市人民政府另行制定。
制定编制主体
-/
def check_dd1d8ebdf679_5 : Rule := ⟨"市人民政府对餐厨垃圾的收运和无害化处置予以适当补贴，具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_dd1d8ebdf679_5 (e : Evidence) :
    review check_dd1d8ebdf679_5 e = .missing ↔ gap check_dd1d8ebdf679_5 e :=
  gap_iff check_dd1d8ebdf679_5 e
example : tests check_dd1d8ebdf679_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
