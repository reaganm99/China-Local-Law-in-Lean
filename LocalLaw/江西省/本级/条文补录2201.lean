import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第八条（节选）　《详细规划》由省人民政府林业主管部门根据《总体规划》组织编制，
制定编制主体
-/
def check_ecad950d4b36_8 : Rule := ⟨"《详细规划》", "省人民政府林业主管部门根据《总体规划》组织", .prepare, "编制", false, false⟩
theorem rule_ecad950d4b36_8 (e : Evidence) :
    review check_ecad950d4b36_8 e = .missing ↔ gap check_ecad950d4b36_8 e :=
  gap_iff check_ecad950d4b36_8 e
example : tests check_ecad950d4b36_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第三十三条（节选）　风景名胜资源使用费征收、管理和使用的具体办法由省人民政府另行制定。
制定编制主体
-/
def check_ecad950d4b36_33 : Rule := ⟨"风景名胜资源使用费征收、管理和使用的具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_ecad950d4b36_33 (e : Evidence) :
    review check_ecad950d4b36_33 e = .missing ↔ gap check_ecad950d4b36_33 e :=
  gap_iff check_ecad950d4b36_33 e
example : tests check_ecad950d4b36_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第二十五条（节选）　校长实行任期制和定期交流制，具体办法由省人民政府教育主管部门制定。
制定编制主体
-/
def check_2df52d3c7884_25 : Rule := ⟨"校长实行任期制和定期交流制，具体办法", "省人民政府教育主管部门", .prepare, "制定", false, false⟩
theorem rule_2df52d3c7884_25 (e : Evidence) :
    review check_2df52d3c7884_25 e = .missing ↔ gap check_2df52d3c7884_25 e :=
  gap_iff check_2df52d3c7884_25 e
example : tests check_2df52d3c7884_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第三十一条（节选）　井冈山风景名胜区的门票由井冈山管理局负责出售，
办理管理主体
-/
def check_764ab554921e_31 : Rule := ⟨"井冈山风景名胜区的门票", "井冈山管理局", .administer, "负责出售", false, false⟩
theorem rule_764ab554921e_31 (e : Evidence) :
    review check_764ab554921e_31 e = .missing ↔ gap check_764ab554921e_31 e :=
  gap_iff check_764ab554921e_31 e
example : tests check_764ab554921e_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第三十九条（节选）　分级监管办法由省人民政府交通运输主管部门规定。
制定编制主体
-/
def check_27bf1934bd0d_39 : Rule := ⟨"分级监管办法", "省人民政府交通运输主管部门", .prepare, "规定", false, false⟩
theorem rule_27bf1934bd0d_39 (e : Evidence) :
    review check_27bf1934bd0d_39 e = .missing ↔ gap check_27bf1934bd0d_39 e :=
  gap_iff check_27bf1934bd0d_39 e
example : tests check_27bf1934bd0d_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第四十三条（节选）　交工、竣工验收质量检测费用由建设单位承担。
办理管理主体
-/
def check_27bf1934bd0d_43 : Rule := ⟨"交工、竣工验收质量检测费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_27bf1934bd0d_43 (e : Evidence) :
    review check_27bf1934bd0d_43 e = .missing ↔ gap check_27bf1934bd0d_43 e :=
  gap_iff check_27bf1934bd0d_43 e
example : tests check_27bf1934bd0d_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第六条（节选）　全省性的产品质量监督检查计划，由省人民政府市场监督管理部门统一制定和组织实施。
组织实施主体
-/
def check_4fa737f7272e_6 : Rule := ⟨"全省性的产品质量监督检查计划，", "省人民政府市场监督管理部门统一制定和组织", .organize, "实施", false, false⟩
theorem rule_4fa737f7272e_6 (e : Evidence) :
    review check_4fa737f7272e_6 e = .missing ↔ gap check_4fa737f7272e_6 e :=
  gap_iff check_4fa737f7272e_6 e
example : tests check_4fa737f7272e_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第四条（节选）　常务委员会会议日期由主任会议决定。
决定审批主体
-/
def check_5b9d75f7c1e4_4 : Rule := ⟨"常务委员会会议日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_5b9d75f7c1e4_4 (e : Evidence) :
    review check_5b9d75f7c1e4_4 e = .missing ↔ gap check_5b9d75f7c1e4_4 e :=
  gap_iff check_5b9d75f7c1e4_4 e
example : tests check_5b9d75f7c1e4_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第三十二条（节选）　议案需要交付表决的，由主任会议决定提请常务委员会全体会议表决。
决定审批主体
-/
def check_5b9d75f7c1e4_32 : Rule := ⟨"议案需要交付表决的，", "主任会议", .decide, "决定提请常务委员会全体会议表决", false, false⟩
theorem rule_5b9d75f7c1e4_32 (e : Evidence) :
    review check_5b9d75f7c1e4_32 e = .missing ↔ gap check_5b9d75f7c1e4_32 e :=
  gap_iff check_5b9d75f7c1e4_32 e
example : tests check_5b9d75f7c1e4_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第三十三条（节选）　省人民代表大会有关专门委员会和会议工作机构根据代表团的审议意见，向主席团提出工作报告的审查意见和相应的决议草案，由主席团决定提交代表团审议。
决定审批主体
-/
def check_c00bf9c04d49_33 : Rule := ⟨"省人民代表大会有关专门委员会和会议工作机构根据代表团的审议意见，向主席团提出工作报告的审查意见和相应的决议草案，", "主席团决定提交代表团", .decide, "审议", false, false⟩
theorem rule_c00bf9c04d49_33 (e : Evidence) :
    review check_c00bf9c04d49_33 e = .missing ↔ gap check_c00bf9c04d49_33 e :=
  gap_iff check_c00bf9c04d49_33 e
example : tests check_c00bf9c04d49_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第十二条（节选）　从事科技成果转化的中间试验基地、工业性试验基地、农业试验示范基地以及其他技术创新和技术服务机构的基本建设，按审批基本建设项目的规定程序，由县级以上人民政府批准，
决定审批主体
-/
def check_496b06ea21d0_12 : Rule := ⟨"从事科技成果转化的中间试验基地、工业性试验基地、农业试验示范基地以及其他技术创新和技术服务机构的基本建设，按审批基本建设项目的规定程序，", "县级以上人民政府", .decide, "批准", false, false⟩
theorem rule_496b06ea21d0_12 (e : Evidence) :
    review check_496b06ea21d0_12 e = .missing ↔ gap check_496b06ea21d0_12 e :=
  gap_iff check_496b06ea21d0_12 e
example : tests check_496b06ea21d0_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第八条（节选）　机关、团体、企业事业单位的职工由本单位负责组织参加义务植树。
办理管理主体
-/
def check_2928b3afe208_8 : Rule := ⟨"机关、团体、企业事业单位的职工", "本单位", .administer, "负责组织参加义务植树", false, false⟩
theorem rule_2928b3afe208_8 (e : Evidence) :
    review check_2928b3afe208_8 e = .missing ↔ gap check_2928b3afe208_8 e :=
  gap_iff check_2928b3afe208_8 e
example : tests check_2928b3afe208_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第十一条（节选）　公路建设用地的征收补偿和拆迁安置等，由公路沿线县（市、区）人民政府负责组织实施。
办理管理主体
-/
def check_831da815302e_11 : Rule := ⟨"公路建设用地的征收补偿和拆迁安置等，", "公路沿线县（市、区）人民政府", .administer, "负责组织实施", false, false⟩
theorem rule_831da815302e_11 (e : Evidence) :
    review check_831da815302e_11 e = .missing ↔ gap check_831da815302e_11 e :=
  gap_iff check_831da815302e_11 e
example : tests check_831da815302e_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第五十二条（节选）　高速公路车辆救援服务费由省人民政府价格主管部门确定，
决定审批主体
-/
def check_831da815302e_52 : Rule := ⟨"高速公路车辆救援服务费", "省人民政府价格主管部门", .decide, "确定", false, false⟩
theorem rule_831da815302e_52 (e : Evidence) :
    review check_831da815302e_52 e = .missing ↔ gap check_831da815302e_52 e :=
  gap_iff check_831da815302e_52 e
example : tests check_831da815302e_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第十九条（节选）　对未就业的军人随军配偶，按照省人民政府有关规定由部队驻地人民政府退役军人工作主管部门发放生活补助。
办理管理主体
-/
def check_e2edd1c806f3_19 : Rule := ⟨"对未就业的军人随军配偶，按照省人民政府有关规定", "部队驻地人民政府退役军人工作主管部门", .administer, "发放生活补助", false, false⟩
theorem rule_e2edd1c806f3_19 (e : Evidence) :
    review check_e2edd1c806f3_19 e = .missing ↔ gap check_e2edd1c806f3_19 e :=
  gap_iff check_e2edd1c806f3_19 e
example : tests check_e2edd1c806f3_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第九条（节选）　烈士遗属、因公牺牲军人遗属、病故军人遗属的一次性抚恤金由发放证明书的县级人民政府退役军人事务主管部门发放。
办理管理主体
-/
def check_4fc0fa2ae057_9 : Rule := ⟨"烈士遗属、因公牺牲军人遗属、病故军人遗属的一次性抚恤金", "发放证明书的县级人民政府退役军人事务主管部门", .administer, "发放", false, false⟩
theorem rule_4fc0fa2ae057_9 (e : Evidence) :
    review check_4fc0fa2ae057_9 e = .missing ↔ gap check_4fc0fa2ae057_9 e :=
  gap_iff check_4fc0fa2ae057_9 e
example : tests check_4fc0fa2ae057_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第十三条（节选）　退出现役的残疾军人，凭《中华人民共和国残疾军人证》、退出现役的相关证明等，由接收安置地县级人民政府退役军人事务主管部门办理残疾抚恤登记，
办理管理主体
-/
def check_4fc0fa2ae057_13 : Rule := ⟨"退出现役的残疾军人，凭《中华人民共和国残疾军人证》、退出现役的相关证明等，", "接收安置地县级人民政府退役军人事务主管部门", .administer, "办理残疾抚恤登记", false, false⟩
theorem rule_4fc0fa2ae057_13 (e : Evidence) :
    review check_4fc0fa2ae057_13 e = .missing ↔ gap check_4fc0fa2ae057_13 e :=
  gap_iff check_4fc0fa2ae057_13 e
example : tests check_4fc0fa2ae057_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第二十六条（节选）　农业机械试验鉴定的管理工作由省人民政府农业农村主管部门负责。
办理管理主体
-/
def check_da1a1e9ed21e_26 : Rule := ⟨"农业机械试验鉴定的管理工作", "省人民政府农业农村主管部门", .administer, "负责", false, false⟩
theorem rule_da1a1e9ed21e_26 (e : Evidence) :
    review check_da1a1e9ed21e_26 e = .missing ↔ gap check_da1a1e9ed21e_26 e :=
  gap_iff check_da1a1e9ed21e_26 e
example : tests check_da1a1e9ed21e_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第二十一条（节选）　认定办法由省人民政府农业农村主管部门制定。
制定编制主体
-/
def check_71ae564d8fc3_21 : Rule := ⟨"认定办法", "省人民政府农业农村主管部门", .prepare, "制定", false, false⟩
theorem rule_71ae564d8fc3_21 (e : Evidence) :
    review check_71ae564d8fc3_21 e = .missing ↔ gap check_71ae564d8fc3_21 e :=
  gap_iff check_71ae564d8fc3_21 e
example : tests check_71ae564d8fc3_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六条（节选）　其日常工作由同级人民代表大会常务委员会选举工作机构办理。
办理管理主体
-/
def check_a29e12877af3_6 : Rule := ⟨"其日常工作", "同级人民代表大会常务委员会选举工作机构", .administer, "办理", false, false⟩
theorem rule_a29e12877af3_6 (e : Evidence) :
    review check_a29e12877af3_6 e = .missing ↔ gap check_a29e12877af3_6 e :=
  gap_iff check_a29e12877af3_6 e
example : tests check_a29e12877af3_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第十条（节选）　省人民代表大会代表的具体名额，由全国人民代表大会常务委员会确定。
决定审批主体
-/
def check_a29e12877af3_10 : Rule := ⟨"省人民代表大会代表的具体名额，", "全国人民代表大会常务委员会", .decide, "确定", false, false⟩
theorem rule_a29e12877af3_10 (e : Evidence) :
    review check_a29e12877af3_10 e = .missing ↔ gap check_a29e12877af3_10 e :=
  gap_iff check_a29e12877af3_10 e
example : tests check_a29e12877af3_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第十四条（节选）　驻在不设区的市、市辖区、县内的不属于所在地人民政府领导的企业事业单位，其县级以上的地方各级人民代表大会代表名额的分配，由各该级人民代表大会常务委员会确定。
决定审批主体
-/
def check_a29e12877af3_14 : Rule := ⟨"驻在不设区的市、市辖区、县内的不属于所在地人民政府领导的企业事业单位，其县级以上的地方各级人民代表大会代表名额的分配，", "各该级人民代表大会常务委员会", .decide, "确定", false, false⟩
theorem rule_a29e12877af3_14 (e : Evidence) :
    review check_a29e12877af3_14 e = .missing ↔ gap check_a29e12877af3_14 e :=
  gap_iff check_a29e12877af3_14 e
example : tests check_a29e12877af3_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三十五条（节选）　因自然因素造成的地质灾害确需治理的，在县级以上人民政府领导下，由本级人民政府地质灾害防治主管部门组织治理。
组织实施主体
-/
def check_7ae6630cecfb_35 : Rule := ⟨"因自然因素造成的地质灾害确需治理的，在县级以上人民政府领导下，", "本级人民政府地质灾害防治主管部门", .organize, "组织治理", false, false⟩
theorem rule_7ae6630cecfb_35 (e : Evidence) :
    review check_7ae6630cecfb_35 e = .missing ↔ gap check_7ae6630cecfb_35 e :=
  gap_iff check_7ae6630cecfb_35 e
example : tests check_7ae6630cecfb_35 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第十一条（节选）　跨县级行政区域的区域性城镇体系规划，由设区的市人民政府组织编制，
组织实施主体
-/
def check_e1b3cf9d3cad_11 : Rule := ⟨"跨县级行政区域的区域性城镇体系规划，", "设区的市人民政府", .organize, "组织编制", false, false⟩
theorem rule_e1b3cf9d3cad_11 (e : Evidence) :
    review check_e1b3cf9d3cad_11 e = .missing ↔ gap check_e1b3cf9d3cad_11 e :=
  gap_iff check_e1b3cf9d3cad_11 e
example : tests check_e1b3cf9d3cad_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第三十四条（节选）　省级以上人民政府有关主管部门批准、核准的建设项目，由省人民政府城乡规划主管部门核发选址意见书。
办理管理主体
-/
def check_e1b3cf9d3cad_34 : Rule := ⟨"省级以上人民政府有关主管部门批准、核准的建设项目，", "省人民政府城乡规划主管部门", .administer, "核发选址意见书", false, false⟩
theorem rule_e1b3cf9d3cad_34 (e : Evidence) :
    review check_e1b3cf9d3cad_34 e = .missing ↔ gap check_e1b3cf9d3cad_34 e :=
  gap_iff check_e1b3cf9d3cad_34 e
example : tests check_e1b3cf9d3cad_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第八条（节选）　城市的控制性详细规划由城市人民政府城乡规划行政主管部门组织编制。
组织实施主体
-/
def check_466bca7dd46a_8 : Rule := ⟨"城市的控制性详细规划", "城市人民政府城乡规划行政主管部门", .organize, "组织编制", false, false⟩
theorem rule_466bca7dd46a_8 (e : Evidence) :
    review check_466bca7dd46a_8 e = .missing ↔ gap check_466bca7dd46a_8 e :=
  gap_iff check_466bca7dd46a_8 e
example : tests check_466bca7dd46a_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第十三条（节选）　不宜采取拍卖、招标方式的，可采取双方协议的方式进行，具体程序由省人民政府另行规定。
制定编制主体
-/
def check_0a05f7f7fd9a_13 : Rule := ⟨"不宜采取拍卖、招标方式的，可采取双方协议的方式进行，具体程序", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_0a05f7f7fd9a_13 (e : Evidence) :
    review check_0a05f7f7fd9a_13 e = .missing ↔ gap check_0a05f7f7fd9a_13 e :=
  gap_iff check_0a05f7f7fd9a_13 e
example : tests check_0a05f7f7fd9a_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第三十一条（节选）　收费标准和管理、使用办法，由省人民政府物价、财政部门另行规定。
制定编制主体
-/
def check_0a05f7f7fd9a_31 : Rule := ⟨"收费标准和管理、使用办法，", "省人民政府物价、财政部门", .prepare, "规定", false, true⟩
theorem rule_0a05f7f7fd9a_31 (e : Evidence) :
    review check_0a05f7f7fd9a_31 e = .missing ↔ gap check_0a05f7f7fd9a_31 e :=
  gap_iff check_0a05f7f7fd9a_31 e
example : tests check_0a05f7f7fd9a_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第十七条（节选）　城市更新实施单元统筹主体确定的具体办法由省人民政府住房城乡建设部门制定。
制定编制主体
-/
def check_17ff11528cde_17 : Rule := ⟨"城市更新实施单元统筹主体确定的具体办法", "省人民政府住房城乡建设部门", .prepare, "制定", false, false⟩
theorem rule_17ff11528cde_17 (e : Evidence) :
    review check_17ff11528cde_17 e = .missing ↔ gap check_17ff11528cde_17 e :=
  gap_iff check_17ff11528cde_17 e
example : tests check_17ff11528cde_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第三十二条（节选）　委员的产生、人民调解员的聘任等事项，由司法行政部门和教育主管部门依法确定。
决定审批主体
-/
def check_16bc05201aec_32 : Rule := ⟨"委员的产生、人民调解员的聘任等事项，", "司法行政部门和教育主管部门", .decide, "确定", true, false⟩
theorem rule_16bc05201aec_32 (e : Evidence) :
    review check_16bc05201aec_32 e = .missing ↔ gap check_16bc05201aec_32 e :=
  gap_iff check_16bc05201aec_32 e
example : tests check_16bc05201aec_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第九条（节选）　涉及安全生产监督管理职能交叉不明晰的行业、领域的，由县级以上人民政府确定监督管理部门，
决定审批主体
-/
def check_3dc590c7f321_9 : Rule := ⟨"涉及安全生产监督管理职能交叉不明晰的行业、领域的，", "县级以上人民政府", .decide, "确定监督管理部门", false, false⟩
theorem rule_3dc590c7f321_9 (e : Evidence) :
    review check_3dc590c7f321_9 e = .missing ↔ gap check_3dc590c7f321_9 e :=
  gap_iff check_3dc590c7f321_9 e
example : tests check_3dc590c7f321_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第十二条（节选）　两类宗教活动场所的划分标准，由省人民政府宗教事务部门确定。
决定审批主体
-/
def check_6d7e5fd787dc_12 : Rule := ⟨"两类宗教活动场所的划分标准，", "省人民政府宗教事务部门", .decide, "确定", false, false⟩
theorem rule_6d7e5fd787dc_12 (e : Evidence) :
    review check_6d7e5fd787dc_12 e = .missing ↔ gap check_6d7e5fd787dc_12 e :=
  gap_iff check_6d7e5fd787dc_12 e
example : tests check_6d7e5fd787dc_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第三十四条（节选）　本办法应用中的具体问题由省人民政府负责解释。
办理管理主体
-/
def check_87477599c5d5_34 : Rule := ⟨"本办法应用中的具体问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_87477599c5d5_34 (e : Evidence) :
    review check_87477599c5d5_34 e = .missing ↔ gap check_87477599c5d5_34 e :=
  gap_iff check_87477599c5d5_34 e
example : tests check_87477599c5d5_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第十三条（节选）　常务委员会年度监督工作计划，由常务委员会办事机构印发常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院，
公告发布主体
-/
def check_269aa5382a83_13 : Rule := ⟨"常务委员会年度监督工作计划，", "常务委员会办事机构", .publish, "印发常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院", false, false⟩
theorem rule_269aa5382a83_13 (e : Evidence) :
    review check_269aa5382a83_13 e = .missing ↔ gap check_269aa5382a83_13 e :=
  gap_iff check_269aa5382a83_13 e
example : tests check_269aa5382a83_13 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第二十三条（节选）　对不提请常务委员会审议的，由常务委员会办事机构印发常务委员会组成人员。
公告发布主体
-/
def check_269aa5382a83_23 : Rule := ⟨"对不提请常务委员会审议的，", "常务委员会办事机构", .publish, "印发常务委员会组成人员", false, false⟩
theorem rule_269aa5382a83_23 (e : Evidence) :
    review check_269aa5382a83_23 e = .missing ↔ gap check_269aa5382a83_23 e :=
  gap_iff check_269aa5382a83_23 e
example : tests check_269aa5382a83_23 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第二十二条（节选）　普通话水平测试等级证书由省人民政府语言文字工作委员会负责颁发。
办理管理主体
-/
def check_5347b250296c_22 : Rule := ⟨"普通话水平测试等级证书", "省人民政府语言文字工作委员会", .administer, "负责颁发", false, false⟩
theorem rule_5347b250296c_22 (e : Evidence) :
    review check_5347b250296c_22 e = .missing ↔ gap check_5347b250296c_22 e :=
  gap_iff check_5347b250296c_22 e
example : tests check_5347b250296c_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第九条（节选）　在城镇开发边界内的详细规划由设区的市、县（市）人民政府自然资源主管部门组织编制，
组织实施主体
-/
def check_a99591739121_9 : Rule := ⟨"在城镇开发边界内的详细规划", "设区的市、县（市）人民政府自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_a99591739121_9 (e : Evidence) :
    review check_a99591739121_9 e = .missing ↔ gap check_a99591739121_9 e :=
  gap_iff check_a99591739121_9 e
example : tests check_a99591739121_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第三十二条（节选）　本办法具体应用中的问题由省人民政府负责解释。
办理管理主体
-/
def check_cd1eb8dfc463_32 : Rule := ⟨"本办法具体应用中的问题", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_cd1eb8dfc463_32 (e : Evidence) :
    review check_cd1eb8dfc463_32 e = .missing ↔ gap check_cd1eb8dfc463_32 e :=
  gap_iff check_cd1eb8dfc463_32 e
example : tests check_cd1eb8dfc463_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第二条（节选）　本办法所称归侨、侨眷的身份，由县级以上人民政府侨务行政主管部门依法确认。
决定审批主体
-/
def check_4fac66943432_2 : Rule := ⟨"本办法所称归侨、侨眷的身份，", "县级以上人民政府侨务行政主管部门", .decide, "确认", true, false⟩
theorem rule_4fac66943432_2 (e : Evidence) :
    review check_4fac66943432_2 e = .missing ↔ gap check_4fac66943432_2 e :=
  gap_iff check_4fac66943432_2 e
example : tests check_4fac66943432_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第十八条（节选）　因历史原因造成归侨、侨眷的私有房屋权属不明的，由房产所在地的县级以上人民政府侨务行政主管部门协调有关部门，
组织实施主体
-/
def check_4fac66943432_18 : Rule := ⟨"因历史原因造成归侨、侨眷的私有房屋权属不明的，", "房产所在地的县级以上人民政府侨务行政主管部门", .organize, "协调有关部门", false, false⟩
theorem rule_4fac66943432_18 (e : Evidence) :
    review check_4fac66943432_18 e = .missing ↔ gap check_4fac66943432_18 e :=
  gap_iff check_4fac66943432_18 e
example : tests check_4fac66943432_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第六十一条（节选）　招标人招标前未办理相应项目审批手续的，由项目审批部门责令限期改正；
责令改正主体
-/
def check_db8c38cd5f79_61 : Rule := ⟨"招标人招标前未办理相应项目审批手续的，", "项目审批部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_db8c38cd5f79_61 (e : Evidence) :
    review check_db8c38cd5f79_61 e = .missing ↔ gap check_db8c38cd5f79_61 e :=
  gap_iff check_db8c38cd5f79_61 e
example : tests check_db8c38cd5f79_61 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第十五条（节选）　考核的具体办法由省人民政府另行制定。
制定编制主体
-/
def check_653be1cb680f_15 : Rule := ⟨"考核的具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_653be1cb680f_15 (e : Evidence) :
    review check_653be1cb680f_15 e = .missing ↔ gap check_653be1cb680f_15 e :=
  gap_iff check_653be1cb680f_15 e
example : tests check_653be1cb680f_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第二十二条（节选）　教龄满三十年的教师，由县级以上人民政府颁发荣誉证书。
办理管理主体
-/
def check_653be1cb680f_22 : Rule := ⟨"教龄满三十年的教师，", "县级以上人民政府", .administer, "颁发荣誉证书", false, false⟩
theorem rule_653be1cb680f_22 (e : Evidence) :
    review check_653be1cb680f_22 e = .missing ↔ gap check_653be1cb680f_22 e :=
  gap_iff check_653be1cb680f_22 e
example : tests check_653be1cb680f_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第二十七条（节选）　发生轻伤和一次重伤一至两人的矿山事故，由矿山企业组织生产、技术、安全等有关人员以及工会成员参加的事故调查组进行调查。
组织实施主体
-/
def check_ff68e9000a86_27 : Rule := ⟨"发生轻伤和一次重伤一至两人的矿山事故，", "矿山企业", .organize, "组织生产、技术、安全等有关人员以及工会成员参加的事故调查组进行调查", false, false⟩
theorem rule_ff68e9000a86_27 (e : Evidence) :
    review check_ff68e9000a86_27 e = .missing ↔ gap check_ff68e9000a86_27 e :=
  gap_iff check_ff68e9000a86_27 e
example : tests check_ff68e9000a86_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第四十三条（节选）　本办法具体应用中的问题，由省人民政府矿山安全监管部门负责解释。
办理管理主体
-/
def check_ff68e9000a86_43 : Rule := ⟨"本办法具体应用中的问题，", "省人民政府矿山安全监管部门", .administer, "负责解释", false, false⟩
theorem rule_ff68e9000a86_43 (e : Evidence) :
    review check_ff68e9000a86_43 e = .missing ↔ gap check_ff68e9000a86_43 e :=
  gap_iff check_ff68e9000a86_43 e
example : tests check_ff68e9000a86_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第九条（节选）　全省除涝治涝规划由省水行政主管部门编制，
制定编制主体
-/
def check_b5d1a5ca8b9e_9 : Rule := ⟨"全省除涝治涝规划", "省水行政主管部门", .prepare, "编制", false, false⟩
theorem rule_b5d1a5ca8b9e_9 (e : Evidence) :
    review check_b5d1a5ca8b9e_9 e = .missing ↔ gap check_b5d1a5ca8b9e_9 e :=
  gap_iff check_b5d1a5ca8b9e_9 e
example : tests check_b5d1a5ca8b9e_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第十二条（节选）　其他江河、河段的规划治导线，按照本办法第八条规定的防洪规划编制权限由相应的水行政主管部门拟定，
制定编制主体
-/
def check_b5d1a5ca8b9e_12 : Rule := ⟨"其他江河、河段的规划治导线，按照本办法第八条规定的防洪规划编制权限", "相应的水行政主管部门", .prepare, "拟定", false, false⟩
theorem rule_b5d1a5ca8b9e_12 (e : Evidence) :
    review check_b5d1a5ca8b9e_12 e = .missing ↔ gap check_b5d1a5ca8b9e_12 e :=
  gap_iff check_b5d1a5ca8b9e_12 e
example : tests check_b5d1a5ca8b9e_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第二十条（节选）　河道、湖泊以及水库等防洪工程设施的管理范围，由县级以上人民政府组织有关部门，
组织实施主体
-/
def check_b5d1a5ca8b9e_20 : Rule := ⟨"河道、湖泊以及水库等防洪工程设施的管理范围，", "县级以上人民政府", .organize, "组织有关部门", false, false⟩
theorem rule_b5d1a5ca8b9e_20 (e : Evidence) :
    review check_b5d1a5ca8b9e_20 e = .missing ↔ gap check_b5d1a5ca8b9e_20 e :=
  gap_iff check_b5d1a5ca8b9e_20 e
example : tests check_b5d1a5ca8b9e_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第三十条（节选）　其他江河、湖泊防御洪水方案，按照本办法第八条规定的防洪规划编制权限由人民政府防汛指挥机构组织编制，
组织实施主体
-/
def check_b5d1a5ca8b9e_30 : Rule := ⟨"其他江河、湖泊防御洪水方案，按照本办法第八条规定的防洪规划编制权限", "人民政府防汛指挥机构", .organize, "组织编制", false, false⟩
theorem rule_b5d1a5ca8b9e_30 (e : Evidence) :
    review check_b5d1a5ca8b9e_30 e = .missing ↔ gap check_b5d1a5ca8b9e_30 e :=
  gap_iff check_b5d1a5ca8b9e_30 e
example : tests check_b5d1a5ca8b9e_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第二十七条（节选）　本办法具体应用中的问题，由省人民政府负责解释。
办理管理主体
-/
def check_406dceff1c4c_27 : Rule := ⟨"本办法具体应用中的问题，", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_406dceff1c4c_27 (e : Evidence) :
    review check_406dceff1c4c_27 e = .missing ↔ gap check_406dceff1c4c_27 e :=
  gap_iff check_406dceff1c4c_27 e
example : tests check_406dceff1c4c_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920aa7502e2472
原文节选
第四条（节选）　宣誓仪式由本级人民代表大会会议主席团组织。
组织实施主体
-/
def check_0244fceb1a24_4 : Rule := ⟨"宣誓仪式", "本级人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_0244fceb1a24_4 (e : Evidence) :
    review check_0244fceb1a24_4 e = .missing ↔ gap check_0244fceb1a24_4 e :=
  gap_iff check_0244fceb1a24_4 e
example : tests check_0244fceb1a24_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920aa7502e2472
原文节选
第七条（节选）　宣誓仪式由本级人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_0244fceb1a24_7 : Rule := ⟨"宣誓仪式", "本级人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_0244fceb1a24_7 (e : Evidence) :
    review check_0244fceb1a24_7 e = .missing ↔ gap check_0244fceb1a24_7 e :=
  gap_iff check_0244fceb1a24_7 e
example : tests check_0244fceb1a24_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920aa7502e2472
原文节选
第九条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_0244fceb1a24_9 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_0244fceb1a24_9 (e : Evidence) :
    review check_0244fceb1a24_9 e = .missing ↔ gap check_0244fceb1a24_9 e :=
  gap_iff check_0244fceb1a24_9 e
example : tests check_0244fceb1a24_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第四十四条（节选）　对低收入家庭未能继续升学的初高中毕业生和无职业技能的退役士兵，由人力资源和社会保障主管部门组织免费就业培训。
组织实施主体
-/
def check_57e3d3b5b0ff_44 : Rule := ⟨"对低收入家庭未能继续升学的初高中毕业生和无职业技能的退役士兵，", "人力资源和社会保障主管部门", .organize, "组织免费就业培训", false, false⟩
theorem rule_57e3d3b5b0ff_44 (e : Evidence) :
    review check_57e3d3b5b0ff_44 e = .missing ↔ gap check_57e3d3b5b0ff_44 e :=
  gap_iff check_57e3d3b5b0ff_44 e
example : tests check_57e3d3b5b0ff_44 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第五十条（节选）　就业困难人员的具体范围，由省人民政府人力资源和社会保障主管部门拟订，
制定编制主体
-/
def check_57e3d3b5b0ff_50 : Rule := ⟨"就业困难人员的具体范围，", "省人民政府人力资源和社会保障主管部门", .prepare, "拟订", false, false⟩
theorem rule_57e3d3b5b0ff_50 (e : Evidence) :
    review check_57e3d3b5b0ff_50 e = .missing ↔ gap check_57e3d3b5b0ff_50 e :=
  gap_iff check_57e3d3b5b0ff_50 e
example : tests check_57e3d3b5b0ff_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二十六条（节选）　主伐期由双方共同的上一级林业主管部门审定。
决定审批主体
-/
def check_a044e6e804ab_26 : Rule := ⟨"主伐期", "双方共同的上一级林业主管部门", .decide, "审定", false, false⟩
theorem rule_a044e6e804ab_26 (e : Evidence) :
    review check_a044e6e804ab_26 e = .missing ↔ gap check_a044e6e804ab_26 e :=
  gap_iff check_a044e6e804ab_26 e
example : tests check_a044e6e804ab_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第三十九条（节选）　本办法具体应用中的问题，由省自然资源主管部门负责解释。
办理管理主体
-/
def check_a044e6e804ab_39 : Rule := ⟨"本办法具体应用中的问题，", "省自然资源主管部门", .administer, "负责解释", false, false⟩
theorem rule_a044e6e804ab_39 (e : Evidence) :
    review check_a044e6e804ab_39 e = .missing ↔ gap check_a044e6e804ab_39 e :=
  gap_iff check_a044e6e804ab_39 e
example : tests check_a044e6e804ab_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第十四条（节选）　价格调节基金和粮食风险基金的筹集、使用管理办法由省人民政府制定。
制定编制主体
-/
def check_c771d5297f5d_14 : Rule := ⟨"价格调节基金和粮食风险基金的筹集、使用管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_c771d5297f5d_14 (e : Evidence) :
    review check_c771d5297f5d_14 e = .missing ↔ gap check_c771d5297f5d_14 e :=
  gap_iff check_c771d5297f5d_14 e
example : tests check_c771d5297f5d_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第十七条（节选）　具体收费标准，由省人民政府另行制定。
制定编制主体
-/
def check_3c7c0a43d31e_17 : Rule := ⟨"具体收费标准，", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_3c7c0a43d31e_17 (e : Evidence) :
    review check_3c7c0a43d31e_17 e = .missing ↔ gap check_3c7c0a43d31e_17 e :=
  gap_iff check_3c7c0a43d31e_17 e
example : tests check_3c7c0a43d31e_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第二十六条（节选）　风景名胜资源有偿使用费由风景区管理机构收取。
办理管理主体
-/
def check_7ccb75805a56_26 : Rule := ⟨"风景名胜资源有偿使用费", "风景区管理机构", .administer, "收取", false, false⟩
theorem rule_7ccb75805a56_26 (e : Evidence) :
    review check_7ccb75805a56_26 e = .missing ↔ gap check_7ccb75805a56_26 e :=
  gap_iff check_7ccb75805a56_26 e
example : tests check_7ccb75805a56_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第三十三条（节选）　牯岭地区机动车辆容量以及换乘管理制度由风景区管理机构制定并公布。
制定编制主体
-/
def check_7ccb75805a56_33 : Rule := ⟨"牯岭地区机动车辆容量以及换乘管理制度", "风景区管理机构", .prepare, "制定并公布", false, false⟩
theorem rule_7ccb75805a56_33 (e : Evidence) :
    review check_7ccb75805a56_33 e = .missing ↔ gap check_7ccb75805a56_33 e :=
  gap_iff check_7ccb75805a56_33 e
example : tests check_7ccb75805a56_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第十七条（节选）　省级开发区的设立，由设区的市人民政府向省人民政府提出申请，
制定编制主体
-/
def check_6acfc96cd556_17 : Rule := ⟨"省级开发区的设立，", "设区的市人民政府向省人民政府", .prepare, "提出申请", false, false⟩
theorem rule_6acfc96cd556_17 (e : Evidence) :
    review check_6acfc96cd556_17 e = .missing ↔ gap check_6acfc96cd556_17 e :=
  gap_iff check_6acfc96cd556_17 e
example : tests check_6acfc96cd556_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第十四条（节选）　征兵体格检查工作在县级以上人民政府征兵办公室统一组织下，由卫生计生主管部门负责具体实施。
办理管理主体
-/
def check_b1f4b07838ae_14 : Rule := ⟨"征兵体格检查工作在县级以上人民政府征兵办公室统一组织下，", "卫生计生主管部门", .administer, "负责具体实施", false, false⟩
theorem rule_b1f4b07838ae_14 (e : Evidence) :
    review check_b1f4b07838ae_14 e = .missing ↔ gap check_b1f4b07838ae_14 e :=
  gap_iff check_b1f4b07838ae_14 e
example : tests check_b1f4b07838ae_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第二十八条（节选）　符合由人民政府安排工作条件的退役士兵，
办理管理主体
-/
def check_b1f4b07838ae_28 : Rule := ⟨"符合", "人民政府", .administer, "安排工作条件的退役士兵", false, false⟩
theorem rule_b1f4b07838ae_28 (e : Evidence) :
    review check_b1f4b07838ae_28 e = .missing ↔ gap check_b1f4b07838ae_28 e :=
  gap_iff check_b1f4b07838ae_28 e
example : tests check_b1f4b07838ae_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第二十五条（节选）　户最高安置面积标准和具体安置补偿办法由设区的市、县（市、区）人民政府制定。
制定编制主体
-/
def check_d6a105acbdd2_25 : Rule := ⟨"户最高安置面积标准和具体安置补偿办法", "设区的市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_d6a105acbdd2_25 (e : Evidence) :
    review check_d6a105acbdd2_25 e = .missing ↔ gap check_d6a105acbdd2_25 e :=
  gap_iff check_d6a105acbdd2_25 e
example : tests check_d6a105acbdd2_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第二十七条（节选）　其他水库、水电站、闸坝应急水量调度，按照防洪水量调度权限，由相关设区的市、县（市、区）人民政府防汛抗旱指挥机构负责。
办理管理主体
-/
def check_71cb889bf1d7_27 : Rule := ⟨"其他水库、水电站、闸坝应急水量调度，按照防洪水量调度权限，", "相关设区的市、县（市、区）人民政府防汛抗旱指挥机构", .administer, "负责", false, false⟩
theorem rule_71cb889bf1d7_27 (e : Evidence) :
    review check_71cb889bf1d7_27 e = .missing ↔ gap check_71cb889bf1d7_27 e :=
  gap_iff check_71cb889bf1d7_27 e
example : tests check_71cb889bf1d7_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第三十七条（节选）　抗旱物资由本级防汛抗旱指挥机构负责调用。
办理管理主体
-/
def check_71cb889bf1d7_37 : Rule := ⟨"抗旱物资", "本级防汛抗旱指挥机构", .administer, "负责调用", false, false⟩
theorem rule_71cb889bf1d7_37 (e : Evidence) :
    review check_71cb889bf1d7_37 e = .missing ↔ gap check_71cb889bf1d7_37 e :=
  gap_iff check_71cb889bf1d7_37 e
example : tests check_71cb889bf1d7_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第四条（节选）　纳入政府非税收入管理的具体目录，由省人民政府财政主管部门向社会公布。
公告发布主体
-/
def check_1034aad14dff_4 : Rule := ⟨"纳入政府非税收入管理的具体目录，", "省人民政府财政主管部门", .publish, "向社会公布", false, false⟩
theorem rule_1034aad14dff_4 (e : Evidence) :
    review check_1034aad14dff_4 e = .missing ↔ gap check_1034aad14dff_4 e :=
  gap_iff check_1034aad14dff_4 e
example : tests check_1034aad14dff_4 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第二十条（节选）　公共数据授权运营具体办法由省人民政府制定。
制定编制主体
-/
def check_bd71bb2d39e5_20 : Rule := ⟨"公共数据授权运营具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_bd71bb2d39e5_20 (e : Evidence) :
    review check_bd71bb2d39e5_20 e = .missing ↔ gap check_bd71bb2d39e5_20 e :=
  gap_iff check_bd71bb2d39e5_20 e
example : tests check_bd71bb2d39e5_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第六条（节选）　村镇规划由乡（镇）人民政府负责组织编制，
办理管理主体
-/
def check_c1bc5351dba3_6 : Rule := ⟨"村镇规划", "乡（镇）人民政府", .administer, "负责组织编制", false, false⟩
theorem rule_c1bc5351dba3_6 (e : Evidence) :
    review check_c1bc5351dba3_6 e = .missing ↔ gap check_c1bc5351dba3_6 e :=
  gap_iff check_c1bc5351dba3_6 e
example : tests check_c1bc5351dba3_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第七条（节选）　村镇规划的具体编制办法，由省人民政府制定。
制定编制主体
-/
def check_c1bc5351dba3_7 : Rule := ⟨"村镇规划的具体编制办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_c1bc5351dba3_7 (e : Evidence) :
    review check_c1bc5351dba3_7 e = .missing ↔ gap check_c1bc5351dba3_7 e :=
  gap_iff check_c1bc5351dba3_7 e
example : tests check_c1bc5351dba3_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第十四条（节选）　省人民政府林业主管部门确定的主要林木品种由省林木品种审定委员会审定。
决定审批主体
-/
def check_061885a49bbc_14 : Rule := ⟨"省人民政府林业主管部门确定的主要林木品种", "省林木品种审定委员会", .decide, "审定", false, false⟩
theorem rule_061885a49bbc_14 (e : Evidence) :
    review check_061885a49bbc_14 e = .missing ↔ gap check_061885a49bbc_14 e :=
  gap_iff check_061885a49bbc_14 e
example : tests check_061885a49bbc_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第三十五条（节选）　省、设区的市人民政府有关部门在标准立项、起草、实施过程中出现争议的，由本级人民政府标准化主管部门组织协商；
组织实施主体
-/
def check_21da0d8f9015_35 : Rule := ⟨"省、设区的市人民政府有关部门在标准立项、起草、实施过程中出现争议的，", "本级人民政府标准化主管部门", .organize, "组织协商", false, false⟩
theorem rule_21da0d8f9015_35 (e : Evidence) :
    review check_21da0d8f9015_35 e = .missing ↔ gap check_21da0d8f9015_35 e :=
  gap_iff check_21da0d8f9015_35 e
example : tests check_21da0d8f9015_35 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第四十四条（节选）　企业未依法公开其执行的标准的，由县级以上人民政府标准化主管部门责令限期改正；
责令改正主体
-/
def check_21da0d8f9015_44 : Rule := ⟨"企业未依法公开其执行的标准的，", "县级以上人民政府标准化主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_21da0d8f9015_44 (e : Evidence) :
    review check_21da0d8f9015_44 e = .missing ↔ gap check_21da0d8f9015_44 e :=
  gap_iff check_21da0d8f9015_44 e
example : tests check_21da0d8f9015_44 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第十一条（节选）　森林生态效益补偿资金的筹集和补偿的具体办法，由省人民政府制定。
制定编制主体
-/
def check_793c1186639c_11 : Rule := ⟨"森林生态效益补偿资金的筹集和补偿的具体办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_793c1186639c_11 (e : Evidence) :
    review check_793c1186639c_11 e = .missing ↔ gap check_793c1186639c_11 e :=
  gap_iff check_793c1186639c_11 e
example : tests check_793c1186639c_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第二十七条（节选）　转让后的森林资源由转让前管理该森林资源的县级以上人民政府林业主管部门依法监督管理，
办理管理主体
-/
def check_9b197cccc512_27 : Rule := ⟨"转让后的森林资源", "转让前管理该森林资源的县级以上人民政府林业主管部门", .administer, "监督管理", true, false⟩
theorem rule_9b197cccc512_27 (e : Evidence) :
    review check_9b197cccc512_27 e = .missing ↔ gap check_9b197cccc512_27 e :=
  gap_iff check_9b197cccc512_27 e
example : tests check_9b197cccc512_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第八条（节选）　农村学前教育学校由乡镇人民政府登记注册，
办理管理主体
-/
def check_f367c1328ca0_8 : Rule := ⟨"农村学前教育学校", "乡镇人民政府", .administer, "登记注册", false, false⟩
theorem rule_f367c1328ca0_8 (e : Evidence) :
    review check_f367c1328ca0_8 e = .missing ↔ gap check_f367c1328ca0_8 e :=
  gap_iff check_f367c1328ca0_8 e
example : tests check_f367c1328ca0_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第八条（节选）　水产原种、良种、杂交种和国（境）外引进种由省水产原、良种审定委员会负责初审，
办理管理主体
-/
def check_e4d6dc9cb056_8 : Rule := ⟨"水产原种、良种、杂交种和国（境）外引进种", "省水产原、良种审定委员会", .administer, "负责初审", false, false⟩
theorem rule_e4d6dc9cb056_8 (e : Evidence) :
    review check_e4d6dc9cb056_8 e = .missing ↔ gap check_e4d6dc9cb056_8 e :=
  gap_iff check_e4d6dc9cb056_8 e
example : tests check_e4d6dc9cb056_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第十五条（节选）　《水产种苗生产许可证》（以下简称许可证）由县级以上人民政府渔业主管部门核发。
办理管理主体
-/
def check_e4d6dc9cb056_15 : Rule := ⟨"《水产种苗生产许可证》（以下简称许可证）", "县级以上人民政府渔业主管部门", .administer, "核发", false, false⟩
theorem rule_e4d6dc9cb056_15 (e : Evidence) :
    review check_e4d6dc9cb056_15 e = .missing ↔ gap check_e4d6dc9cb056_15 e :=
  gap_iff check_e4d6dc9cb056_15 e
example : tests check_e4d6dc9cb056_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第四十三条（节选）　其他用水大户的类别和规模由省人民政府水行政主管部门确定，
决定审批主体
-/
def check_a0bbe7789089_43 : Rule := ⟨"其他用水大户的类别和规模", "省人民政府水行政主管部门", .decide, "确定", false, false⟩
theorem rule_a0bbe7789089_43 (e : Evidence) :
    review check_a0bbe7789089_43 e = .missing ↔ gap check_a0bbe7789089_43 e :=
  gap_iff check_a0bbe7789089_43 e
example : tests check_a0bbe7789089_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第二条（节选）　排污单位名单由设区的市人民政府生态环境主管部门负责确定、公布，
办理管理主体
-/
def check_323badb83ed1_2 : Rule := ⟨"排污单位名单", "设区的市人民政府生态环境主管部门", .administer, "负责确定、公布", false, false⟩
theorem rule_323badb83ed1_2 (e : Evidence) :
    review check_323badb83ed1_2 e = .missing ↔ gap check_323badb83ed1_2 e :=
  gap_iff check_323badb83ed1_2 e
example : tests check_323badb83ed1_2 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第十八条（节选）　在鄱阳湖采砂的，由省人民政府水行政主管部门实施许可。
组织实施主体
-/
def check_7414f8ad09ff_18 : Rule := ⟨"在鄱阳湖采砂的，", "省人民政府水行政主管部门", .organize, "实施许可", false, false⟩
theorem rule_7414f8ad09ff_18 (e : Evidence) :
    review check_7414f8ad09ff_18 e = .missing ↔ gap check_7414f8ad09ff_18 e :=
  gap_iff check_7414f8ad09ff_18 e
example : tests check_7414f8ad09ff_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第十七条（节选）　申请人就同一事项向两个法律援助机构提出申请的，由最先收到申请的法律援助机构受理；
办理管理主体
-/
def check_95320414b178_17 : Rule := ⟨"申请人就同一事项向两个法律援助机构提出申请的，", "最先收到申请的法律援助机构", .administer, "受理", false, false⟩
theorem rule_95320414b178_17 (e : Evidence) :
    review check_95320414b178_17 e = .missing ↔ gap check_95320414b178_17 e :=
  gap_iff check_95320414b178_17 e
example : tests check_95320414b178_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第六十条（节选）　火灾信息涉及人员伤亡、财产损失、火灾原因的，由消防救援机构发布，
公告发布主体
-/
def check_af7a4912421b_60 : Rule := ⟨"火灾信息涉及人员伤亡、财产损失、火灾原因的，", "消防救援机构", .publish, "发布", false, false⟩
theorem rule_af7a4912421b_60 (e : Evidence) :
    review check_af7a4912421b_60 e = .missing ↔ gap check_af7a4912421b_60 e :=
  gap_iff check_af7a4912421b_60 e
example : tests check_af7a4912421b_60 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第五条（节选）　江河湖泊等水域的渔业，按照行政区域由设区的市、县（市、区）人民政府渔业主管部门监督管理。
办理管理主体
-/
def check_1aa3b7c3a431_5 : Rule := ⟨"江河湖泊等水域的渔业，按照行政区域", "设区的市、县（市、区）人民政府渔业主管部门", .administer, "监督管理", false, false⟩
theorem rule_1aa3b7c3a431_5 (e : Evidence) :
    review check_1aa3b7c3a431_5 e = .missing ↔ gap check_1aa3b7c3a431_5 e :=
  gap_iff check_1aa3b7c3a431_5 e
example : tests check_1aa3b7c3a431_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第二十七条（节选）　渔业资源增殖保护费由县级以上人民政府渔业主管部门组织征收，
组织实施主体
-/
def check_1aa3b7c3a431_27 : Rule := ⟨"渔业资源增殖保护费", "县级以上人民政府渔业主管部门", .organize, "组织征收", false, false⟩
theorem rule_1aa3b7c3a431_27 (e : Evidence) :
    review check_1aa3b7c3a431_27 e = .missing ↔ gap check_1aa3b7c3a431_27 e :=
  gap_iff check_1aa3b7c3a431_27 e
example : tests check_1aa3b7c3a431_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第三条（节选）　城市渡口，属于专业航运部门经营的，由交通主管部门管理；
办理管理主体
-/
def check_d7b5c707d80f_3 : Rule := ⟨"城市渡口，属于专业航运部门经营的，", "交通主管部门", .administer, "管理", false, false⟩
theorem rule_d7b5c707d80f_3 (e : Evidence) :
    review check_d7b5c707d80f_3 e = .missing ↔ gap check_d7b5c707d80f_3 e :=
  gap_iff check_d7b5c707d80f_3 e
example : tests check_d7b5c707d80f_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第十九条（节选）　经批准建立的湿地自然保护区及其范围，由省人民政府向社会公布。
公告发布主体
-/
def check_017f367cf7cb_19 : Rule := ⟨"经批准建立的湿地自然保护区及其范围，", "省人民政府", .publish, "向社会公布", false, false⟩
theorem rule_017f367cf7cb_19 (e : Evidence) :
    review check_017f367cf7cb_19 e = .missing ↔ gap check_017f367cf7cb_19 e :=
  gap_iff check_017f367cf7cb_19 e
example : tests check_017f367cf7cb_19 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第二十条（节选）　湿地自然保护区所需管理经费，由湿地自然保护区所在地的县级以上人民政府安排。
办理管理主体
-/
def check_017f367cf7cb_20 : Rule := ⟨"湿地自然保护区所需管理经费，", "湿地自然保护区所在地的县级以上人民政府", .administer, "安排", false, false⟩
theorem rule_017f367cf7cb_20 (e : Evidence) :
    review check_017f367cf7cb_20 e = .missing ↔ gap check_017f367cf7cb_20 e :=
  gap_iff check_017f367cf7cb_20 e
example : tests check_017f367cf7cb_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第三十四条（节选）　鄱阳湖湿地区域，包括鄱阳湖丰水期水体所能覆盖的区域范围内具有调节周边生态环境功能的水域、草洲、洲滩、岛屿等，具体范围由省人民政府确定。
决定审批主体
-/
def check_017f367cf7cb_34 : Rule := ⟨"鄱阳湖湿地区域，包括鄱阳湖丰水期水体所能覆盖的区域范围内具有调节周边生态环境功能的水域、草洲、洲滩、岛屿等，具体范围", "省人民政府", .decide, "确定", false, false⟩
theorem rule_017f367cf7cb_34 (e : Evidence) :
    review check_017f367cf7cb_34 e = .missing ↔ gap check_017f367cf7cb_34 e :=
  gap_iff check_017f367cf7cb_34 e
example : tests check_017f367cf7cb_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第二十九条（节选）　跨行政区域的，由共同的上一级人民政府生活垃圾管理部门确定，
决定审批主体
-/
def check_65e1f07e5d9b_29 : Rule := ⟨"跨行政区域的，", "共同的上一级人民政府生活垃圾管理部门", .decide, "确定", false, false⟩
theorem rule_65e1f07e5d9b_29 (e : Evidence) :
    review check_65e1f07e5d9b_29 e = .missing ↔ gap check_65e1f07e5d9b_29 e :=
  gap_iff check_65e1f07e5d9b_29 e
example : tests check_65e1f07e5d9b_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第三十二条（节选）　城镇生活垃圾，由设区的市、县（市、区）人民政府生活垃圾管理部门负责组织收集、运输和处理。
办理管理主体
-/
def check_65e1f07e5d9b_32 : Rule := ⟨"城镇生活垃圾，", "设区的市、县（市、区）人民政府生活垃圾管理部门", .administer, "负责组织收集、运输和处理", false, false⟩
theorem rule_65e1f07e5d9b_32 (e : Evidence) :
    review check_65e1f07e5d9b_32 e = .missing ↔ gap check_65e1f07e5d9b_32 e :=
  gap_iff check_65e1f07e5d9b_32 e
example : tests check_65e1f07e5d9b_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第十七条（节选）　开采本行政区域内只能用作普通建筑材料的砂、石、粘土，由县级人民政府地质矿产主管部门审批登记，
决定审批主体
-/
def check_bf45389dc0e3_17 : Rule := ⟨"开采本行政区域内只能用作普通建筑材料的砂、石、粘土，", "县级人民政府地质矿产主管部门", .decide, "审批登记", false, false⟩
theorem rule_bf45389dc0e3_17 (e : Evidence) :
    review check_bf45389dc0e3_17 e = .missing ↔ gap check_bf45389dc0e3_17 e :=
  gap_iff check_bf45389dc0e3_17 e
example : tests check_bf45389dc0e3_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第六十条（节选）　不能确定责任人的，由矿山所在地县级人民政府组织恢复治理。
组织实施主体
-/
def check_bf45389dc0e3_60 : Rule := ⟨"不能确定责任人的，", "矿山所在地县级人民政府", .organize, "组织恢复治理", false, false⟩
theorem rule_bf45389dc0e3_60 (e : Evidence) :
    review check_bf45389dc0e3_60 e = .missing ↔ gap check_bf45389dc0e3_60 e :=
  gap_iff check_bf45389dc0e3_60 e
example : tests check_bf45389dc0e3_60 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第六十二条（节选）　矿山地质环境恢复治理保证金的存储、使用、提取和管理的具体办法，由省人民政府制定。
制定编制主体
-/
def check_bf45389dc0e3_62 : Rule := ⟨"矿山地质环境恢复治理保证金的存储、使用、提取和管理的具体办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_bf45389dc0e3_62 (e : Evidence) :
    review check_bf45389dc0e3_62 e = .missing ↔ gap check_bf45389dc0e3_62 e :=
  gap_iff check_bf45389dc0e3_62 e
example : tests check_bf45389dc0e3_62 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第三十五条（节选）　省人民代表大会通过的地方性法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_797d3d25c0f4_35 : Rule := ⟨"省人民代表大会通过的地方性法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_797d3d25c0f4_35 (e : Evidence) :
    review check_797d3d25c0f4_35 e = .missing ↔ gap check_797d3d25c0f4_35 e :=
  gap_iff check_797d3d25c0f4_35 e
example : tests check_797d3d25c0f4_35 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第五十六条（节选）　常务委员会通过的地方性法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_797d3d25c0f4_56 : Rule := ⟨"常务委员会通过的地方性法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_797d3d25c0f4_56 (e : Evidence) :
    review check_797d3d25c0f4_56 e = .missing ↔ gap check_797d3d25c0f4_56 e :=
  gap_iff check_797d3d25c0f4_56 e
example : tests check_797d3d25c0f4_56 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第五十七条（节选）　设区的市的地方性法规案的提出、审议和表决程序，依照《中华人民共和国立法法》的有关要求，由本级人民代表大会规定。
制定编制主体
-/
def check_797d3d25c0f4_57 : Rule := ⟨"设区的市的地方性法规案的提出、审议和表决程序，依照《中华人民共和国立法法》的有关要求，", "本级人民代表大会", .prepare, "规定", false, false⟩
theorem rule_797d3d25c0f4_57 (e : Evidence) :
    review check_797d3d25c0f4_57 e = .missing ↔ gap check_797d3d25c0f4_57 e :=
  gap_iff check_797d3d25c0f4_57 e
example : tests check_797d3d25c0f4_57 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第六十四条（节选）　报经批准的地方性法规，由设区的市的人民代表大会常务委员会发布公告予以公布。
公告发布主体
-/
def check_797d3d25c0f4_64 : Rule := ⟨"报经批准的地方性法规，", "设区的市的人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_797d3d25c0f4_64 (e : Evidence) :
    review check_797d3d25c0f4_64 e = .missing ↔ gap check_797d3d25c0f4_64 e :=
  gap_iff check_797d3d25c0f4_64 e
example : tests check_797d3d25c0f4_64 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第六十七条（节选）　省人民代表大会常务委员会工作机构负责研究拟订法规解释草案，由主任会议决定提请常务委员会审议。
决定审批主体
-/
def check_797d3d25c0f4_67 : Rule := ⟨"省人民代表大会常务委员会工作机构负责研究拟订法规解释草案，", "主任会议", .decide, "决定提请常务委员会审议", false, false⟩
theorem rule_797d3d25c0f4_67 (e : Evidence) :
    review check_797d3d25c0f4_67 e = .missing ↔ gap check_797d3d25c0f4_67 e :=
  gap_iff check_797d3d25c0f4_67 e
example : tests check_797d3d25c0f4_67 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第十九条（节选）　考评人员由省人民政府劳动保障行政部门所属的考核鉴定指导机构组织进行上岗前的培训、考核。
组织实施主体
-/
def check_1ca409835cf5_19 : Rule := ⟨"考评人员", "省人民政府劳动保障行政部门所属的考核鉴定指导机构", .organize, "组织进行上岗前的培训、考核", false, false⟩
theorem rule_1ca409835cf5_19 (e : Evidence) :
    review check_1ca409835cf5_19 e = .missing ↔ gap check_1ca409835cf5_19 e :=
  gap_iff check_1ca409835cf5_19 e
example : tests check_1ca409835cf5_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第三十六条（节选）　国家试题库中没有的，由省人民政府劳动保障行政部门组织专家拟定。
组织实施主体
-/
def check_1ca409835cf5_36 : Rule := ⟨"国家试题库中没有的，", "省人民政府劳动保障行政部门", .organize, "组织专家拟定", false, false⟩
theorem rule_1ca409835cf5_36 (e : Evidence) :
    review check_1ca409835cf5_36 e = .missing ↔ gap check_1ca409835cf5_36 e :=
  gap_iff check_1ca409835cf5_36 e
example : tests check_1ca409835cf5_36 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第十七条（节选）　行政执法机关之间发生涉及行政执法事项清单管理、案件管辖以及跨领域、跨区域行政执法等方面争议，争议双方属于同一系统的，由共同的上级人民政府部门协调解决；
组织实施主体
-/
def check_a6f93a69e05a_17 : Rule := ⟨"行政执法机关之间发生涉及行政执法事项清单管理、案件管辖以及跨领域、跨区域行政执法等方面争议，争议双方属于同一系统的，", "共同的上级人民政府部门", .organize, "协调解决", false, false⟩
theorem rule_a6f93a69e05a_17 (e : Evidence) :
    review check_a6f93a69e05a_17 e = .missing ↔ gap check_a6f93a69e05a_17 e :=
  gap_iff check_a6f93a69e05a_17 e
example : tests check_a6f93a69e05a_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第二十五条（节选）　计量器具产品质量监督检查和重点定量包装商品的监督检查由省人民政府市场监督管理部门负责组织。
办理管理主体
-/
def check_43fb2cfbb66b_25 : Rule := ⟨"计量器具产品质量监督检查和重点定量包装商品的监督检查", "省人民政府市场监督管理部门", .administer, "负责组织", false, false⟩
theorem rule_43fb2cfbb66b_25 (e : Evidence) :
    review check_43fb2cfbb66b_25 e = .missing ↔ gap check_43fb2cfbb66b_25 e :=
  gap_iff check_43fb2cfbb66b_25 e
example : tests check_43fb2cfbb66b_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第二十四条（节选）　具体水价由省人民政府价格主管部门核定。
决定审批主体
-/
def check_8b6d3b098901_24 : Rule := ⟨"具体水价", "省人民政府价格主管部门", .decide, "核定", false, false⟩
theorem rule_8b6d3b098901_24 (e : Evidence) :
    review check_8b6d3b098901_24 e = .missing ↔ gap check_8b6d3b098901_24 e :=
  gap_iff check_8b6d3b098901_24 e
example : tests check_8b6d3b098901_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第四十四条（节选）　对省内外提供的援助，由地震灾区县级以上人民政府负责组织接受和分配。
办理管理主体
-/
def check_ee0c0e3e8790_44 : Rule := ⟨"对省内外提供的援助，", "地震灾区县级以上人民政府", .administer, "负责组织接受和分配", false, false⟩
theorem rule_ee0c0e3e8790_44 (e : Evidence) :
    review check_ee0c0e3e8790_44 e = .missing ↔ gap check_ee0c0e3e8790_44 e :=
  gap_iff check_ee0c0e3e8790_44 e
example : tests check_ee0c0e3e8790_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第二十四条（节选）　省级文化生态保护区由省人民政府批准公布。
决定审批主体
-/
def check_116bace29055_24 : Rule := ⟨"省级文化生态保护区", "省人民政府", .decide, "批准公布", false, false⟩
theorem rule_116bace29055_24 (e : Evidence) :
    review check_116bace29055_24 e = .missing ↔ gap check_116bace29055_24 e :=
  gap_iff check_116bace29055_24 e
example : tests check_116bace29055_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第四十条（节选）　公示期满无异议的，由文化主管部门颁发非物质文化遗产生产性保护示范基地标牌和证书。
办理管理主体
-/
def check_116bace29055_40 : Rule := ⟨"公示期满无异议的，", "文化主管部门", .administer, "颁发非物质文化遗产生产性保护示范基地标牌和证书", false, false⟩
theorem rule_116bace29055_40 (e : Evidence) :
    review check_116bace29055_40 e = .missing ↔ gap check_116bace29055_40 e :=
  gap_iff check_116bace29055_40 e
example : tests check_116bace29055_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第七条（节选）　从事碘盐加工的食盐定点生产企业，由省盐业主管机构审批确定，
决定审批主体
-/
def check_b01f28c022a5_7 : Rule := ⟨"从事碘盐加工的食盐定点生产企业，", "省盐业主管机构", .decide, "审批确定", false, false⟩
theorem rule_b01f28c022a5_7 (e : Evidence) :
    review check_b01f28c022a5_7 e = .missing ↔ gap check_b01f28c022a5_7 e :=
  gap_iff check_b01f28c022a5_7 e
example : tests check_b01f28c022a5_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第十八条（节选）　经营碘盐批发业务的食盐定点批发企业，由省盐业主管机构审批，
决定审批主体
-/
def check_b01f28c022a5_18 : Rule := ⟨"经营碘盐批发业务的食盐定点批发企业，", "省盐业主管机构", .decide, "审批", false, false⟩
theorem rule_b01f28c022a5_18 (e : Evidence) :
    review check_b01f28c022a5_18 e = .missing ↔ gap check_b01f28c022a5_18 e :=
  gap_iff check_b01f28c022a5_18 e
example : tests check_b01f28c022a5_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第二十八条（节选）　没收的盐产品由相关执法部门处理。
办理管理主体
-/
def check_b01f28c022a5_28 : Rule := ⟨"没收的盐产品", "相关执法部门", .administer, "处理", false, false⟩
theorem rule_b01f28c022a5_28 (e : Evidence) :
    review check_b01f28c022a5_28 e = .missing ↔ gap check_b01f28c022a5_28 e :=
  gap_iff check_b01f28c022a5_28 e
example : tests check_b01f28c022a5_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
